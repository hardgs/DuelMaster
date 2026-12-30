// Draws a card in the classic trading-card template (title bar, attribute orb, level stars,
// art window, type line, parchment text box, ATK/DEF footer) + the cropped artwork and
// localized text. Special monster types keep their animated aura behind the frame.
// Template notes: /skills/game-design/SKILL.md
class CardFace {
  // Point this at your own folder once you have downloaded the art (YGOPRODeck can block constant hotlinking).
  static ART = `${globalThis.DM_IMG || '/card-images'}/cards_cropped/`;
  // frame color pairs [light, dark] per card kind
  static FRAMES = {
    normal: ['#d8b46a', '#7c5a1f'],
    effect: ['#e08a4b', '#6e2d0c'],
    ritual: ['#78a2ea', '#1a3270'],
    fusion: ['#b07fdd', '#421d60'],
    synchro: ['#fbf8ee', '#8d8874'],
    xyz: ['#4a4a58', '#07070b'],
    link: ['#3a8fe4', '#07224d'],
    spell: ['#3dae95', '#0b4138'],
    trap: ['#c25a9c', '#4a1538'],
    token: ['#aba89e', '#4b4841'],
  };
  static ATTRS = { DARK: '#5b3a78', LIGHT: '#a87f14', FIRE: '#a83a27', WATER: '#23609c', EARTH: '#70512f', WIND: '#347038', DIVINE: '#96691f' };
  static ATTR_SHORT = { DARK: 'DARK', LIGHT: 'LIGHT', FIRE: 'FIRE', WATER: 'WATER', EARTH: 'EARTH', WIND: 'WIND', DIVINE: 'DIV' };
  static ARROWS = ['top-left', 'top', 'top-right', 'left', 'right', 'bottom-left', 'bottom', 'bottom-right'];
  static n = 0;

  constructor(card, i18n) {
    this.card = card || {};
    this.i18n = i18n;
  }

  static esc(s) {
    return String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  }

  get typeKey() { return `${this.card.frameType || this.card.frame_type || ''} ${this.card.type || ''}`.toLowerCase(); }

  get kind() {
    return ['spell', 'trap', 'token', 'link', 'xyz', 'synchro', 'fusion', 'ritual', 'normal'].find((k) => this.typeKey.includes(k)) || 'effect';
  }

  get pendulum() { return this.typeKey.includes('pendulum'); }

  get theme() { return this.pendulum ? 'pendulum' : this.kind; }

  get special() { return ['pendulum', 'ritual', 'fusion', 'synchro', 'xyz', 'link'].includes(this.theme); }

  get arrows() {
    let m = this.card.linkMarkers ?? this.card.link_markers ?? [];
    if (typeof m === 'string') { try { m = JSON.parse(m); } catch { m = []; } }
    return m.map((a) => (typeof a === 'number' ? a : CardFace.ARROWS.indexOf(String(a).toLowerCase())));
  }

  // one centred line; long text is squeezed to fit instead of spilling out
  line(y, size, value, max, fill, opts = {}) {
    const s = String(value ?? '');
    const fit = s.length * size * 0.56 > max ? ` textLength="${max}" lengthAdjust="spacingAndGlyphs"` : '';
    const dir = typeof this.i18n?.isRTL === 'function' && this.i18n.isRTL() ? 'rtl' : 'ltr';
    const anchor = opts.anchor || 'middle';
    const x = opts.x ?? 50;
    return `<text x="${x}" y="${y}" font-size="${size}" font-weight="700" text-anchor="${anchor}" direction="${dir}" fill="${fill}"${opts.stroke ? ` stroke="${opts.stroke}" stroke-width="${opts.strokeWidth || 0.55}" paint-order="stroke"` : ''}${fit}>${CardFace.esc(s)}</text>`;
  }

