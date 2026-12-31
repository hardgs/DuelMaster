// Draws a card: our own SVG design + the cropped artwork + text in the player's language.
class CardFace {
  // Point this at your own folder once you have downloaded the art (YGOPRODeck can block constant hotlinking).
  static ART = `${globalThis.DM_IMG || '/card-images'}/cards_cropped/`;
  static FRAMES = { normal: ['#e3c47c', '#8a6628'], effect: ['#e58f52', '#77340f'], ritual: ['#74a0e8', '#1b3470'], fusion: ['#b57fdc', '#451f62'], synchro: ['#fbf9f0', '#97927f'], xyz: ['#50505e', '#08080c'], link: ['#3f93e6', '#082450'], spell: ['#41b79d', '#0d463c'], trap: ['#c65f9f', '#4f183c'], token: ['#b0ada2', '#4f4c44'] };
  static ATTRS = { DARK: '#5b3a78', LIGHT: '#a87f14', FIRE: '#a83a27', WATER: '#23609c', EARTH: '#70512f', WIND: '#347038', DIVINE: '#96691f' };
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

  // centred line; long text is squeezed to fit instead of spilling out
  line(y, size, value, max, fill) {
    const s = String(value ?? '');
    const fit = s.length * size * 0.55 > max ? ` textLength="${max}" lengthAdjust="spacingAndGlyphs"` : '';
    const dir = typeof this.i18n?.isRTL === 'function' && this.i18n.isRTL() ? 'rtl' : 'ltr';
    return `<text x="50" y="${y}" font-size="${size}" font-weight="700" text-anchor="middle" direction="${dir}" fill="${fill}"${fit}>${CardFace.esc(s)}</text>`;
  }

  // moving effect behind the card, a different one for every extra or special type
  aura(kind) {
    const each = (list, f) => list.map(f).join('');
    if (kind === 'ritual') { // fire
      const spots = [[12, 8, -20], [31, 6, -6], [50, 5, 0], [69, 6, 7], [88, 8, 20], [4, 44, -48], [3, 84, -42], [5, 124, -36], [96, 44, 48], [97, 84, 42], [95, 124, 36]];
      return each(spots, ([x, y, r], i) => `<g transform="translate(${x} ${y}) rotate(${r})"><g class="fl" style="animation-delay:-${(i * 0.23) % 0.7}s"><path d="M0 6C-13 2-8-12 0-27C1-14 13-12 9-1C7 4 4 6 0 6Z" fill="#2f6bff" opacity=".85"/><path d="M0 4C-6 1-3-7 0-16C1-8 7-6 4 0C3 3 2 4 0 4Z" fill="#cfe8ff"/></g></g>`);
    }
    if (kind === 'fusion') { // swirling vortex
      return each([[66, 9, '#a44dff', '70 68', 3.2], [72, 4, '#ff6fd8', '44 69', 2.1], [61, 3, '#6a5cff', '30 98', 1.6]], ([r, w, c, dash, t], i) => `<circle class="vx" cx="50" cy="73" r="${r}" fill="none" stroke="${c}" stroke-width="${w}" stroke-linecap="round" stroke-dasharray="${dash}" style="animation-duration:${t}s;animation-direction:${i === 1 ? 'reverse' : 'normal'}"/>`);
    }
    if (kind === 'synchro') { // rings tuning outwards
      return each([0, 1, 2], (i) => `<rect class="rg" width="100" height="145.76" rx="14" fill="none" stroke="${i === 1 ? '#8dffb0' : '#fff7c2'}" stroke-width="2.6" style="animation-delay:-${i * 0.6}s"/>`);
    }
    if (kind === 'xyz') { // overlay orbs in orbit
      const orbit = 'M-11 73a61 89 0 1 0 122 0a61 89 0 1 0-122 0';
      return `<path d="${orbit}" fill="none" stroke="#ffc933" stroke-width=".8" opacity=".55"/>`
        + each([0, 1, 2, 3], (i) => `<g><circle r="8" fill="#ffc933" opacity=".3"/><circle r="4" fill="#ffd75e"/><circle r="1.6" fill="#fff"/><animateMotion dur="3.6s" begin="-${i * 0.9}s" repeatCount="indefinite" path="${orbit}"/></g>`);
    }
    if (kind === 'link') { // circuit frames and data blocks
      const bits = [[-12, 22], [-13, 58], [-11, 104], [108, 34], [109, 80], [107, 120], [24, -12], [68, -11], [34, 152], [76, 153]];
      return '<rect class="tk" x="-5" y="-5" width="110" height="155.76" fill="none" stroke="#35d6ff" stroke-width="2.4" stroke-dasharray="22 7 5 7"/>'
        + '<rect class="tk rev" x="-10" y="-10" width="120" height="165.76" fill="none" stroke="#1f7dff" stroke-width="1" stroke-dasharray="3 9"/>'
        + '<path d="M-10 10v-20h20M90-10h20v20M110 136v20H90M10 156h-20v-20" fill="none" stroke="#bdf2ff" stroke-width="2.6"/>'
        + each(bits, ([x, y], i) => `<rect class="bk" x="${x}" y="${y}" width="${i % 3 ? 4 : 6}" height="4" fill="#7fe6ff" style="animation-delay:-${(i * 0.37) % 1.2}s"/>`);
    }
    if (this.pendulum) { // two pendulums swinging
      return each([['#2ff0c4', 0], ['#ff5fc0', 1.1]], ([c, d]) => `<g class="pd" style="animation-delay:-${d}s"><path d="M50-6V160" stroke="${c}" stroke-width="1.4"/><path d="M50 150l9 11-9 13-9-13z" fill="${c}"/><circle cx="50" cy="161" r="17" fill="${c}" opacity=".22"/></g>`);
    }
    return '';
  }

