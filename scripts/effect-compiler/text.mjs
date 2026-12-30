// Text helpers of the effect compiler: normalization, clause splitting, Pendulum sections, material lines.

const NUM_WORDS = { one: 1, two: 2, three: 3, four: 4, five: 5, six: 6, seven: 7, eight: 8, nine: 9, ten: 10 };
export const num = (w) => (/^\d+$/.test(String(w)) ? parseInt(w, 10) : NUM_WORDS[String(w).toLowerCase()] ?? null);

export const normalize = (s) => String(s || '')
  .replace(/\r\n?/g, '\n')
  .replace(/[\u201c\u201d]/g, '"').replace(/[\u2018\u2019]/g, "'")
  .replace(/[ \t]+/g, ' ');

/** Splits text into clauses at '.', ';' and ':' (outside quotes / parentheses) and at newlines. */
export function splitClauses(text) {
  const out = [];
  let buf = '', q = false, depth = 0;
  const push = (term) => { const s = buf.trim(); if (s) out.push({ text: s, term }); buf = ''; };
  for (let i = 0; i < text.length; i++) {
    const ch = text[i];
    if (ch === '"') q = !q;
    else if (!q && ch === '(') depth++;
    else if (!q && ch === ')') depth = Math.max(0, depth - 1);
    if (!q && depth === 0 && (ch === '.' || ch === ';' || ch === ':')) {
      if (ch === '.' && /[a-z]/i.test(text[i + 1] || '')) { buf += ch; continue; } // abbreviation, not a sentence end
      buf += ch; push(ch); continue;
    }
    if (ch === '\n') { push('\n'); continue; }
    buf += ch;
  }
  push('.');
  let pos = 0;
  for (const c of out) { c.start = text.indexOf(c.text, pos); pos = c.start + c.text.length; }
  return out;
}

/** Splits "[ Pendulum Effect ] ... [ Monster Effect ] ..." into its two sections. */
export function splitSections(desc) {
  const text = normalize(desc);
  const m = /\[\s*Pendulum Effect\s*\]([\s\S]*?)(?:\[\s*Monster Effect\s*\]([\s\S]*))?$/i.exec(text);
  if (!m) return [{ text, pendulum: false }];
  return [{ text: (m[1] || '').trim(), pendulum: true }, { text: (m[2] || '').trim(), pendulum: false }].filter((s) => s.text);
}

const EXTRA_FRAMES = ['fusion', 'synchro', 'xyz', 'link', 'ritual', 'fusion_pendulum', 'synchro_pendulum', 'xyz_pendulum', 'ritual_pendulum'];
/** The first line of an Extra Deck / Ritual monster's text lists its materials ("2 Level 4 monsters", '"A" + "B"'). */
export function materialLine(card, text) {
  if (!EXTRA_FRAMES.includes(card.frameType)) return null;
  const first = text.split('\n')[0].trim();
  const ok = /^(?:\d+\+?\s+)?(?:(?:illusion|fiend|dragon|machine|warrior|spellcaster|zombie|fairy|beast|aqua|psychic|cyberse|wyrm|plant|insect|rock|thunder|pyro|fish|dinosaur|reptile|winged beast|sea serpent)\s+)?(?:\d+\s+)?tuner\s*\+\s*\d*\+?\s*(?:non-tuners?\s+)?(?:monsters?)?$/i.test(first)
    || /^(?:\d+\+?\s+)?(?:level\s+\d+\s+|rank\s+\d+\s+)?(?:\w+\s+){0,2}monsters?(?:\s*,\s*(?:including|except)\s+.*)?$|monsters? with different names$/i.test(first)
    || /^"[^"]+"\s*\+\s*"[^"]+"(?:\s*\+\s*"[^"]+")*$/.test(first)
    || /^\d+\s+"[^"]+"\s+monsters?$/i.test(first)
    || /^you can (?:ritual\s+)?summon this card with /i.test(first)
    || /^must (?:first )?be (?:special |ritual |synchro |xyz |link |fusion )?summoned/i.test(first)
    || /^cannot be (?:normal |special |synchro |xyz |link |fusion |ritual )?summoned/i.test(first)
    || /^\d+\s+"[^"]+"\s+monsters?$|^"?.*"?\s*\+\s*.*monsters?$/.test(first);
  return ok ? first : null;
}
