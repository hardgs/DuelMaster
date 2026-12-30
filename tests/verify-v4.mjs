// Visual verification: login field, duel translations, focus mode, resume pill, mobile layout.
import { chromium } from 'playwright';

const BASE = 'http://localhost:3007';
const OUT = '/tmp/shots';
import { mkdirSync } from 'fs';
mkdirSync(OUT, { recursive: true });

const browser = await chromium.launch();
const errors = [];

async function shot(page, name) {
  await page.screenshot({ path: `${OUT}/${name}.png` });
  console.log('shot:', name);
}

function track(page, label) {
  page.on('pageerror', (e) => errors.push(`[${label}] pageerror: ${e.message}`));
  page.on('console', (m) => { if (m.type() === 'error') errors.push(`[${label}] console: ${m.text().slice(0, 160)}`); });
}

// ---------- DESKTOP ----------
const ctxD = await browser.newContext({ viewport: { width: 1440, height: 900 } });
const d = await ctxD.newPage();
track(d, 'desktop');

await d.goto(BASE + '/#login', { waitUntil: 'networkidle' });
await d.waitForTimeout(800);
const loginLabel = await d.locator('label[for="username"]').textContent();
console.log('login field label:', JSON.stringify(loginLabel));
await shot(d, '01-desktop-login');

// guest login
await d.click('#guest-btn');
await d.waitForTimeout(1500);
await shot(d, '02-desktop-lobby');

// go to deck page to check card sizes
await d.click('button[data-route="deck"]');
await d.waitForTimeout(1800);
await shot(d, '03-desktop-deck');

// start AI duel: lobby → quick duel modal → confirm
await d.goto(BASE + '/#lobby', { waitUntil: 'networkidle' });
await d.waitForTimeout(1200);
await d.click('#quick-duel-btn');
await d.waitForTimeout(500);
await d.click('#confirm-quick-duel');
await d.waitForTimeout(2500);
const inDuel = await d.evaluate(() => document.body.classList.contains('in-duel'));
console.log('in-duel:', inDuel);
const headerVisible = await d.evaluate(() => {
  const h = document.querySelector('.header');
  return h ? getComputedStyle(h).display !== 'none' : false;
});
console.log('header visible in duel (should be false):', headerVisible);
const fabVisible = await d.evaluate(() => !document.getElementById('duel-fab')?.hidden);
console.log('duel FAB visible (should be true):', fabVisible);
await shot(d, '04-desktop-duel-en');

// switch language to Persian via FAB sheet
await d.click('#duel-fab');
await d.waitForTimeout(400);
await shot(d, '05-desktop-fab-sheet-en');
await d.click('#dm-sheet-lang');
await d.waitForTimeout(1500);
const langNow = await d.evaluate(() => document.documentElement.lang);
console.log('lang after cycle (should be fa):', langNow);
await d.waitForTimeout(800);
await shot(d, '06-desktop-duel-fa');
// check a card name is persian: hover/inspect first field card text
const cardNames = await d.evaluate(() => {
  const names = [...document.querySelectorAll('.dc-name')].map(n => n.textContent.trim()).filter(Boolean);
  return names.slice(0, 8);
});
console.log('duel card names (fa):', JSON.stringify(cardNames));
// inspect panel: click a hand card
const handCard = d.locator('#my-hand .dc').first();
if (await handCard.count()) {
  await handCard.click();
  await d.waitForTimeout(500);
  const previewTitle = await d.evaluate(() => document.querySelector('#dl-preview h3')?.textContent?.trim());
  const previewDesc = await d.evaluate(() => document.querySelector('#dl-preview .dl-preview-desc')?.textContent?.trim()?.slice(0, 60));
  console.log('preview name:', previewTitle, '| desc:', previewDesc);
}
// open FAB → shop (resume feature)
await d.click('#duel-fab');
await d.waitForTimeout(300);
await d.click('[data-dm-route="#shop"]');
await d.waitForTimeout(1500);
const backVisible = await d.evaluate(() => !document.getElementById('return-duel-fab')?.hidden);
console.log('return-duel pill visible on shop (should be true):', backVisible);
await shot(d, '07-desktop-shop-return-pill');
await d.click('#return-duel-fab');
await d.waitForTimeout(1200);
const backInDuel = await d.evaluate(() => document.body.classList.contains('in-duel'));
console.log('back in duel (should be true):', backInDuel);
await ctxD.close();

// ---------- MOBILE ----------
const ctxM = await browser.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
const m = await ctxM.newPage();
track(m, 'mobile');
await m.goto(BASE + '/#login', { waitUntil: 'networkidle' });
await m.waitForTimeout(800);
await shot(m, '10-mobile-login');
await m.click('#guest-btn');
await m.waitForTimeout(1500);
await shot(m, '11-mobile-lobby');
const bottomNavVisible = await m.evaluate(() => getComputedStyle(document.querySelector('.bottom-nav')).display);
console.log('mobile bottom-nav display:', bottomNavVisible);
// toast z-index vs modal: open deck → open a card modal, check bottom nav is under overlay
await m.click('.bottom-nav button[data-route="deck"]');
await m.waitForTimeout(1800);
await shot(m, '12-mobile-deck');
const cardCount = await m.locator('.card-item').count();
console.log('deck search cards rendered:', cardCount);
if (cardCount) {
  await m.locator('.card-item').first().click();
  await m.waitForTimeout(600);
  const modalZ = await m.evaluate(() => {
    const ov = document.getElementById('modal-overlay');
    return ov && ov.style.display !== 'none' ? getComputedStyle(ov).zIndex : null;
  });
  const navZ = await m.evaluate(() => getComputedStyle(document.querySelector('.bottom-nav')).zIndex);
  console.log('modal overlay z:', modalZ, '> bottom-nav z:', navZ, '=>', Number(modalZ) > Number(navZ));
  await shot(m, '13-mobile-card-details');
  await m.click('#modal-close');
}
// mobile duel in arabic
await m.goto(BASE + '/#lobby', { waitUntil: 'networkidle' });
await m.evaluate(() => window.app.i18n.setLang('ar'));
await m.waitForTimeout(1200);
await shot(m, '14-mobile-lobby-ar');
await m.click('#quick-duel-btn');
await m.waitForTimeout(500);
await m.click('#confirm-quick-duel');
await m.waitForTimeout(2500);
const inDuelM = await m.evaluate(() => document.body.classList.contains('in-duel'));
const navHiddenM = await m.evaluate(() => {
  const bn = document.querySelector('.bottom-nav');
  return !bn || getComputedStyle(bn).display === 'none';
});
console.log('mobile in-duel:', inDuelM, '| bottom nav hidden (should be true):', navHiddenM);
const cw = await m.evaluate(() => getComputedStyle(document.getElementById('dl-board')).getPropertyValue('--cw'));
console.log('mobile duel card width (--cw):', cw.trim());
await shot(m, '15-mobile-duel-ar');
const namesAr = await m.evaluate(() => [...document.querySelectorAll('.dc-name')].map(n => n.textContent.trim()).filter(Boolean).slice(0, 6));
console.log('mobile duel card names (ar):', JSON.stringify(namesAr));
await ctxM.close();

await browser.close();
console.log('\n=== JS ERRORS ===');
console.log(errors.length ? errors.slice(0, 12).join('\n') : 'none');
