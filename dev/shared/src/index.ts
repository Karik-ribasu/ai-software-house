/** Shared types and helpers for Spot3 workspaces. */
export type IsoTimestamp = string;

export function assertNever(x: never): never {
  throw new Error(`Unexpected value: ${String(x)}`);
}
