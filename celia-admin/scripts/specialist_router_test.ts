import assert from 'node:assert/strict';
import test from 'node:test';
import type { UIMessage } from 'ai';
import {
  routeSpecialist,
  specialistForApprovals,
  specialistForTool,
} from '../src/lib/celiaAgent/specialistRouter';

test('routes nutrition questions to Patricia', () => {
  assert.equal(
    routeSpecialist({ message: 'What should I eat for dinner?' }),
    'patricia'
  );
  assert.equal(
    routeSpecialist({ message: 'Registra mi almuerzo' }),
    'patricia'
  );
});

test('routes training questions to Carlos', () => {
  assert.equal(
    routeSpecialist({ message: 'What workout should I do today?' }),
    'carlos'
  );
  assert.equal(
    routeSpecialist({ message: 'Hazme una rutina de 15 minutos' }),
    'carlos'
  );
});

test('keeps mixed or general turns with Celia', () => {
  assert.equal(routeSpecialist({ message: 'Hello, how are you?' }), 'celia');
  assert.equal(
    routeSpecialist({
      message: 'Give me a workout and a meal plan',
    }),
    'celia'
  );
});

test('treats a workout mentioned as context as a food question', () => {
  assert.equal(
    routeSpecialist({ message: 'What should I eat after this workout?' }),
    'patricia'
  );
  assert.equal(
    routeSpecialist({ message: 'What should I eat to recover from squats?' }),
    'patricia'
  );
  assert.equal(
    routeSpecialist({ message: 'What workout should I do after dinner?' }),
    'carlos'
  );
});

test('short follow-ups stay with the previous specialist', () => {
  const history: UIMessage[] = [
    {
      id: 'u1',
      role: 'user',
      parts: [{ type: 'text', text: 'How many calories are in quinoa?' }],
    },
  ];
  assert.equal(
    routeSpecialist({ message: 'and tomorrow?', history }),
    'patricia'
  );
});

test('resumes the specialist who requested the pending write', () => {
  const history: UIMessage[] = [
    {
      id: 'a1',
      role: 'assistant',
      parts: [
        {
          type: 'tool-log_meal',
          toolCallId: 'call-1',
          state: 'approval-requested',
          input: {},
          approval: { id: 'approve-meal' },
        },
      ],
    },
  ];

  assert.equal(specialistForTool('log_meal'), 'patricia');
  assert.equal(specialistForTool('create_routine'), 'carlos');
  assert.equal(
    specialistForApprovals(history, ['approve-meal']),
    'patricia'
  );
  assert.equal(
    routeSpecialist({
      message: '',
      history,
      approvalIds: ['approve-meal'],
    }),
    'patricia'
  );
});
