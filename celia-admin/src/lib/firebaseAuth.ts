import { createRemoteJWKSet, importPKCS8, jwtVerify, SignJWT } from 'jose';

// Google's public keys for Firebase ID tokens. createRemoteJWKSet caches and
// refreshes them, so this must stay module-level rather than per-request.
const FIREBASE_JWKS = createRemoteJWKSet(
  new URL(
    'https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com'
  )
);

const LOOKUP_TIMEOUT_MS = 4000;
const TOKEN_CACHE_SKEW_MS = 60_000;

export type VerifiedUser = { uid: string };

type ServiceAccount = {
  client_email: string;
  private_key: string;
};

type LookupUser = {
  localId?: string;
  disabled?: boolean;
  validSince?: string;
};

let cachedAccessToken: { token: string; expiresAt: number } | null = null;

function bearerToken(req: Request): string | null {
  const auth = req.headers.get('authorization') || '';
  const [scheme, token] = auth.split(' ');
  if (scheme !== 'Bearer' || !token) return null;
  return token;
}

function firebaseWebApiKey() {
  return (
    process.env.FIREBASE_WEB_API_KEY ||
    process.env.NEXT_PUBLIC_FIREBASE_API_KEY ||
    ''
  ).trim();
}

function readServiceAccount(): ServiceAccount | null {
  const raw = (process.env.FIREBASE_SERVICE_ACCOUNT_JSON || '').trim();
  if (!raw) return null;
  try {
    const parsed = JSON.parse(raw) as Partial<ServiceAccount>;
    if (!parsed.client_email || !parsed.private_key) return null;
    return {
      client_email: parsed.client_email,
      private_key: parsed.private_key.replace(/\\n/g, '\n'),
    };
  } catch {
    console.error('[firebaseAuth] FIREBASE_SERVICE_ACCOUNT_JSON is not valid JSON');
    return null;
  }
}

async function fetchJson(
  url: string,
  init: RequestInit
): Promise<{ ok: boolean; status: number; body: unknown }> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), LOOKUP_TIMEOUT_MS);
  try {
    const res = await fetch(url, { ...init, signal: controller.signal });
    const text = await res.text();
    let body: unknown = text;
    try {
      body = text ? JSON.parse(text) : null;
    } catch {
      body = text;
    }
    return { ok: res.ok, status: res.status, body };
  } finally {
    clearTimeout(timer);
  }
}

function lookupUsers(body: unknown): LookupUser[] {
  if (!body || typeof body !== 'object') return [];
  const users = (body as { users?: unknown }).users;
  return Array.isArray(users) ? (users as LookupUser[]) : [];
}

function lookupErrorMessage(body: unknown) {
  if (!body || typeof body !== 'object') return '';
  const error = (body as { error?: { message?: unknown } }).error;
  return typeof error?.message === 'string' ? error.message : '';
}

/**
 * Confirms Firebase Auth still recognizes this ID token. Restricted mobile API
 * keys can make this call fail from the server; in that case JWT verification
 * remains the source of truth.
 */
async function tokenAcceptedByFirebase(idToken: string): Promise<boolean> {
  const apiKey = firebaseWebApiKey();
  if (!apiKey) return true;

  try {
    const result = await fetchJson(
      `https://identitytoolkit.googleapis.com/v1/accounts:lookup?key=${encodeURIComponent(apiKey)}`,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ idToken }),
      }
    );
    if (result.ok) {
      const user = lookupUsers(result.body)[0];
      if (!user?.localId || user.disabled) return false;
      return true;
    }

    const message = lookupErrorMessage(result.body);
    if (
      result.status === 400 &&
      /INVALID_ID_TOKEN|TOKEN_EXPIRED|USER_NOT_FOUND|USER_DISABLED/i.test(message)
    ) {
      return false;
    }

    console.error('[firebaseAuth] token lookup skipped', result.status, message);
    return true;
  } catch (error) {
    console.error('[firebaseAuth] token lookup failed', error);
    return true;
  }
}

