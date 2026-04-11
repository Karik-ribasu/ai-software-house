import { describe, expect, it } from 'vitest';
import { workspaceRevision } from './version.js';

describe('workspaceRevision', () => {
  it('returns the Q0 scaffold tag', () => {
    expect(workspaceRevision()).toBe('q0-scaffold');
  });
});
