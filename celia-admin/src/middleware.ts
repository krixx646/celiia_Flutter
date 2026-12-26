import { NextResponse, type NextRequest } from 'next/server';
import {
  adminBasicAuthConfigured,
  isProductionRuntime,
  verifyAdminBasicAuth,
} from '@/lib/adminAuth';

function unauthorized() {
  return new NextResponse('Unauthorized', {
    status: 401,
    headers: {
      'WWW-Authenticate': 'Basic realm="Celia Admin"',
    },
  });
}

export function middleware(req: NextRequest) {
  // Mobile app endpoints must not be behind dashboard Basic Auth.
  // They have their own auth (Firebase ID token verification) in the route handler.
  if (req.nextUrl.pathname.startsWith('/api/mobile/')) {
    return NextResponse.next();
  }

  // Local dev can run without credentials. Production must fail closed.
  if (!adminBasicAuthConfigured()) {
    return isProductionRuntime() ? unauthorized() : NextResponse.next();
  }

  if (!verifyAdminBasicAuth(req.headers.get('authorization'))) {
    return unauthorized();
  }
  return NextResponse.next();
}

export const config = {
  matcher: [
    /**
     * Protect everything except Next.js internals and static assets.
     */
    '/((?!_next/static|_next/image|favicon.ico).*)',
  ],
};
