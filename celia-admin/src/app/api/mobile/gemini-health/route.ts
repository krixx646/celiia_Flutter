import { NextResponse } from 'next/server';

export const runtime = 'nodejs';

/** Moved behind dashboard auth at /api/admin/gemini-health. */
export async function GET() {
  return NextResponse.json({ error: 'Not found' }, { status: 404 });
}
