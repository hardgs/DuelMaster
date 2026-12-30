// ============================================
// I18n — Internationalization engine
// Languages: English (en), Persian (fa), Arabic (ar)
// RTL is applied automatically for fa/ar.
// Load order: i18n.js -> lang-fa.js -> lang-ar.js -> everything else.
// ============================================

console.log('i18n.js module executing...');

window.I18N_DICTS = { en: {}, fa: {}, ar: {} };

// Localized special-card text: { <lang>: { <cardId>: { name, desc } } }
// lang-fa.js / lang-ar.js fill their slices; en falls back to card data.
window.CARDS_I18N = { fa: {}, ar: {} };

class I18n {
  /** Folds Persian/Arabic spelling variants (ی/ي, ا/أ, ک/ك, ZWNJ, ...) so typed queries match translated names. Same as src/database/name-normalize.js. */
  static normalizeName(s) {
    return String(s ?? '')
      .replace(/[\u064b-\u065f\u0670\u0640]/g, '')
      .replace(/[\u064a\u0649]/g, '\u06cc')
      .replace(/[\u0622\u0623\u0625]/g, '\u0627')
      .replace(/\u0643/g, '\u06a9')
      .replace(/\u0629/g, '\u0647')
      .replace(/[\u200c\u200e\u200f]/g, ' ')
      .toLowerCase()
      .replace(/\s+/g, ' ')
      .trim();
  }

  constructor(app) {
    this.app = app;
    this.lang = 'en';
    this.listeners = new Set();
    this.SUPPORTED = ['en', 'fa', 'ar'];
    this.RTL_LANGS = new Set(['fa', 'ar']);
    this.LANG_META = {
      en: { label: 'English', flag: '🇬🇧', dir: 'ltr' },
      fa: { label: 'فارسی', flag: '🇮🇷', dir: 'rtl' },
      ar: { label: 'العربية', flag: '🇸🇦', dir: 'rtl' },
    };
  }

  init() {
    let saved = null;
    try { saved = localStorage.getItem('dm_lang'); } catch (e) { /* ignore */ }
    // Auto-detect on first visit: browser language, else English
    if (saved && this.SUPPORTED.includes(saved)) {
      this.lang = saved;
    } else {
      const nav = (navigator.language || 'en').slice(0, 2).toLowerCase();
      this.lang = this.SUPPORTED.includes(nav) ? nav : 'en';
    }
    this.applyDocument();
    // The card translations (14,000+ cards per language) are loaded on demand, one language at a time
    if (this.lang !== 'en') this.loadCardLang().then(() => this.rerenderIfReady());
  }

  /** Loads /js/cards-i18n-<lang>.js for the active language (English needs no file: the database text is English). */
  loadCardLang() {
    const lang = this.lang;
    if (lang === 'en' || this._cardLangLoaded === lang) return Promise.resolve(true);
    this._cardLangLoading ||= {};
    if (!this._cardLangLoading[lang]) {
      this._cardLangLoading[lang] = new Promise((resolve) => {
        const s = document.createElement('script');
        s.src = `/js/cards-i18n-${lang}.js?v=35`;
        s.async = true;
        s.onload = () => { this._cardLangLoaded = lang; resolve(true); };
        s.onerror = () => { console.warn('card translations for', lang, 'could not be loaded'); resolve(false); };
        document.head.appendChild(s);
      });
    }
    return this._cardLangLoading[lang];
  }

  rerenderIfReady() {
    // a page was already drawn with English card names: draw it again with the translations
    if (this.app?.router?.currentRoute) this.app.router.navigate(window.location.hash || '#lobby');
  }

  async setLang(lang) {
    if (!this.SUPPORTED.includes(lang) || lang === this.lang) return;
    this.lang = lang;
    try { localStorage.setItem('dm_lang', lang); } catch (e) { /* ignore */ }
    this.applyDocument();
    await this.loadCardLang();
    // Re-render the current page in the new language
    const hash = window.location.hash || '#lobby';
    if (this.app?.router) this.app.router.navigate(hash, { force: true });
    for (const fn of this.listeners) { try { fn(lang); } catch (e) { /* ignore */ } }
  }

  onChange(fn) { this.listeners.add(fn); }

  isRTL() { return this.RTL_LANGS.has(this.lang); }

  dir() { return this.isRTL() ? 'rtl' : 'ltr'; }

  applyDocument() {
    document.documentElement.lang = this.lang;
    document.documentElement.dir = this.dir();
    document.body.classList.toggle('lang-rtl', this.isRTL());
    document.body.classList.toggle('lang-ltr', !this.isRTL());
    // Persian & Arabic get a native font stack
    document.body.classList.toggle('lang-fa', this.lang === 'fa');
    document.body.classList.toggle('lang-ar', this.lang === 'ar');
  }

  /** Translate a key. Supports {name} interpolation. Falls back to English, then the key itself. */
  t(key, params = null) {
    let str = I18N_DICTS[this.lang]?.[key] ?? I18N_DICTS.en[key] ?? key;
    if (params) {
      for (const [k, v] of Object.entries(params)) str = str.replaceAll(`{${k}}`, String(v));
    }
    return str;
  }

  /** Current language meta for the switcher UI */
  meta(lang = this.lang) { return this.LANG_META[lang]; }

  // ---- Card text localization -------------------------------------------

  /** Localized card name — special (scripted) cards carry translations. */
  cardName(card) {
    if (!card) return '';
    const id = card.id || card.cardId;
    const loc = id && CARDS_I18N[this.lang]?.[id];
    if (loc?.name) return loc.name;
    return card.name || '';
  }

  /** Localized card description / effect text. */
  cardDesc(card) {
    if (!card) return '';
    const id = card.id || card.cardId;
    const loc = id && CARDS_I18N[this.lang]?.[id];
    if (loc?.desc) return loc.desc;
    return card.desc || '';
  }

  /** Localized human type ("XYZ Monster" ...) */
  typeText(card) {
    if (!card) return '';
    const t = card.human_readable_type || card.humanReadableCardType || card.type || '';
    return I18N_DICTS.en[`type.${t}`] ? this.t(`type.${t}`) : t;
  }

  /** Localized race / monster species ("Warrior", "Dragon" ...) */
  raceText(race) {
    if (!race) return '';
    return I18N_DICTS.en[`race.${race}`] ? this.t(`race.${race}`) : race;
  }

  /** Localized monster attribute ("DARK" ...) */
  attributeText(attr) {
    if (!attr) return '';
    return I18N_DICTS.en[`attr.${attr}`] ? this.t(`attr.${attr}`) : attr;
  }

  /** Localized rarity name */
  rarityText(rarity) {
    const map = { 1: 'rarity.common', 2: 'rarity.rare', 3: 'rarity.super', 4: 'rarity.ultra', 5: 'rarity.secret' };
    return map[rarity] ? this.t(map[rarity]) : '';
  }

  /** Walk a rendered DOM subtree and swap in translations for [data-i18n] nodes. */
  applyDOM(root = document) {
    root.querySelectorAll('[data-i18n]').forEach((el) => {
      const key = el.dataset.i18n;
      const txt = this.t(key);
      if (el.hasAttribute('data-i18n-attr')) {
        el.setAttribute(el.getAttribute('data-i18n-attr'), txt);
      } else {
        el.textContent = txt;
      }
    });
    root.querySelectorAll('[data-i18n-ph]').forEach((el) => {
      el.placeholder = this.t(el.dataset.i18nPh);
    });
  }
}

window.I18n = I18n;
window.t = (key, params) => window.app?.i18n?.t(key, params) ?? (I18N_DICTS.en[key] ?? key);