async function googleAccessToken(account: ServiceAccount): Promise<string | null> {
  const now = Date.now();
  if (cachedAccessToken && cachedAccessToken.expiresAt - TOKEN_CACHE_SKEW_MS > now) {
    return cachedAccessToken.token;
  }

  const issuedAt = Math.floor(now / 1000);
  const key = await importPKCS8(account.private_key, 'RS256');
  const assertion = await new SignJWT({
    scope: 'https://www.googleapis.com/auth/identitytoolkit',
  })
    .setProtectedHeader({ alg: 'RS256', typ: 'JWT' })
    .setIssuer(account.client_email)
    .setSubject(account.client_email)
    .setAudience('https://oauth2.googleapis.com/token')
    .setIssuedAt(issuedAt)
    .setExpirationTime(issuedAt + 3600)
    .sign(key);

  const result = await fetchJson('https://oauth2.googleapis.com/token', {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({
      grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
      assertion,
    }),
  });

  if (!result.ok || !result.body || typeof result.body !== 'object') {
    console.error('[firebaseAuth] service account token exchange failed', result.status);
    return null;
  }

  const token = (result.body as { access_token?: unknown }).access_token;
  const expiresIn = Number((result.body as { expires_in?: unknown }).expires_in || 3600);
  if (typeof token !== 'string' || !token) return null;

  cachedAccessToken = {
    token,
    expiresAt: now + Math.max(60, expiresIn) * 1000,
  };
  return token;
}

/**
 * Rejects disabled users and ID tokens issued before a password reset, account
 * disable, or explicit refresh-token revoke. Requires a Firebase Admin service
 * account; without it, JWT verification still runs.
 */
async function userRecordAllowsToken(
  projectId: string,
  uid: string,
  authTimeSec: number
): Promise<boolean> {
  const account = readServiceAccount();
  if (!account) return true;

  try {
    const accessToken = await googleAccessToken(account);
    if (!accessToken) return false;

    const result = await fetchJson(
      `https://identitytoolkit.googleapis.com/v1/projects/${encodeURIComponent(projectId)}/accounts:lookup`,
      {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${accessToken}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ localId: [uid] }),
      }
    );

    if (!result.ok) {
      console.error('[firebaseAuth] user record lookup failed', result.status);
      return false;
    }

    const user = lookupUsers(result.body)[0];
    if (!user || user.disabled) return false;

    const validSince = Number(user.validSince || 0);
    if (Number.isFinite(validSince) && validSince > 0 && authTimeSec < validSince) {
      return false;
    }
    return true;
  } catch (error) {
    console.error('[firebaseAuth] revocation check failed', error);
    return false;
  }
}

/**
 * Verifies the `Authorization: Bearer <Firebase ID token>` header sent by the
 * mobile app and returns the caller's Firebase uid, or null if the request is
 * not authenticated.
 *
 * The uid returned here is the only trustworthy identity in a request: never
 * take a user id from the request body, since a caller could put anyone's id
 * there.
 */
export async function verifyFirebaseUser(
  req: Request
): Promise<VerifiedUser | null> {
  const projectId = process.env.FIREBASE_PROJECT_ID;
  if (!projectId) return null;

  const token = bearerToken(req);
  if (!token) return null;

  try {
    const { payload } = await jwtVerify(token, FIREBASE_JWKS, {
      issuer: `https://securetoken.google.com/${projectId}`,
      audience: projectId,
    });
    const uid = typeof payload.sub === 'string' ? payload.sub : '';
    if (!uid) return null;

    const authTime =
      typeof payload.auth_time === 'number'
        ? payload.auth_time
        : typeof payload.iat === 'number'
          ? payload.iat
          : 0;

    if (!(await tokenAcceptedByFirebase(token))) return null;
    if (!(await userRecordAllowsToken(projectId, uid, authTime))) return null;
    return { uid };
  } catch {
    return null;
  }
}