  // small corner pieces on the art window, one shape per type
  ornament(kind, b) {
    const d = {
      ritual: `M7 36Q9 28 7 23Q14 27 22 23Q14 30 7 36ZM93 36Q91 28 93 23Q86 27 78 23Q86 30 93 36Z`,
      fusion: `M7 23h16q-12 2-12 9q6-3 5 4q-9-1-9-13zM93 23H77q12 2 12 9q-6-3-5 4q9-1 9-13z`,
      synchro: `M7 23h15l-4 4h-7v7l-4 4zM93 23H78l4 4h7v7l4 4zM7 ${b}v-15l4 4v7h7l4 4zM93 ${b}v-15l-4 4v7h-7l-4 4z`,
      xyz: `M7 23h17L7 40zM93 23H76l17 17zM7 ${b}v-17l17 17zM93 ${b}v-17L76 ${b}z`,
      link: `M7 23h18v3H10v15H7zM93 23H75v3h15v15h3zM7 ${b}h18v-3H10v-15H7zM93 ${b}H75v-3h15v-15h3z`,
    }[kind];
    return d ? `<path d="${d}" fill="#f3d489" stroke="#4a3306" stroke-width=".6"/>` : '';
  }

  badge(kind) {
    const c = this.card;
    if (kind === 'link') {
      const on = this.arrows;
      const cells = [0, 1, 2, 3, -1, 4, 5, 6, 7].map((a, i) => `<rect x="${71 + (i % 3) * 7}" y="${27 + Math.floor(i / 3) * 7}" width="6" height="6" rx="1" fill="${on.includes(a) ? '#ffd45e' : a < 0 ? '#0000' : '#ffffff3d'}"/>`).join('');
      return `<rect x="69" y="25" width="24" height="24" rx="3" fill="#06101fe6" stroke="#35d6ff" stroke-width=".8"/>${cells}`;
    }
    if (!c.level) return '';
    const shape = kind === 'xyz' ? '<path d="M82 23l12 12-12 12-12-12z" fill="#0a0a0f" stroke="#ffd45e" stroke-width="1.4"/>' : '<circle cx="82" cy="35" r="10.5" fill="#140f08" stroke="#e8c36a" stroke-width="1.6"/>';
    return `${shape}<text x="82" y="39.6" font-size="13" font-weight="800" text-anchor="middle" fill="#ffd45e">${Number(c.level)}</text>`;
  }

