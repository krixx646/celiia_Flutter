import { NextResponse } from 'next/server';

/** Client-facing JSON error. Internal details stay in server logs. */
export function publicError(
  error: string,
  status: number,
  options?: {
    logLabel?: string;
    details?: unknown;
    extra?: Record<string, unknown>;
  }
) {
  if (options?.details !== undefined) {
    console.error(options.logLabel || '[api]', error, options.details);
  }
  return NextResponse.json({ error, ...(options?.extra || {}) }, { status });
}