  // moving effect behind the card, a different one for every extra or special type
  aura(kind) {
    const each = (list, f) => list.map(f).join('');
    if (kind === 'ritual') { // fire
      const spots = [[12, 8, -20], [31, 6, -6], [50, 5, 0], [69, 6, 7], [88, 8, 20], [4, 44, -48], [3, 84, -42], [5, 124, -36], [96, 44, 48], [97, 84, 42], [95, 124, 36]];
      return each(spots, ([x, y, r], i) => `<g transform="translate(${x} ${y}) rotate(${r})"><g class="fl" style="animation-delay:-${(i * 0.23) % 0.7}s"><path d="M0 6C-13 2-8-12 0-27C1-14 13-12 9-1C7 4 4 6 0 6Z" fill="#2f6bff" opacity=".8"/><path d="M0 4C-6 1-3-7 0-16C1-8 7-6 4 0C3 3 2 4 0 4Z" fill="#cfe8ff"/></g></g>`);
    }
    if (kind === 'fusion') { // swirling vortex
      return each([[66, 9, '#a44dff', '70 68', 3.2], [72, 4, '#ff6fd8', '44 69', 2.1], [61, 3, '#6a5cff', '30 98', 1.6]], ([r, w, c, dash, t], i) => `<circle class="vx" cx="50" cy="73" r="${r}" fill="none" stroke="${c}" stroke-width="${w}" stroke-linecap="round" stroke-dasharray="${dash}" style="animation-duration:${t}s;animation-direction:${i === 1 ? 'reverse' : 'normal'}"/>`);
    }
    if (kind === 'synchro') { // rings tuning outwards
      return each([0, 1, 2], (i) => `<rect class="rg" width="100" height="145.76" rx="14" fill="none" stroke="${i === 1 ? '#8dffb0' : '#fff7c2'}" stroke-width="2.4" style="animation-delay:-${i * 0.6}s"/>`);
    }
    if (kind === 'xyz') { // overlay orbs in orbit
      const orbit = 'M-11 73a61 89 0 1 0 122 0a61 89 0 1 0-122 0';
      return `<path d="${orbit}" fill="none" stroke="#ffc933" stroke-width=".8" opacity=".5"/>`
        + each([0, 1, 2, 3], (i) => `<g><circle r="8" fill="#ffc933" opacity=".3"/><circle r="4" fill="#ffd75e"/><circle r="1.6" fill="#fff"/><animateMotion dur="3.6s" begin="-${i * 0.9}s" repeatCount="indefinite" path="${orbit}"/></g>`);
    }
    if (kind === 'link') { // circuit frames and data blocks
      const bits = [[-12, 22], [-13, 58], [-11, 104], [108, 34], [109, 80], [107, 120], [24, -12], [68, -11], [34, 152], [76, 153]];
      return '<rect class="tk" x="-5" y="-5" width="110" height="155.76" fill="none" stroke="#35d6ff" stroke-width="2.2" stroke-dasharray="22 7 5 7"/>'
        + '<rect class="tk rev" x="-10" y="-10" width="120" height="165.76" fill="none" stroke="#1f7dff" stroke-width="1" stroke-dasharray="3 9"/>'
        + each(bits, ([x, y], i) => `<rect class="bk" x="${x}" y="${y}" width="${i % 3 ? 4 : 6}" height="4" fill="#7fe6ff" style="animation-delay:-${(i * 0.37) % 1.2}s"/>`);
    }
    if (this.pendulum) { // two pendulums swinging
      return each([['#2ff0c4', 0], ['#ff5fc0', 1.1]], ([c, d]) => `<g class="pd" style="animation-delay:-${d}s"><path d="M50-6V160" stroke="${c}" stroke-width="1.2" opacity=".8"/><path d="M50 150l9 11-9 13-9-13z" fill="${c}"/></g>`);
    }
    return '';
  }

  // level stars (one per level) aligned right under the title — the classic row
  starRow(level, right = 95.5) {
    const n = Math.max(0, Math.min(13, Number(level) || 0));
    let out = `<g class="cf-stars">`;
    for (let i = 0; i < n; i++) {
      const x = right - i * 5.55;
      if (x < 12) break;
      out += `<text x="${x}" y="21" font-size="6.6" text-anchor="middle" fill="#ffd45e" stroke="#3a2703" stroke-width=".55" paint-order="stroke">★</text>`;
    }
    return out + '</g>';
  }

