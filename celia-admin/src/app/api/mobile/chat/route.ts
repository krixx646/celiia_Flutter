import { NextRequest, NextResponse } from 'next/server';
import {
  convertToModelMessages,
  createUIMessageStreamResponse,
  toUIMessageStream,
  type ModelMessage,
  type UIMessage,
} from 'ai';
import { verifyFirebaseUser } from '@/lib/firebaseAuth';
import { getSupabaseAdmin } from '@/lib/supabaseAdmin';
import { createCeliaAgent, type UserStateSnapshot } from '@/lib/celiaAgent/agent';
import { routeSpecialist } from '@/lib/celiaAgent/specialistRouter';
import { loadRecentConversationHistory } from '@/lib/celiaAgent/conversationHistory';
import { scheduleMemoryExtraction } from '@/lib/celiaAgent/memoryExtractor';
import { loadUserMemory } from '@/lib/celiaAgent/memory';
import { loadOnboardingFacts } from '@/lib/celiaAgent/onboardingFacts';
import { chatMessageTooLong } from '@/lib/chatLimits';
import { consumeRateLimit, rateLimitResponse } from '@/lib/rateLimit';
import { publicError } from '@/lib/apiError';

export const runtime = 'nodejs';
export const maxDuration = 60;

type ApprovalDecision = {
  approvalId: string;
  approved: boolean;
};

type ChatBody = {
  /** Omit to start a new conversation. */
  conversationId?: string;
  /** The new user message. Omitted when only answering a pending approval. */
  message?: string;
  /** Minutes east of UTC on the device, so "today" matches the app. */
  tzOffsetMinutes?: number;
  /** Profile/targets the backend can't read itself (they live in Firestore). */
  state?: UserStateSnapshot;
  /** Responses to tool confirmations Celia asked for on a previous turn. */
  approvals?: ApprovalDecision[];
};

/** Shape of a tool part waiting on a decision, as stored in `chat_messages.parts`. */
type ApprovalRequestedPart = {
  state: string;
  approval?: { id?: string };
};

/**
 * Records the user's decisions on the tool parts that asked for them and
 * returns the messages that changed, so they can be written back.
 */
function applyApprovals(history: UIMessage[], decisions: ApprovalDecision[]) {
  const byId = new Map(decisions.map((d) => [d.approvalId, d.approved]));
  const changed: UIMessage[] = [];

  for (const message of history) {
    if (message.role !== 'assistant') continue;
    let touched = false;

    message.parts = message.parts.map((part) => {
      const candidate = part as ApprovalRequestedPart;
      if (candidate.state !== 'approval-requested') return part;

      const id = candidate.approval?.id;
      if (!id || !byId.has(id)) return part;

      touched = true;
      return {
        ...part,
        state: 'approval-responded',
        // Keeping the original approval object preserves the signature that
        // binds this decision to the tool call it came from.
        approval: { ...candidate.approval, approved: byId.get(id) },
      } as UIMessage['parts'][number];
    });

    if (touched) changed.push(message);
  }

  return changed;
}

function titleFrom(message: string) {
  const trimmed = message.trim().replace(/\s+/g, ' ');
  return trimmed.length <= 60 ? trimmed : `${trimmed.slice(0, 57)}...`;
}

