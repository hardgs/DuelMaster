// Pure (no Node APIs) so compiled card modules can also run in the browser bundle.
export function defineCard(id, build, meta = {}) {
  if (!Number.isInteger(id)) throw new Error('defineCard: id must be an integer passcode');
  if (typeof build !== 'function') throw new Error(`defineCard(${id}): build must be a function`);
  return { id, build, ...meta, compiled: null };
}