  // full = bigger preview with the card text; small = large art for the field and hand
  svg(full = false) {
    const c = this.card;
    const kind = this.kind;
    const monster = kind !== 'spell' && kind !== 'trap';
    const special = this.special;
    const u = `cf${CardFace.n++}`;
    const id = c.cardId || c.id;
    const name = this.i18n?.cardName?.(c) || c.name || '';
    const type = this.i18n?.typeText?.(c) || c.type || '';
    const race = c.race && c.race !== 'Normal' ? c.race : '';
    const h = full ? 58 : 97;
    const [light, dark] = CardFace.FRAMES[kind];
    const num = (v) => (Number(v) < 0 ? '?' : Number(v) || 0);
    let out = `<svg class="cf cf-${this.theme}${special ? ' cf-special' : ''}" viewBox="0 0 100 145.76" overflow="visible" role="img" aria-label="${CardFace.esc(name)}" font-family="Inter,Vazirmatn,sans-serif" direction="ltr">`
      + `<defs><linearGradient id="${u}" x1="0" y1="0" x2=".35" y2="1"><stop stop-color="${light}"/><stop offset="1" stop-color="${dark}"/></linearGradient>`
      + (special ? `<linearGradient id="${u}f" x1="0" y1="0" x2="1" y2=".6"><stop offset=".3" stop-color="#7ff" stop-opacity="0"/><stop offset=".45" stop-color="#9ff" stop-opacity=".34"/><stop offset=".55" stop-color="#f9f" stop-opacity=".3"/><stop offset=".7" stop-color="#f9f" stop-opacity="0"/>${full && !window.DM_LITE ? '<animateTransform attributeName="gradientTransform" type="translate" values="-1.3 0;1.3 0;1.3 0" dur="4.5s" repeatCount="indefinite"/>' : ''}</linearGradient>` : '')
      + `</defs>`
      + (special ? `<g class="au">${this.aura(kind)}</g>` : '')
      + `<rect width="100" height="145.76" rx="6" fill="url(#${u})"/>`
      + (this.pendulum ? '<path d="M0 92L100 66v73.8a6 6 0 0 1-6 6H6a6 6 0 0 1-6-6z" fill="#14806c"/>' : '')
      + '<path d="M2 139V8q0-6 6-6h86" fill="none" stroke="#fff" stroke-width="1.2" opacity=".55"/><path d="M98 7v131q0 6-6 6H6" fill="none" stroke="#000" stroke-width="1.6" opacity=".45"/>'
      + '<rect x="5" y="5" width="90" height="15" rx="3" fill="#120e09e0" stroke="#e8c36a" stroke-width=".8"/>'
      + this.line(16.4, 11.5, name, 84, '#f9efd4')
      + `<rect x="5.5" y="21.5" width="89" height="${h + 3}" rx="2" fill="#17120d" stroke="#e8c36a" stroke-width="1.4"/>`
      + (id ? `<image href="${CardFace.ART}${encodeURIComponent(id)}.jpg" x="7" y="23" width="86" height="${h}" preserveAspectRatio="xMidYMid slice"/>` : '')
      + (special ? `<rect x="7" y="23" width="86" height="${h}" fill="url(#${u}f)"/>` : '')
      + this.ornament(kind, 23 + h);
    if (monster) out += this.badge(kind);
    const scale = c.pendulumScale ?? c.pendulum_scale;
    if (this.pendulum && scale !== undefined) out += `<rect x="9" y="26" width="24" height="14" rx="7" fill="#06302ae8" stroke="#2ff0c4" stroke-width=".8"/><text x="21" y="36" font-size="9" font-weight="800" text-anchor="middle" fill="#8ffbef">◆${Number(scale)}</text>`;
    const attr = String(c.attribute || '').toUpperCase();
    if (monster && attr) out += `<rect x="9" y="${h + 6}" width="34" height="12" rx="6" fill="${CardFace.ATTRS[attr] || '#444'}" stroke="#f3d489" stroke-width=".8"/><text x="26" y="${h + 14.8}" font-size="7.6" font-weight="800" text-anchor="middle" fill="#fff">${CardFace.esc(attr)}</text>`;
    out += '<rect x="5" y="123.5" width="90" height="18" rx="3" fill="#120e09ea" stroke="#e8c36a" stroke-width=".8"/>';
    if (monster && c.atk !== undefined) {
      const link = kind === 'link';
      const right = link ? Number(c.linkRating ?? c.link_rating ?? c.level) || 0 : num(c.def);
      out += `<path d="M50 127v11" stroke="#e8c36a" opacity=".6"/><g font-size="${full ? 8.2 : 13.5}" font-weight="800" text-anchor="middle">`
        + `<text x="27" y="${full ? 135.6 : 137.4}" fill="#ffd77a">${full ? 'ATK ' : ''}${num(c.atk)}</text>`
        + `<text x="73" y="${full ? 135.6 : 137.4}" fill="#a9d6ff">${link ? (full ? 'LINK ' : 'L ') : full ? 'DEF ' : ''}${right}</text></g>`;
    } else out += this.line(136.8, 11, race ? `${race} · ${kind === 'spell' ? 'Spell' : 'Trap'}` : type, 82, '#f9efd4');
    if (full) {
      const pend = c.pendulumEffect || c.pendulum_effect || '';
      let desc = this.i18n?.cardDesc?.(c) || c.desc || '';
      if (pend && !desc.includes(pend)) desc = `◆ ${pend} — ${desc}`;
      // do not repeat the race when the type text already contains it (e.g. "Continuous Spell")
      const typeLine = race && type && !String(type).toLowerCase().includes(String(race).toLowerCase())
        ? `${race} · ${type}` : (type || race || '');
      const size = desc.length > 330 ? ' cf-desc-xs' : desc.length > 200 ? ' cf-desc-sm' : '';
      out += '<rect x="5" y="74" width="90" height="47.2" rx="2" fill="#f4ebd6" stroke="#8a6628" stroke-width=".6"/>'
        + this.line(80.2, 5.6, typeLine, 86, '#5b3d12')
        + `<foreignObject x="7" y="82.8" width="86" height="37.2"><div xmlns="http://www.w3.org/1999/xhtml" class="cf-desc${size}" dir="auto">${CardFace.esc(desc)}</div></foreignObject>`;
    }
    return `${out}</svg>`;
  }
}

CardFace.prototype.html = CardFace.prototype.svg;
window.CardFace = CardFace;
