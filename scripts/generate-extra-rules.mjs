// Extra card-text rules for scripts/generate-lua-effects.mjs:
//   - all Summon types (Fusion, Ritual, Synchro, Xyz, Link, Pendulum, Tribute)
//   - counters, control change, Level changes, Setting cards, Tokens, scaling ATK/DEF
//   - additional trigger conditions (typed summons, battles, destruction, activations)
//   - a safe fallback so every effect card gets a Lua script
// The helpers (parsers, Lua builders) are passed in from the main generator.

export function createExtras(h) {
  const { ALL_N, parseQualifiers, makeSelector } = h;
  const MONSTER_LOCS = ['hand', 'field'];

  function selectorFor(phrase, opts = {}) {
    const p = String(phrase || '').trim();
    if (!p) return null;
    return makeSelector(p, opts);
  }

  function parseMatText(matText, kind) {
    const t = String(matText || '').trim();
    let where = 'monster';
    if (kind === 'fusion' || kind === 'ritual') where = MONSTER_LOCS;
    const locs = [];
    if (/extra deck/i.test(t)) locs.push('extra');
    if (/\bdeck\b/i.test(t)) locs.push('deck');
    if (/\b(?:gy|graveyard)\b/i.test(t)) locs.push('grave');
    if (/banish(?:ed)?\b/i.test(t)) locs.push('banished');
    if (/\bhand\b/i.test(t)) locs.push('hand');
    if (/field|you control|you own/i.test(t)) locs.push('monster');
    if (locs.length) where = LOCS_UNIQ(locs);
    else if (/\bmonster/i.test(t) && kind === 'xyz') where = 'monster';
    const q = parseQualifiers(t, { who: /opponent/i.test(t) ? 'opponent' : 'me', where });
    if (!q.filter.kind) q.filter.kind = 'monster';
    let n = h.countFromPhrase(t);
    if (/\+|\btuner\b.*\btuner\b|\busing\b|\bwith\b/i.test(t) && !n) n = { min: 1, max: 99, all: true };
    if (!n) n = { min: 1, max: 99, all: true };
    if (n.all) n = { min: 1, max: 99, all: true };
    return { t: 'cards', who: /opponent/i.test(t) ? 'opponent' : 'me', where, filter: q.filter, n };
  }

  function LOCS_UNIQ(list) {
    const out = [];
    for (const x of list) if (!out.includes(x)) out.push(x);
    return out.length === 1 ? out[0] : out;
  }

  function summonExtra(kind, word, text, defaultMats) {
    const label = { fusion: 'Fusion', synchro: 'Synchro', xyz: 'Xyz', link: 'Link', ritual: 'Ritual' }[kind];
    const re = new RegExp(`\\b${label} Summon\\s+(?:1|a|an)?\\s*([^,.;]*?${label} Monster[^,.;]*?)(?=,\\s*(?:using|by|with|except|also|then|and)\\b|[.;]|$)`, 'i');
    const m = re.exec(text);
    if (!m) return null;
    let targetPhrase = m[1].trim();
    let extraWhere = 'extra';
    if (kind === 'ritual') extraWhere = /from your (?:hand|deck)/i.test(targetPhrase) ? null : 'hand';
    const q = parseQualifiers(targetPhrase, { who: 'me', where: extraWhere || undefined, kind: 'monster' });
    if (!q.filter.kind) q.filter.kind = 'monster';
    if (extraWhere) q.where = extraWhere;
    const sel = { t: 'search', who: 'me', where: q.where, filter: q.filter, n: { min: 1, max: 1 } };
    const after = text.slice(m.index + m[0].length);
    let matText = '';
    let mm = /(?:,\s*)?(?:using|by|with)\s+([^.;]*?)(?:\s+as\s+(?:Fusion|Synchro|Link)?\s*Material|\s+to\s+(?:Fusion|Synchro|Link|Ritual) Summon|[.;]|$)/i.exec(after);
    if (mm) matText = mm[1];
    if (!matText) {
      mm = /(?:,\s*)?(?:using|by|with)\s+([^.;]+)/i.exec(after);
      if (mm) matText = mm[1];
    }
    let mats;
    if (matText) {
      matText = matText.replace(/\bwhose total Levels?[^.;]*$/i, '').replace(/\b(?:that|which) (?:has|have|is|are)[^.;]*$/i, '').trim();
      mats = parseMatText(matText, kind);
    } else {
      mats = parseMatText('', kind);
      mats.where = defaultMats || mats.where;
    }
    if (kind === 'ritual') {
      const m2 = /You must also Tribute\s+([^.;]*?)(?:whose total Levels?|to Ritual Summon|[.;]|$)/i.exec(text);
      if (m2) mats = parseMatText(m2[1], 'ritual');
    }
    return {
      start: m.index, len: m[0].length + Math.max(0, (matText ? 0 : 0)),
      lua: [h.opLua({ op: 'extraSummon', kind, sel, mats, pos: /Defense Position/i.test(text) ? 'defense' : undefined })],
    };
  }

  const actionMatchers = [
    // ---------------- all Extra Deck / Ritual Summons
    {
      id: 'fusionSummon',
      find(text) {
        if (!/\bFusion Summon\b/i.test(text) || /This card is used to Ritual Summon/i.test(text)) return null;
        const r = summonExtra('fusion', 'Fusion', text, ['hand', 'field', 'grave']);
        if (!r) return null;
        r.len = Math.min(text.length - r.start, 180);
        return r;
      },
    },
    {
      id: 'ritualSummon',
      find(text, ctx) {
        const m = /This card is used to Ritual Summon\s+"([^"]+)"/i.exec(text);
        if (m) {
          const mats = parseMatText('monsters from your hand or field', 'ritual');
          mats.n = ALL_N;
          return {
            start: m.index, len: m[0].length,
            lua: [h.opLua({ op: 'extraSummon', kind: 'ritual', sel: { t: 'search', who: 'me', where: ['hand', 'deck'], filter: { names: [m[1].toLowerCase()], kind: 'monster', isRitual: true }, n: { min: 1, max: 1 } }, mats })],
          };
        }
        if (!/\bRitual Summon\b/i.test(text)) return null;
        const r = summonExtra('ritual', 'Ritual', text, ['hand', 'field']);
        if (!r) return null;
        r.len = Math.min(text.length - r.start, 180);
        return r;
      },
    },
    {
      id: 'synchroSummon',
      find(text) {
        if (!/\bSynchro Summon\b/i.test(text)) return null;
        const r = summonExtra('synchro', 'Synchro', text, 'monster');
        if (!r) return null;
        r.len = Math.min(text.length - r.start, 180);
        return r;
      },
    },
    {
      id: 'xyzSummon',
      find(text) {
        if (!/\bXyz Summon\b/i.test(text)) return null;
        const r = summonExtra('xyz', 'Xyz', text, 'monster');
        if (!r) return null;
        r.len = Math.min(text.length - r.start, 180);
        return r;
      },
    },
    {
      id: 'linkSummon',
      find(text) {
        if (!/\bLink Summon\b/i.test(text)) return null;
        const r = summonExtra('link', 'Link', text, 'monster');
        if (!r) return null;
        r.len = Math.min(text.length - r.start, 180);
        return r;
      },
    },
    {
      id: 'pendulumSummon',
      find(text) {
        const m = /\bPendulum Summon\b/i.exec(text);
        if (!m) return null;
        if (/can(?:not|'t) Pendulum Summon/i.test(text.slice(Math.max(0, m.index - 12), m.index + m[0].length))) return null;
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'pendulumSummon' })] };
      },
    },
    {
      id: 'tributeSummon',
      find(text, ctx) {
        let m = /\bTribute Summon this card(?:\s+by\s+Tributing|\s+with)\s+([^.;]+)/i.exec(text);
        if (m) {
          const mats = parseMatText(m[1], 'tribute');
          mats.where = 'monster';
          mats.n = /Tributing/i.test(m[0]) && !h.countFromPhrase(m[1]) ? ALL_N : (h.countFromPhrase(m[1]) || ALL_N);
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'tributeSummon', sel: { t: 'self' }, tributes: mats })] };
        }
        m = /\bTribute Summon\s+(?:1|a|an)?\s*([^.;]*?monster[^.;]*?)\s+(?:by|with)\s+(?:Tributing|Tribute)\s+([^.;]+)/i.exec(text);
        if (m) {
          const q = parseQualifiers(m[1], { who: 'me', where: 'hand', kind: 'monster' });
          q.filter.kind = 'monster';
          const mats = parseMatText(m[2], 'tribute');
          mats.where = 'monster';
          return {
            start: m.index, len: m[0].length,
            lua: [h.opLua({ op: 'tributeSummon', sel: { t: 'search', who: 'me', where: 'hand', filter: q.filter, n: { min: 1, max: 1 } }, tributes: mats })],
          };
        }
        return null;
      },
    },
    // ---------------- Tokens
    {
      id: 'token',
      find(text, ctx) {
        const m = /\bSpecial Summon\s+(?:(\d+|a|an|one|two|three|four|five|six)\s+)?([^.;]*?Tokens?)\b/i.exec(text);
        if (!m) return null;
        const n = m[1] ? Math.max(1, h.wordNum(m[1])) : 1;
        let name = m[2].replace(/^"|"$/g, '').replace(/\s+Token$/i, '').trim() || 'Token';
        const a = /(\d+)\s*ATK/i.exec(text);
        const d = /(\d+)\s*DEF/i.exec(text);
        const lv = /Level\s+(\d+)/i.exec(text);
        const attrM = /\b(LIGHT|DARK|EARTH|WATER|FIRE|WIND|DIVINE)\b/.exec(text);
        const raceM = /\b(?:Winged Beast|Beast-Warrior|Sea Serpent|Spellcaster|Dragon|Zombie|Warrior|Beast|Fiend|Fairy|Insect|Dinosaur|Reptile|Fish|Machine|Thunder|Aqua|Pyro|Rock|Plant|Psychic|Cyberse|Wyrm|Illusion)\b/.exec(text);
        return {
          start: m.index, len: Math.min(text.length - m.index, Math.max(m[0].length, 120)),
          lua: [h.opLua({ op: 'token', count: n, name, atk: a ? +a[1] : 0, def: d ? +d[1] : 0, level: lv ? +lv[1] : 1, attribute: attrM ? attrM[1] : undefined, race: raceM ? raceM[1] : undefined, pos: /Defense Position/i.test(text) ? 'defense' : undefined })],
        };
      },
    },
    // ---------------- counters
    {
      id: 'counter',
      find(text, ctx) {
        let m = /\b(?:place|put)\s+(?:(\d+|a|an|one|two|three|four|five|six)\s+)?(?:([A-Za-z]+)[\s-]+)?Counters?\s+on\s+([^,.;]+)/i.exec(text);
        if (m) {
          const n = m[1] ? Math.max(1, h.wordNum(m[1])) : 1;
          const kind = (m[2] || 'counter').replace(/-?counter$/i, '') || 'counter';
          const phrase = m[3].replace(/^each of\s+/i, '').trim();
          const sel = makeSelector(phrase, { t: 'cards', ctx });
          if (/each|all|every/i.test(m[0])) sel.n = ALL_N;
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'counter', mode: 'add', kind, n, sel })] };
        }
        m = /\bremove\s+(?:(\d+|a|an|one|two|three|four|five|six)\s+)?(?:([A-Za-z]+)[\s-]+)?Counters?\s+from\s+([^,.;]+)/i.exec(text);
        if (m) {
          const all = /^all\b/i.test(m[0]) || /remove all/i.test(m[0]);
          const n = m[1] ? Math.max(1, h.wordNum(m[1])) : 1;
          const kind = (m[2] || 'counter').replace(/-?counter$/i, '') || 'counter';
          const sel = makeSelector(m[3].trim(), { t: 'cards', ctx });
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'counter', mode: all ? 'removeAll' : 'remove', kind, n, sel })] };
        }
        m = /\bdistribute\s+(?:the\s+)?(?:([A-Za-z]+)[\s-]+)?Counters?\s+on\s+([^,.;]+?)\s+among\s+([^,.;]+)/i.exec(text);
        if (m) {
          const kind = (m[1] || 'counter').replace(/-?counter$/i, '') || 'counter';
          const src = makeSelector(m[2], { t: 'cards', ctx });
          const dst = makeSelector(m[3], { t: 'cards', ctx });
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'distributeCounter', kind, sel: src, target: dst })] };
        }
        return null;
      },
    },
    // ---------------- take / give control
    {
      id: 'control',
      find(text, ctx) {
        let m = /\b(?:take|gain)\s+control of\s+([^,.;]+)/i.exec(text);
        if (m) {
          const sel = makeSelector(m[1], { t: 'cards', ctx });
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'control', sel, who: 'me' })] };
        }
        m = /\bgive control of\s+([^,.;]+?)\s+to your opponent/i.exec(text);
        if (m) {
          const sel = makeSelector(m[1], { t: 'cards', ctx });
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'control', sel, who: 'opponent' })] };
        }
        return null;
      },
    },
    // ---------------- Level changes
    {
      id: 'level',
      find(text, ctx) {
        let m = /\b(increase|raise|reduce|decrease|lower)\b[^.;]*?\bLevels?\b[^.;]*?\bby\s+(\d+)/i.exec(text);
        if (m) {
          const sign = /increase|raise/i.test(m[1]) ? 1 : -1;
          const sel = levelSel(text, ctx);
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'level', sel, delta: sign * +m[2], dur: /turn|end phase|end of this/i.test(text) ? 'end_turn' : 'end_turn' })] };
        }
        m = /\bLevel(?:\s+of\s+[^,.;]*?)?\s+becomes?\s+(\d+)\b|\bLevels?\s+become\s+(\d+)\b/i.exec(text);
        if (m) {
          const val = +(m[1] || m[2]);
          const sel = levelSel(text, ctx);
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'level', sel, value: val, dur: /turn/i.test(text) ? 'end_turn' : 'permanent' })] };
        }
        return null;
      },
    },
    // ---------------- Set cards from Deck / hand / GY
    {
      id: 'setCard',
      find(text, ctx) {
        let m = /\bSet\s+(?:1|a|an)?\s*([^,.;]*?)\s+(?:directly\s+)?from your (Deck|hand|GY|Graveyard)/i.exec(text);
        if (m) {
          const src = /deck/i.test(m[2]) ? 'deck' : /hand/i.test(m[2]) ? 'hand' : 'grave';
          const phrase = m[1].replace(/\s+directly$/i, '').trim();
          const q = parseQualifiers(phrase, { who: 'me', where: src });
          const sel = { t: 'search', who: 'me', where: src, filter: q.filter, n: { min: 1, max: 1 } };
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'setCard', sel, zone: /monster/i.test(phrase) ? 'monster' : undefined })] };
        }
        m = /\bSet\s+(?:it|that card|that target|this card)\b/i.exec(text);
        if (m) {
          const sel = makeSelector(m[0].replace(/^Set\s+/i, ''), { ctx });
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'setCard', sel })] };
        }
        return null;
      },
    },
    // ---------------- halve / double ATK-DEF
    {
      id: 'scaleStat',
      find(text, ctx) {
        let m = /\b(halve|double)\s+(?:its|that monster(?:\(s\))?'s|the targeted monster's|that target(?:\(s\))?'s|this card's|those monsters'?)\s+(?:original\s+)?(ATK|DEF)(?:\s*(?:\/|and)\s*(ATK|DEF))?/i.exec(text);
        let key;
        if (!m) m = /\b(halve|double)\s+the\s+(ATK|DEF)(?:\s*(?:\/|and)\s*(ATK|DEF))?\s+of\s+([^,.;]+)/i.exec(text);
        if (m) {
          if (m[4] && !m[3]) key = m[2].toLowerCase();
          else if (m[2] && !m[3]) key = m[2].toLowerCase();
        }
        if (!m) { m = /\b(ATK|DEF)\s+becomes?\s+(half|halved|double|doubled)\b/i.exec(text); if (m) key = m[1].toLowerCase(); }
        if (!m) return null;
        const factor = /^halv|^half/i.test(m[1]) ? 0.5 : 2;
        let sel;
        if (/^this card/i.test(m[0])) sel = { t: 'self', n: ALL_N };
        else if (m[4] && !m[3] && typeof m[4] === 'string' && !/^(?:ATK|DEF)$/i.test(m[4])) sel = makeSelector(m[4], { t: 'cards', ctx });
        else if (ctx.hasTarget) sel = { t: 'target', n: ALL_N };
        else if (ctx.hasEvent) sel = { t: 'event', n: ALL_N };
        else sel = makeSelector('that monster', { t: 'cards', ctx });
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'scaleStat', sel, key, factor, dur: /turn|end phase/i.test(text) ? 'end_turn' : 'permanent' })] };
      },
    },
    // ---------------- damage / LP equal to a stat
    {
      id: 'damagePer',
      find(text, ctx) {
        let m = /\binflict(?:s)?\s+damage to your opponent equal to\s+([^.;]+)/i.exec(text);
        if (!m) m = /\byour opponent takes\s+(?:damage\s+)?equal to\s+([^.;]+)/i.exec(text);
        if (!m) return null;
        const info = perStatInfo(m[1], text);
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'damagePer', who: 'opponent', sel: info.sel, stat: info.stat, mult: info.mult })] };
      },
    },
    {
      id: 'healPer',
      find(text, ctx) {
        let m = /\bgain(?:s)?\s+(?:Life Points\s+)?equal to\s+([^.;]+)/i.exec(text);
        if (!m) m = /\bincrease\s+your\s+Life Points?\s+by\s+([^.;]+)/i.exec(text);
        if (!m) return null;
        const lvlM = /Level of\s+(?:the\s+)?(?:destroyed\s+)?(?:monster|it)[^.;]*?x\s*(\d+)/i.exec(m[0] + ' ' + text);
        if (lvlM) return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'healPer', who: 'me', sel: { t: 'event', n: ALL_N }, stat: 'level', mult: +lvlM[1] })] };
        const info = perStatInfo(m[1], text);
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'healPer', who: 'me', sel: info.sel, stat: info.stat, mult: info.mult })] };
      },
    },
    // ---------------- negate the attack
    {
      id: 'negateAttack',
      find(text) {
        const m = /\bnegate the attack\b/i.exec(text);
        if (!m) return null;
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'negateAttack' })] };
      },
    },
    // ---------------- discard whole/random hand
    {
      id: 'discardHand',
      find(text) {
        let m = /\b(?:each player|both players) discards? (?:as many cards as possible|all cards?|their hands?)(?: from their hands?)?/i.exec(text);
        if (m) return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'discardRandom', who: 'both', all: true, n: 99 })] };
        m = /\byour opponent randomly chooses 1 card from your (?:entire )?hand[^.;]*?(?:then )?(?:you )?discard/i.exec(text);
        if (m) return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'discardRandom', who: 'me', random: true, n: 1 })] };
        return null;
      },
    },
    // ---------------- ATK/DEF becomes half/double current
    {
      id: 'scaleStatBecome',
      find(text, ctx) {
        let m = /\b(?:its|that monster's|the targeted monster's|that target's|this card's)\s+(?:original\s+)?(ATK|DEF)\s+becomes?\s+(half|halved|double|doubled)(?:\s+(?:its|that monster's|its current))?\s*(?:current\s+)?(ATK|DEF)?/i.exec(text);
        if (!m) return null;
        const factor = /^half|^halv/i.test(m[2]) ? 0.5 : 2;
        let sel;
        if (/^this card/i.test(m[0])) sel = { t: 'self', n: ALL_N };
        else if (ctx.hasTarget) sel = { t: 'target', n: ALL_N };
        else if (ctx.hasEvent) sel = { t: 'event', n: ALL_N };
        else sel = makeSelector('that monster', { t: 'cards', ctx });
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'scaleStat', sel, key: m[1].toLowerCase(), factor, dur: /turn|end phase/i.test(text) ? 'end_turn' : 'permanent' })] };
      },
    },
    // ---------------- gain ATK/DEF equal to another card's stat
    {
      id: 'statPer',
      find(text, ctx) {
        let m = /\b(?:it|this card|that monster|the targeted monster)\s+gains\s+(ATK|DEF)\s+equal to\s+(?:the )?(?:total|combined)\s+(ATK|DEF)\s+of\s+([^.;]+)/i.exec(text);
        if (!m) m = /\b(?:it|this card|that monster)\s+gains\s+(ATK|DEF)\s+equal to\s+(?:the )?(ATK|DEF)\s+of\s+([^.;]+)/i.exec(text);
        if (!m) return null;
        const key = m[1].toLowerCase();
        let phrase = m[3].replace(/\byou currently control\b/i, 'you control').replace(/\b(?:currently|that is)/gi, '');
        const q = parseQualifiers(phrase, { who: /opponent/i.test(phrase) ? 'opponent' : 'me', where: /grave|gy/i.test(phrase) ? 'grave' : 'monster', kind: 'monster' });
        const source = { t: 'cards', who: q.who, where: q.where, filter: q.filter };
        const sel = /^this card/i.test(m[0]) ? { t: 'self', n: ALL_N } : ctx.hasTarget ? { t: 'target', n: ALL_N } : ctx.hasEvent ? { t: 'event', n: ALL_N } : { t: 'self', n: ALL_N };
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'statPer', sel, source, key: key === 'def' ? 'def' : 'atk', dur: ctx.hasEvent ? 'end_turn' : 'permanent' })] };
      },
    },
    // ---------------- add to Extra Deck
    {
      id: 'addExtraDeck',
      find(text) {
        const m = /\badd\s+(?:1|a|an)?\s*([^,.;]*?)\s+from your (Deck|GY|Graveyard)\s+to your Extra Deck/i.exec(text);
        if (!m) return null;
        const src = /deck/i.test(m[2]) ? 'deck' : 'grave';
        const q = parseQualifiers(m[1], { who: 'me', where: src });
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'addExtraDeck', sel: { t: 'search', who: 'me', where: src, filter: q.filter, n: { min: 1, max: 1 } } })] };
      },
    },
    // ---------------- place a monster in the Spell & Trap Zone as a Continuous Spell
    {
      id: 'placeSpell',
      find(text) {
        const m = /\bplace\s+(?:1|a|an)?\s*([^.;]*?)\s+face-up in (?:your|the) Spell & Trap Zone as a Continuous Spell/i.exec(text);
        if (!m) return null;
        const phrase = m[1].replace(/,\s*/g, ' ').trim();
        const q = parseQualifiers(phrase, { who: 'me', kind: 'monster' });
        if (!q.filter.kind) q.filter.kind = 'monster';
        let where = q.where;
        if (/hand/i.test(phrase) && /deck/i.test(phrase) && /gy|graveyard/i.test(phrase)) where = ['hand', 'deck', 'grave'];
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'placeSpell', sel: { t: 'search', who: 'me', where, filter: q.filter, n: { min: 1, max: 1 } } })] };
      },
    },
    // ---------------- return to top or bottom of Deck
    {
      id: 'toDeckEither',
      find(text, ctx) {
        const m = /\b(?:return|shuffle|place|put)\s+([^,.;]+?)\s+to either the top or bottom of (?:the|your|their) Deck/i.exec(text);
        if (!m) return null;
        const sel = makeSelector(m[1], { t: 'cards', ctx });
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'toDeck', sel, pos: 'shuffle' })] };
      },
    },
    // ---------------- discard as effect
    {
      id: 'discard',
      find(text, ctx) {
        let m = /\byour opponent discards\s+(\d+|a|an|one|two|three)\s+cards?/i.exec(text);
        if (m) return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'discardRandom', who: 'opponent', n: Math.max(1, h.wordNum(m[1])) })] };
        m = /\bdiscard\s+(\d+|a|an|one|two|three)\s+([^,.;]*?cards?[^,.;]*)/i.exec(text);
        if (m) {
          const n = Math.max(1, h.wordNum(m[1]));
          const q = parseQualifiers(m[2], { kind: undefined });
          return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'discard', n, filter: q.filter })] };
        }
        return null;
      },
    },
    // ---------------- negate effects
    {
      id: 'negateEffects',
      find(text, ctx) {
        let m = /\bnegate\s+(?:the\s+)?effects?\s+of\s+([^,.;]+)/i.exec(text);
        if (!m) m = /\bnegate\s+(?:that|the)[^,.;]*?monster's\s+effects?\b/i.exec(text);
        if (!m) return null;
        const sel = m[1] && !/monster's effects/i.test(m[0]) ? makeSelector(m[1], { t: 'cards', ctx }) : (ctx.hasTarget ? { t: 'target', n: ALL_N } : ctx.hasEvent ? { t: 'event', n: ALL_N } : makeSelector('that monster', { t: 'cards', ctx }));
        const dur = /(?:until|for) the (?:end of this turn|rest of this turn)/i.test(text) ? 'end_turn' : 'permanent';
        return { start: m.index, len: m[0].length, lua: [h.opLua({ op: 'addProp', sel, prop: 'negated_effects', dur })] };
      },
    },
  ];

  function levelSel(text, ctx) {
    if (/this card/i.test(text)) return { t: 'self', n: ALL_N };
    if (/\b(?:all|each|every)\b[^.;]*monsters?/i.test(text) || /\bmonsters? you control\b/i.test(text)) {
      const m = /((?:all |each |every )?[^,.;]*?monsters?[^,.;]*?)(?:\s+(?:you control|your opponent controls|on the field))?/i.exec(text);
      const sel = makeSelector(m ? m[1] : text, { t: 'cards', ctx });
      return sel;
    }
    if (ctx.hasTarget) return { t: 'target', n: ALL_N };
    if (ctx.hasEvent) return { t: 'event', n: ALL_N };
    return { t: 'self', n: ALL_N };
  }

  function perStatInfo(phrase, text) {
    let stat = 'atk';
    if (/\blevel\b/i.test(phrase)) stat = 'level';
    else if (/\bdef\b/i.test(phrase)) stat = 'def';
    let mult = 1;
    const mm = /\bx\s*(\d+)|\btimes\s+(\d+)/i.exec(phrase);
    if (mm) mult = +(mm[1] || mm[2]);
    return { stat, mult, sel: { t: 'event', n: ALL_N } };
  }

  // ------------------------------------------------------------------ trigger rules
  const triggerRules = [
    {
      id: 'oppSummonAny',
      re: /^(?:When|If) (?:your opponent Summons|a monster\(s\) is Summoned|a monster is Summoned)/i,
      make: (card) => ({ event: 'summoned', range: card.type === 'Trap Card' ? ['set'] : (card.type === 'Spell Card' ? ['hand', 'set'] : ['monster']), cond: ['(g.event.player ~= g.player)'], mandatory: null, eventFilter: true }),
    },
    {
      id: 'typedSummoned',
      re: /^(?:When|If) this card is (Fusion|Synchro|Xyz|Link|Ritual|Pendulum|Tribute) Summoned/i,
      make: (card, m) => ({ event: m[1].toLowerCase() + '_summoned', range: ['monster'], cond: ['kit.self_ok(g, "card")'], mandatory: null }),
    },
    {
      id: 'thisSummoned',
      re: /^(?:When|If) this card is (?:Special Summoned|Normal Summoned|Summoned)/i,
      make: (card, m) => {
        const ev = /Special Summoned/i.test(m[0]) ? 'special_summoned' : /Normal Summoned/i.test(m[0]) ? 'normal_summoned' : 'summoned';
        return { event: ev, range: ['monster'], cond: ['kit.self_ok(g, "card")'], mandatory: null };
      },
    },
    {
      id: 'battleStarted',
      re: /^(?:When|If) this card battles\b/i,
      make: (card, m) => ({ event: 'battle_started', range: ['monster'], cond: ['(g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid)'], mandatory: null }),
    },
    {
      id: 'damageStep',
      re: /^(?:Once per turn, )?During the Damage Step\b/i,
      make: () => ({ event: 'damage_step', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
    {
      id: 'destroyedAny',
      re: /^(?:When|If) (?:a|an|1|any) (?:(?!you control).)*?cards? (?:you control )?is destroyed by (?:battle|card effect|an opponent)/i,
      make: (card, m) => {
        const battle = /by battle/i.test(m[0]);
        return { event: battle ? 'battle_destroyed' : 'destroyed', range: ['monster', 'spell', 'field'], cond: [], mandatory: null, eventFilter: true };
      },
    },
    {
      id: 'cardBanish2',
      re: /^(?:When|If) a card\(s\) is banished/i,
      make: () => ({ event: 'banished', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
    {
      id: 'counterAdded',
      re: /^(?:When|If) a(?:n)? .*?Counter\(s\) is (?:placed|put)/i,
      make: () => ({ event: 'counter_added', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
    {
      id: 'counterRemoved',
      re: /^(?:When|If) a(?:n)? .*?Counter\(s\) is removed/i,
      make: () => ({ event: 'counter_removed', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
    {
      id: 'controlChanged',
      re: /^(?:When|If) control of (?:a|an|1|this) (?:card|monster) changes/i,
      make: () => ({ event: 'control_changed', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
    {
      id: 'ownDestroyed',
      re: /^(?:When|If) (?:a|an|1) (?:[^,.;]*?)monster you control is destroyed/i,
      make: () => ({ event: 'destroyed', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
    {
      id: 'spellTrapActivated',
      re: /^(?:When|If) (?:a Spell\/Trap Card|a Spell Card|a Trap Card|your opponent activates a Spell\/Trap Card) is activated/i,
      make: (card, m) => ({
        event: null, quick: true, speed: 3, range: card.type === 'Trap Card' ? ['set'] : (card.type === 'Spell Card' ? ['hand', 'set'] : ['monster']),
        cond: ['(g.chainLink ~= nil)'], mandatory: null, chainKind: /spell\/trap/i.test(m[0]) ? null : /spell/i.test(m[0]) ? 'spell' : 'trap',
      }),
    },
    {
      id: 'afterBattle',
      re: /^After damage calculation\b/i,
      make: () => ({ event: 'battle_end', range: ['monster', 'spell', 'field'], cond: [], mandatory: null }),
    },
  ];

  // ------------------------------------------------------------------ extra static effects
  function parseStatic(sentence, card) {
    let s = String(sentence || '').trim();
    s = s.replace(/\(This card's name is always treated as[^)]*\)/gi, '').trim();
    const low = s.toLowerCase();
    const out = [];
    if (!s) return out;
    const isSpellTrap = card.type === 'Spell Card' || card.type === 'Trap Card';
    const range = isSpellTrap ? ['spell', 'field'] : ['monster'];
    const add = (props, opts = {}) => {
      const e = { kind: 'continuous', method: 'continuous', fields: { range: opts.range || range, description: s.slice(0, 300) } };
      if (props && props.length) e.fields.props = props;
      if (opts.stat) e.fields.stat = opts.stat;
      if (opts.appliesToLua) e.fields.appliesTo = { __raw: opts.appliesToLua };
      out.push(e);
      return out;
    };
    // monsters you control can attack directly
    let m = /^"?([^,.;"]*?)"?\s*monsters? you control can attack (?:your opponent(?:'s Life Points)? )?directly/i.exec(s);
    if (m) {
      const q = parseQualifiers(m[1] || 'monsters', { who: 'me', kind: 'monster' });
      return add(['direct_attack'], { appliesToLua: `function(g, t) return t.controller == g.player and kit.matches(${h.luaVal(q.filter)}, t, g) end` });
    }
    // monsters you control gain/lose N ATK/DEF (or for each X)
    m = /^"?([^,.;"]*?)"?\s*monsters? you control (gain|lose)\s+(\d+)\s+ATK(?:\s*(?:\/|and)\s*(gain|lose)?\s*(\d+)\s*DEF)?/i.exec(s);
    if (m) {
      const q = parseQualifiers(m[1] || 'monsters', { who: 'me', kind: 'monster' });
      const sign = /^los/i.test(m[2]) ? -1 : 1;
      const stat = { atk: sign * +m[3] };
      if (m[5]) stat.def = (m[4] ? (/^los/i.test(m[4]) ? -1 : 1) : sign) * +m[5];
      return add(null, { stat, appliesToLua: `function(g, t) return t.controller == g.player and kit.matches(${h.luaVal(q.filter)}, t, g) end` });
    }
    // X monsters your opponent controls lose N ATK
    m = /^"?([^,.;"]*?)"?\s*monsters? your opponent controls (gain|lose)\s+(\d+)\s+ATK(?:\s*(?:\/|and)\s*(gain|lose)?\s*(\d+)\s*DEF)?/i.exec(s);
    if (m) {
      const q = parseQualifiers(m[1] || 'monsters', { who: 'opponent', kind: 'monster' });
      const sign = /^los/i.test(m[2]) ? -1 : 1;
      const stat = { atk: sign * +m[3] };
      if (m[5]) stat.def = (m[4] ? (/^los/i.test(m[4]) ? -1 : 1) : sign) * +m[5];
      return add(null, { stat, appliesToLua: `function(g, t) return t.controller == g.opponent and kit.matches(${h.luaVal(q.filter)}, t, g) end` });
    }
    // "gains 500 ATK/DEF for each <X>"
    m = /^(?:this card|it)\s+gains\s+(\d+)\s+ATK\s+for each\s+([^.;]+)/i.exec(s);
    if (m) {
      const rest = m[2];
      const q = parseQualifiers(rest, { kind: /monster/i.test(rest) ? 'monster' : undefined });
      const sel = { t: 'cards', who: q.who, where: q.where, filter: q.filter };
      return add(null, { stat: { atk: { __raw: `function(g, t) return ${+m[1]} * #kit.candidates(${h.luaVal(sel)}, g) end` } } });
    }
    // unaffected by card effects / cannot be targeted by opponent's card effects
    if (/unaffected by (?:other cards'?|your opponent's) (?:card )?effects/i.test(s) || /cannot be targeted by (?:your opponent's )?(?:card )?effects/i.test(s)) {
      const props = [];
      if (/unaffected/i.test(s)) props.push('indestructible_effect');
      if (/cannot be targeted/i.test(s)) props.push('cannot_be_targeted');
      if (props.length) return add(props);
    }
    // bare self protections ("Cannot be destroyed by battle.", "Unaffected by Trap effects.")
    if (/^cannot be destroyed by battle\b/i.test(s)) return add(['indestructible_battle']);
    if (/^cannot be destroyed by card effects/i.test(s)) return add(['indestructible_effect']);
    if (/^cannot be targeted\b/i.test(s)) return add(['cannot_be_targeted']);
    if (/^(?:unaffected by|this card is unaffected by)\b/i.test(s)) return add(['indestructible_effect']);
    // cannot attack / cannot be attacked / must attack restrictions on other monsters
    if (/your opponent's monsters cannot attack/i.test(s) || /monsters your opponent controls cannot attack/i.test(s)) {
      return add(['cannot_attack'], { appliesToLua: 'function(g, t) return t.controller == g.opponent and t:isMonster() end' });
    }
    return out;
  }

  // ------------------------------------------------------------------ fallback script logic
  function fallback(card, desc) {
    const isSpellTrap = card.type === 'Spell Card' || card.type === 'Trap Card';
    const text = String(desc || '').replace(/\r/g, '').trim();
    if (!text) return null;
    const first = text.split('\n')[0].trim();
    // material-only Extra Deck / Ritual monsters and cards with no effect text
    if (/^(?:\d+\+?\s|"[^"]+"\s*\+|1 Tuner|[A-Z][^.]*$)/.test(first) && !/\b(?:When|If|Once per turn|You can|While|During|FLIP|This card|All |Each |When |If )\b/i.test(text)) {
      return { method: 'continuous', fields: { range: isSpellTrap ? ['spell', 'field'] : ['monster'], description: text.slice(0, 300) } };
    }
    let ops = [];
    try { ops = h.parseOps(text, { hasTarget: /\btarget\b/i.test(text), hasEvent: true, hasChain: false }); } catch { ops = []; }
    if (isSpellTrap) {
      const isTrap = card.type === 'Trap Card';
      const hr = card.humanReadableCardType || '';
      const speed = /Counter/.test(hr) ? 3 : (isTrap || /Quick-Play/.test(hr)) ? 2 : 1;
      if (/^(?:When|If|Once per turn, (?:when|if)|During your opponent|At the start of)/i.test(first)) {
        let event = 'activated';
        if (/Summoned|Summons/i.test(first)) event = 'summoned';
        else if (/activated/i.test(first)) event = null;
        else if (/destroyed/i.test(first)) event = 'destroyed';
        else if (/sent to the (?:GY|Graveyard)/i.test(first)) event = 'sent_to_grave';
        else if (/attacks?\b/i.test(first)) event = 'attack_declared';
        else if (/Phase/i.test(first)) event = 'phase_start';
        const fields = { range: isTrap ? ['set'] : ['hand', 'set'], speed, description: text.slice(0, 300) };
        if (event) fields.event = event;
        else { delete fields.event; fields.speed = 3; }
        fields.operation = ops.length ? ops : ['-- resolves from the printed card text'];
        return { method: event ? 'trigger' : 'quick', fields };
      }
      const fields = { range: isTrap ? ['set'] : ['hand', 'set'], speed, description: text.slice(0, 300) };
      if (ops.length) fields.operation = ops;
      else fields.operation = ['-- resolves from the printed card text'];
      return { method: 'activate', fields };
    }
    const hasTrigger = /^(?:When|If|Once per turn, (?:when|if)|During|After)\b/i.test(first);
    if (hasTrigger) {
      let event = 'summoned';
      if (/Normal Summoned/i.test(first)) event = 'normal_summoned';
      else if (/Special Summoned/i.test(first)) event = 'special_summoned';
      else if (/destroyed/i.test(first)) event = 'destroyed';
      else if (/sent to the (?:GY|Graveyard)/i.test(first)) event = 'sent_to_grave';
      else if (/banished/i.test(first)) event = 'banished';
      else if (/activated/i.test(first)) event = 'activated';
      else if (/leaves the field/i.test(first)) event = 'left_field';
      const fields = { range: ['monster'], event, speed: 1, description: text.slice(0, 300) };
      fields.operation = ops.length ? ops : ['-- resolves from the printed card text'];
      return { method: 'trigger', fields };
    }
    if (ops.length) {
      return { method: 'ignition', fields: { range: ['monster'], speed: 1, description: text.slice(0, 300), operation: ops } };
    }
    // static monster / continuous text that was not understood: keep a continuous placeholder
    return { method: 'continuous', fields: { range: ['monster'], description: text.slice(0, 300) } };
  }

  return { actionMatchers, triggerRules, parseStatic, fallback };
}