export async function POST(req: NextRequest) {
  try {
    if (!process.env.DEEPSEEK_API_KEY) {
      return NextResponse.json({ error: 'DEEPSEEK_API_KEY is not configured' }, { status: 500 });
    }

    const user = await verifyFirebaseUser(req);
    if (!user) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    if (!(await consumeRateLimit(`chat:${user.uid}`, 30, 60_000))) {
      return rateLimitResponse();
    }

    const body = (await req.json()) as ChatBody;
    const messageText = String(body.message || '').trim();
    const approvals = Array.isArray(body.approvals) ? body.approvals : [];

    if (!messageText && approvals.length === 0) {
      return NextResponse.json({ error: 'Missing message' }, { status: 400 });
    }
    if (chatMessageTooLong(messageText)) {
      return NextResponse.json({ error: 'Message is too long' }, { status: 400 });
    }

    const tzOffsetMinutes = Number.isFinite(body.tzOffsetMinutes)
      ? Number(body.tzOffsetMinutes)
      : 0;

    const supabase = getSupabaseAdmin();

    // Resolve the conversation, refusing ids that belong to someone else.
    let conversationId = body.conversationId?.trim() || '';
    if (conversationId) {
      const { data: existing } = await supabase
        .from('chat_conversations')
        .select('id,user_id')
        .eq('id', conversationId)
        .maybeSingle();

      if (!existing || existing.user_id !== user.uid) {
        return NextResponse.json({ error: 'Conversation not found' }, { status: 404 });
      }
    } else {
      // mode separates Avatar Mode threads from the chat tab. The column was
      // added in 20260830_chat_conversations_mode.sql; until that migration
      // lands on a given database, inserting with mode fails and every new
      // chat shows "Could not start conversation". Fall back so chat keeps
      // working, and Avatar Mode shares the same table until the column exists.
      const row: Record<string, string> = {
        user_id: user.uid,
        title: messageText ? titleFrom(messageText) : 'New chat',
        mode: 'chat',
      };

      let { data: created, error: createErr } = await supabase
        .from('chat_conversations')
        .insert(row)
        .select('id')
        .single();

      if (createErr?.code === 'PGRST204' || /mode/i.test(createErr?.message || '')) {
        delete row.mode;
        ({ data: created, error: createErr } = await supabase
          .from('chat_conversations')
          .insert(row)
          .select('id')
          .single());
      }

      if (createErr || !created) {
        return publicError('Could not start conversation', 500, {
          logLabel: '[chat]',
          details: createErr?.message,
        });
      }
      conversationId = String(created.id);
    }

    const history: UIMessage[] = await loadRecentConversationHistory(
      supabase,
      conversationId
    );

    // Answers to the confirmations Celia asked for last turn. The decision has
    // to be written onto the tool part that requested it: the agent matches an
    // approval to its pending tool call by id and checks the signature it
    // issued, so a free-standing approval message leaves the call pending and
    // the turn produces nothing.
    if (approvals.length > 0) {
      const changed = applyApprovals(history, approvals);
      for (const message of changed) {
        await supabase
          .from('chat_messages')
          .update({ parts: message.parts })
          .eq('id', message.id)
          .eq('conversation_id', conversationId)
          .eq('user_id', user.uid);
      }
    }

    if (messageText) {
      history.push({
        id: crypto.randomUUID(),
        role: 'user',
        parts: [{ type: 'text', text: messageText }],
      });
    }

    const messages: ModelMessage[] = await convertToModelMessages(history);

    // Persist the user's turn now, so it isn't lost if generation fails.
    if (messageText) {
      await supabase.from('chat_messages').insert({
        conversation_id: conversationId,
        user_id: user.uid,
        role: 'user',
        content: messageText,
        parts: [{ type: 'text', text: messageText }],
      });
      scheduleMemoryExtraction({
        uid: user.uid,
        conversationId,
        mode: 'chat',
      });
    }

    const lastForDebug = messages.at(-1);
    console.log(
      '[chat] resume-debug',
      JSON.stringify({
        count: messages.length,
        lastRole: lastForDebug?.role,
        lastTypes: Array.isArray(lastForDebug?.content)
          ? lastForDebug.content.map((p) => p.type)
          : typeof lastForDebug?.content,
        approvalsIn: approvals,
      })
    );

    // Allergies and injuries come from the database, not the request body: a
    // safety constraint the client could rewrite is not a constraint.
    // Memory is loaded the same way, and in parallel, so it adds no extra wait.
    const [onboarding, memory] = await Promise.all([
      loadOnboardingFacts(user.uid),
      loadUserMemory(user.uid, {
        query: messageText,
        conversationId,
      }),
    ]);
    const specialist = routeSpecialist({
      message: messageText,
      history,
      approvalIds: approvals.map((approval) => approval.approvalId),
    });
    const agent = createCeliaAgent(
      {
        uid: user.uid,
        tzOffsetMinutes,
        targets: body.state?.targets ?? null,
        onboarding,
      },
      { ...body.state, onboarding, memory },
      specialist
    );
    const result = await agent.stream({ messages });

    return createUIMessageStreamResponse({
      headers: {
        'x-conversation-id': conversationId,
        'x-celia-specialist': specialist,
      },
      stream: toUIMessageStream({
        stream: result.stream,
        // Required for resuming an approved tool call: the call was made on a
        // previous turn, so without the conversation here the stream has no
        // tool part to attach the result to and throws "no tool invocation
        // found for tool call id".
        originalMessages: history,
        // The SDK's default swallows the cause behind "An error occurred.",
        // which leaves nothing to debug from once this is running on a device.
        onError: (error) => {
          console.error('[chat] stream error', error);
          return error instanceof Error ? error.message : String(error);
        },
        onEnd: async ({ responseMessage, isContinuation }) => {
          const parts = responseMessage.parts ?? [];
          const text = parts
            .filter((part): part is { type: 'text'; text: string } => part.type === 'text')
            .map((part) => part.text)
            .join('\n')
            .trim();

          // A turn that died before producing anything would otherwise leave an
          // empty row that the next turn feeds back to the model as history.
          if (parts.length === 0) return;

          if (isContinuation) {
            // Answering an approval extends the assistant message that asked
            // for it, so the stored turn is rewritten rather than duplicated.
            await supabase
              .from('chat_messages')
              .update({ content: text, parts })
              .eq('id', responseMessage.id)
              .eq('user_id', user.uid);
          } else {
            await supabase.from('chat_messages').insert({
              conversation_id: conversationId,
              user_id: user.uid,
              role: 'assistant',
              content: text,
              parts,
            });
          }

          await supabase
            .from('chat_conversations')
            .update({ updated_at: new Date().toISOString() })
            .eq('id', conversationId);

          scheduleMemoryExtraction({
            uid: user.uid,
            conversationId,
            mode: 'chat',
          });
        },
      }),
    });
  } catch (e) {
    return publicError('Unexpected error', 500, {
      logLabel: '[chat]',
      details: e instanceof Error ? e.message : String(e),
    });
  }
}
