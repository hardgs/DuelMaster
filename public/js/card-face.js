// HTML/CSS card component — one template for every screen (deck, shop, duel, profile, previews).
// Uses the classic Yu-Gi-Oh! layout and 59 / 86 proportions with ordinary local images.
class CardFace {
  static ART = `${globalThis.DM_IMG || '/card-images'}/cards_cropped/`;
  static ARROWS = ['top-left', 'top', 'top-right', 'left', 'right', 'bottom-left', 'bottom', 'bottom-right'];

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

  // level stars (or rank badge for Xyz, rating badge for Link)
  levelHtml(kind, level) {
    if (!level) return '';
    const n = Math.min(13, Math.max(1, Number(level)));
    const icon = kind === 'xyz' ? 'fa-star' : 'fa-star';
    let out = `<span class="cf-level" aria-label="Level ${n}">${`<i class="fa-solid ${icon}" aria-hidden="true"></i>`.repeat(n)}</span>`;
    if (kind === 'xyz') out = `<span class="cf-rank" aria-label="Rank ${n}"><i class="fa-solid fa-star" aria-hidden="true"></i>${n}</span>`;
    if (kind === 'link') out = `<span class="cf-rank cf-rank-link" aria-label="Link ${n}"><i class="fa-solid fa-link" aria-hidden="true"></i>${n}</span>`;
    return out;
  }

  html(full = false) {
    const c = this.card;
    const kind = this.kind;
    const monster = kind !== 'spell' && kind !== 'trap';
    const special = this.special;
    const id = c.cardId || c.id;
    const name = this.i18n?.cardName?.(c) || c.name || '';
    const type = this.i18n?.typeText?.(c) || c.type || '';
    const race = c.race && c.race !== 'Normal' ? c.race : '';
    const rtl = typeof this.i18n?.isRTL === 'function' && this.i18n.isRTL();
    const dir = rtl ? 'rtl' : 'ltr';
    const attr = String(c.attribute || '').toUpperCase();
    const num = (v) => (Number(v) < 0 ? '?' : Number(v) || 0);
    const typeLine = race && type && !String(type).toLowerCase().includes(String(race).toLowerCase())
      ? `${race} · ${type}` : (type || race || (kind === 'spell' ? 'Spell' : kind === 'trap' ? 'Trap' : ''));
    const scale = c.pendulumScale ?? c.pendulum_scale;
    const pend = c.pendulumEffect || c.pendulum_effect || '';
    let desc = this.i18n?.cardDesc?.(c) || c.desc || '';
    if (pend && !desc.includes(pend)) desc = `◆ ${pend} — ${desc}`;
    const size = desc.length > 330 ? ' cf-desc-xs' : desc.length > 190 ? ' cf-desc-sm' : '';
    const level = c.level ?? c.rank ?? c.linkRating ?? c.link_rating;
    const art = id ? `${CardFace.ART}${encodeURIComponent(id)}.jpg` : '/assets/cards/back.png?v=2';
    const link = kind === 'link';
    const right = link ? (Number(c.linkRating ?? c.link_rating ?? c.level) || 0) : num(c.def);
    const arrows = link ? this.arrows : [];
    const arrowCells = link ? [0, 1, 2, 3, -1, 4, 5, 6, 7].map((a) =>
      `<i class="${a >= 0 && arrows.includes(a) ? 'on' : a < 0 ? 'mid' : ''}"></i>`).join('') : '';

    return `<div class="cf cf-${this.theme} cf-kind-${kind}${special ? ' cf-special' : ''}${full ? ' cf-full' : ''}" role="img" aria-label="${CardFace.esc(name)}" data-kind="${kind}" dir="ltr">
      <span class="cf-aura" aria-hidden="true"></span>
      <div class="cf-frame">
        <div class="cf-top">
          <span class="cf-title"><span class="cf-name" dir="${dir}">${CardFace.esc(name)}</span></span>
          ${monster && attr ? `<span class="cf-attr cf-attr-${CardFace.esc(attr)}" title="${CardFace.esc(attr)}">${CardFace.esc(attr)}</span>` : ''}
        </div>
        ${monster ? `<div class="cf-levelrow">${this.levelHtml(kind, level)}${this.pendulum && scale !== undefined ? `<span class="cf-pend">◆${Number(scale)}</span>` : ''}</div>` : ''}
        <div class="cf-artwrap">
          <img class="cf-art" src="${art}" alt="" loading="lazy" decoding="async" draggable="false" onerror="this.onerror=null;this.src='/assets/cards/back.png?v=2'">
          ${link ? `<span class="cf-arrows" aria-hidden="true">${arrowCells}</span>` : ''}
        </div>
        ${full ? `<div class="cf-typerow"><span>${CardFace.esc(typeLine)}</span></div>` : ''}
        ${full ? `<div class="cf-text${size}" dir="auto">${CardFace.esc(desc)}</div>` : ''}
        ${monster
          ? `<div class="cf-stats"><span class="cf-atk">ATK/${num(c.atk)}</span><span class="cf-def">${link ? 'LINK' : 'DEF'}/${right}</span></div>`
          : `<div class="cf-typerow cf-typerow--footer"><span>${CardFace.esc(typeLine || type)}</span></div>`}
      </div>
    </div>`;
  }
}

window.CardFace = CardFace;
