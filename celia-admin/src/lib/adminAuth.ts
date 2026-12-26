/**
 * Dashboard Basic Auth. Production must fail closed when the credentials
 * are missing, otherwise admin and video routes would be public.
 */

export function adminBasicAuthConfigured(): boolean {
  return Boolean(
    process.env.ADMIN_BASIC_AUTH_USER?.trim() &&
      process.env.ADMIN_BASIC_AUTH_PASS?.trim()
  );
}

export function isProductionRuntime(): boolean {
  return (
    process.env.VERCEL_ENV === 'production' ||
    process.env.NODE_ENV === 'production'
  );
}

export function verifyAdminBasicAuth(authorizationHeader: string | null): boolean {
  const user = process.env.ADMIN_BASIC_AUTH_USER?.trim() || '';
  const pass = process.env.ADMIN_BASIC_AUTH_PASS?.trim() || '';
  if (!user || !pass) return false;

  const auth = authorizationHeader || '';
  const [scheme, encoded] = auth.split(' ');
  if (scheme !== 'Basic' || !encoded) return false;

  try {
    const decoded = Buffer.from(encoded, 'base64').toString('utf8');
    const idx = decoded.indexOf(':');
    if (idx < 0) return false;
    return decoded.slice(0, idx) === user && decoded.slice(idx + 1) === pass;
  } catch {
    return false;
  }
}