  // link markers drawn around the art window
  arrowMarkers() {
    const on = this.arrows;
    const pos = [[13, 21.5], [50, 20.4], [87, 21.5], [6, 59], [94, 59], [13, 97.2], [50, 98.4], [87, 97.2]];
    const angle = [225, 270, 315, 180, 0, 135, 90, 45];
    return on.map((a) => {
      const [x, y] = pos[a] || pos[0];
      return `<g transform="translate(${x} ${y}) rotate(${angle[a]})"><path d="M0 -3.2L3.6 3.2H-3.6Z" fill="#ffd45e" stroke="#3a2703" stroke-width=".5"/></g>`;
    }).join('');
  }

  // small corner pieces on the art window, one shape per type
  ornament(kind, b) {
    const d = {
      ritual: `M10 34Q12 27 10 22Q16 26 22 22Q16 28 10 34ZM90 34Q88 27 90 22Q84 26 78 22Q84 28 90 34Z`,
      fusion: `M10 23h14q-10 2-10 8q5-2 4 4q-8-1-8-12zM90 23H76q10 2 10 8q-5-2-4 4q8-1 8-12z`,
      synchro: `M10 23h13l-3 3h-7v6l-3 3zM90 23H77l3 3h7v6l3 3zM10 ${b}v-13l3 3v7h6l3 3zM90 ${b}v-13l-3 3v7h-6l-3 3z`,
      link: `M10 23h16v2.4H12.4v12H10zM90 23H74v2.4h13.6v12H90z`,
    }[kind];
    return d ? `<path d="${d}" fill="#f3d489" stroke="#4a3306" stroke-width=".5" opacity=".9"/>` : '';
  }

