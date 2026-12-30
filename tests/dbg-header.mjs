// Focused debug: mobile deck page header position
import { chromium } from 'playwright';

const BASE = 'http://127.0.0.1:3000';
const browser = await chromium.launch({ args: ['--no-sandbox', '--disable-dev-shm-usage'] });
const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
const page = await ctx.newPage();

// login via API to skip UI
const reg = await page.request.post(`${BASE}/api/auth/register`, { data: { username: 'dbg1', password: 'Test1234!', email: 'd@t.com' } });
const login = await page.request.post(`${BASE}/api/auth/login`, { data: { username: 'dbg1', password: 'Test1234!' } });

await page.goto(`${BASE}/#deck`, { waitUntil: 'domcontentloaded' });
await page.waitForTimeout(1000);
// session cookie from API responses is stored in context; reload to apply
await page.goto(`${BASE}/#deck`, { waitUntil: 'domcontentloaded' });
await page.waitForTimeout(2500);

const info = await page.evaluate(() => {
  const h = document.querySelector('.header');
  const r = h.getBoundingClientRect();
  const cs = getComputedStyle(h);
  // find ancestor with transform/filter
  let anc = h.parentElement, ancs = [];
  while (anc && anc !== document.documentElement) {
    const s = getComputedStyle(anc);
    if (s.transform !== 'none' || s.filter !== 'none' || s.willChange.includes('transform') || s.backdropFilter !== 'none' || s.contain) {
      ancs.push(`${anc.tagName}.${anc.className && String(anc.className).slice(0,40)} tf=${s.transform} filter=${s.filter} will=${s.willChange} contain=${s.contain}`);
    }
    anc = anc.parentElement;
  }
  return {
    rect: { t: r.top, l: r.left, w: r.width, h: r.height },
    position: cs.position, top: cs.top, zIndex: cs.zIndex,
    scrollY: window.scrollY,
    mainScrollTop: document.querySelector('.main-content')?.scrollTop,
    bodyH: document.body.scrollHeight, winH: window.innerHeight,
    ancestors: ancs,
    appDisplay: getComputedStyle(document.getElementById('app')).display,
    appTransform: getComputedStyle(document.getElementById('app')).transform,
  };
});
console.log(JSON.stringify(info, null, 2));
await page.screenshot({ path: '/home/z/my-project/qa/dbg-mob-deck-top.png' });
// scroll the main content to bottom then screenshot
await page.evaluate(() => { const m = document.querySelector('.main-content'); if (m) m.scrollTop = m.scrollHeight; window.scrollTo(0, 999999); });
await page.waitForTimeout(800);
await page.screenshot({ path: '/home/z/my-project/qa/dbg-mob-deck-scrolled.png' });
console.log('after scroll:', await page.evaluate(() => ({ scrollY: window.scrollY, mainST: document.querySelector('.main-content')?.scrollTop })));
await browser.close();
