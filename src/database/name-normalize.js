// Folds the spelling variants of Persian and Arabic so that a typed query matches the stored translated names
// (Arabic yeh / alef maksura vs. Persian yeh, alef variants, Arabic kaf vs. Persian keheh, taa marbuta vs. hah,
// zero-width non-joiner vs. space, diacritics). Used for the card search over translated names (fa / ar).
// The browser has the same function (public/js/i18n.js -> I18n.normalizeName) for the "owned cards" search.
export function normalizeName(s) {
  return String(s ?? '')
    .replace(/[\u064b-\u065f\u0670\u0640]/g, '') // diacritics and tatweel
    .replace(/[\u064a\u0649]/g, '\u06cc') // ي ى -> ی
    .replace(/[\u0622\u0623\u0625]/g, '\u0627') // آ أ إ -> ا
    .replace(/\u0643/g, '\u06a9') // ك -> ک
    .replace(/\u0629/g, '\u0647') // ة -> ه
    .replace(/[\u200c\u200e\u200f]/g, ' ') // ZWNJ / LRM / RLM -> space
    .toLowerCase()
    .replace(/\s+/g, ' ')
    .trim();
}
