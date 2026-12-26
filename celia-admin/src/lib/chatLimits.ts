export const MAX_CHAT_MESSAGE_CHARS = 4000;

export function clampChatMessage(raw: string): string {
  return raw.trim().slice(0, MAX_CHAT_MESSAGE_CHARS);
}

export function chatMessageTooLong(raw: string): boolean {
  return raw.trim().length > MAX_CHAT_MESSAGE_CHARS;
}