  // full = card face with readable text; small = same template, compact art
  svg(full = false) {
    const c = this.card;
    const kind = this.kind;
    const monster = kind !== 'spell' && kind !== 'trap';
    const special = this.special;
    const u = `cf${CardFace.n++}`;
    const id = c.cardId || c.id;
    const name = this.i18n?.cardName?.(c) || c.name || '';
    const type = this.i18n?.typeText?.(c) || c.type || '';
    const race = c.race && c.race !== 'Normal' ? (this.i18n?.raceText?.(c.race) || c.race) : '';
    const [light, dark] = CardFace.FRAMES[kind] || CardFace.FRAMES.effect;
    const num = (v) => (v === undefined || v === null || Number(v) < 0 ? '?' : Number(v));
    const attr = String(c.attribute || '').toUpperCase();
    const scale = c.pendulumScale ?? c.pendulum_scale;

    let out = `<svg class="cf cf-${this.theme}${special ? ' cf-special' : ''}" viewBox="0 0 100 145.76" role="img" aria-label="${CardFace.esc(name)}" font-family="Cinzel,Inter,Vazirmatn,serif" direction="ltr">`
      + `<defs>`
      + `<linearGradient id="${u}" x1="0" y1="0" x2=".35" y2="1"><stop stop-color="${light}"/><stop offset="1" stop-color="${dark}"/></linearGradient>`
      + `<linearGradient id="${u}a" x1="0" y1="0" x2="0" y2="1"><stop stop-color="#fff" stop-opacity=".28"/><stop offset=".35" stop-color="#fff" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity=".22"/></linearGradient>`
      + `<clipPath id="${u}c"><rect x="10" y="24" width="80" height="70" rx="1.6"/></clipPath>`
      + (special ? `<linearGradient id="${u}f" x1="0" y1="0" x2="1" y2=".6"><stop offset=".3" stop-color="#7ff" stop-opacity="0"/><stop offset=".45" stop-color="#9ff" stop-opacity=".3"/><stop offset=".55" stop-color="#f9f" stop-opacity=".26"/><stop offset=".7" stop-color="#f9f" stop-opacity="0"/>${full && !window.DM_LITE ? '<animateTransform attributeName="gradientTransform" type="translate" values="-1.3 0;1.3 0;1.3 0" dur="4.5s" repeatCount="indefinite"/>' : ''}</linearGradient>` : '')
      + `</defs>`
      // aura sits behind the card frame
      + (special ? `<g class="au">${this.aura(kind)}</g>` : '')
      // outer frame
      + `<rect x="0.6" y="0.6" width="98.8" height="144.56" rx="5.5" fill="url(#${u})" stroke="#08080c" stroke-width="1.2"/>`
      + `<rect x="1.6" y="1.6" width="96.8" height="142.56" rx="4.6" fill="none" stroke="#f3d489" stroke-width=".5" opacity=".45"/>`
      // inner bevel light/shadow (classic embossed edge)
      + `<path d="M3.2 140V6.5q0-3.3 3.3-3.3h90" fill="none" stroke="#fff" stroke-width=".9" opacity=".38"/>`
      + `<path d="M96.8 5.8v133.5q0 3.5-3.5 3.5H5.5" fill="none" stroke="#000" stroke-width="1.1" opacity=".35"/>`
      // title bar
      + `<rect x="4.6" y="3.4" width="90.8" height="11.6" rx="2" fill="#14100a" fill-opacity=".86" stroke="#e8c36a" stroke-width=".7"/>`
      + this.line(11.4, 8.6, name, 66, '#f7ead0', { anchor: 'start', x: 7.6, stroke: '#1b1206', strokeWidth: 0.5 })
      // attribute orb
      + (monster && attr ? `<g><circle cx="89.4" cy="9.2" r="4.8" fill="${CardFace.ATTRS[attr] || '#444'}" stroke="#f3d489" stroke-width=".7"/><circle cx="89.4" cy="9.2" r="3.5" fill="none" stroke="#fff" stroke-width=".35" opacity=".5"/><text x="89.4" y="10.7" font-size="3.1" font-weight="800" text-anchor="middle" fill="#fff" font-family="Inter,sans-serif">${CardFace.esc(CardFace.ATTR_SHORT[attr] || attr.slice(0, 4))}</text></g>` : '');

    // level stars / link markers
    if (monster) {
      if (kind === 'link') out += this.arrowMarkers();
      else if (c.level) out += this.starRow(c.level);
    }

    // artwork window
    out += `<rect x="10" y="24" width="80" height="70" rx="1.6" fill="#120e09"/>`;
    if (id) {
      out += `<image href="${CardFace.ART}${encodeURIComponent(id)}.jpg" x="10" y="24" width="80" height="70" preserveAspectRatio="xMidYMid slice" clip-path="url(#${u}c)"/>`;
    }
    out += `<rect x="10" y="24" width="80" height="70" rx="1.6" fill="url(#${u}a)"/>`;
    if (special) out += `<rect x="10" y="24" width="80" height="70" rx="1.6" fill="url(#${u}f)"/>`;
    out += `<rect x="10" y="24" width="80" height="70" rx="1.6" fill="none" stroke="#2a1d0c" stroke-width="1"/>`
      + `<rect x="11" y="25" width="78" height="68" rx="1.2" fill="none" stroke="#f3d489" stroke-width=".4" opacity=".5"/>`
      + this.ornament(kind, 94);

    // type line
    const typeLabel = kind === 'spell' ? (race ? `${race} Spell` : 'Spell Card') : kind === 'trap' ? (race ? `${race} Trap` : 'Trap Card') : `[${race ? `${race} / ` : ''}${type || 'Monster'}]`;
    out += `<rect x="8" y="97.6" width="84" height="7.2" rx="1.4" fill="#120e09" fill-opacity=".88" stroke="#e8c36a" stroke-width=".5"/>`
      + this.line(102.7, 5, typeLabel, 78, '#f3dfb2');

    // parchment text box
    const boxTop = 106;
    const boxH = 24.6;
    out += `<rect x="8" y="${boxTop}" width="84" height="${boxH}" rx="1.4" fill="#f1e6cb" stroke="#8a6628" stroke-width=".7"/>`;

    if (this.pendulum) {
      // pendulum split: effect box (top) + pendulum box (bottom)
      out += `<rect x="8" y="${boxTop}" width="84" height="14.2" rx="1.4" fill="#e9e0c4" stroke="#8a6628" stroke-width=".7"/>`
        + `<rect x="8" y="${boxTop + 14.2}" width="84" height="10.4" rx="1.4" fill="#2f8f7f" stroke="#f3d489" stroke-width=".6"/>`
        + `<rect x="12" y="${boxTop + 15.6}" width="10" height="7.6" rx="3.6" fill="#0b3b33" stroke="#8ffbef" stroke-width=".5"/>`
        + `<text x="17" y="${boxTop + 21.2}" font-size="5" font-weight="800" text-anchor="middle" fill="#a8fff0">${scale !== undefined ? Number(scale) : '?'}</text>`
        + `<rect x="78" y="${boxTop + 15.6}" width="10" height="7.6" rx="3.6" fill="#0b3b33" stroke="#8ffbef" stroke-width=".5"/>`
        + `<text x="83" y="${boxTop + 21.2}" font-size="5" font-weight="800" text-anchor="middle" fill="#a8fff0">${scale !== undefined ? Number(scale) : '?'}</text>`
        + `<path d="M50 ${boxTop + 15.4}l2.2 2-2.2 2-2.2-2z" fill="#a8fff0"/>`
        + `<path d="M50 ${boxTop + 22.6}l2.2-2-2.2-2-2.2 2z" fill="#a8fff0"/>`;
      if (full) {
        out += `<foreignObject x="10" y="${boxTop + 1}" width="80" height="12.6"><div xmlns="http://www.w3.org/1999/xhtml" class="cf-desc cf-desc-pend" dir="auto">${CardFace.esc(this.i18n?.cardDesc?.(c) || c.desc || '')}</div></foreignObject>`;
      }
    } else if (full) {
      const desc = this.i18n?.cardDesc?.(c) || c.desc || (monster ? (race ? `${race} monster.` : 'Monster card.') : '');
      out += `<foreignObject x="10.5" y="${boxTop + 1.3}" width="79" height="${boxH - 2.4}"><div xmlns="http://www.w3.org/1999/xhtml" class="cf-desc" dir="auto">${CardFace.esc(desc)}</div></foreignObject>`;
    } else {
      // compact cards: subtle text lines so the text box reads as a text box
      out += `<g opacity=".45" fill="#9a8760">`
        + `<rect x="12" y="${boxTop + 4}" width="68" height="1.5" rx=".7"/>`
        + `<rect x="12" y="${boxTop + 8.4}" width="76" height="1.5" rx=".7"/>`
        + `<rect x="12" y="${boxTop + 12.8}" width="72" height="1.5" rx=".7"/>`
        + (monster ? `<rect x="12" y="${boxTop + 17.2}" width="48" height="1.5" rx="1"/>` : '')
        + `</g>`;
    }

    // footer: ATK / DEF on the classic bottom line
    if (monster && c.atk !== undefined) {
      const link = kind === 'link';
      const right = link ? (c.linkval ?? c.link_rating ?? c.level ?? 0) : num(c.def);
      const label = `ATK/${num(c.atk)}   ${link ? 'LINK' : 'DEF'}/${right}`;
      out += this.line(138.4, 6, label, 80, '#f7ead0', { anchor: 'end', x: 93.5, stroke: '#1b1206', strokeWidth: 0.5 });
    } else {
      out += this.line(138.2, 5, kind === 'trap' ? 'TRAP CARD' : kind === 'spell' ? 'SPELL CARD' : 'TOKEN', 60, '#f7ead0', { anchor: 'end', x: 93.5, stroke: '#1b1206', strokeWidth: 0.45 });
    }

    return `${out}</svg>`;
  }
}
