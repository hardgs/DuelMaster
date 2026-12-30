// Compare fixed-element behavior: isMobile true vs false, scrolled vs not
import { chromium } from 'playwright';

const BASE = 'http://127.0.0.1:3000';
const browser = await chromium.launch({ args: ['--no-sandbox', '--disable-dev-shm-usage'] });

for (const mob of [true, false]) {
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, isMobile: mob, hasTouch: mob });
  const page = await ctx.newPage();
  await page.request.post(`${BASE}/api/auth/login`, { data: { username: 'dbg1', password: 'Test1234!' } }).catch(() => {});
  await page.goto(`${BASE}/#deck`, { waitUntil: 'domcontentloaded' });
  await page.waitForTimeout(2200);
  await page.evaluate(() => window.scrollTo(0, 999999));
  await page.waitForTimeout(600);
  const m = await page.evaluate(() => {
    const h = document.querySelector('.header').getBoundingClientRect();
    const b = document.querySelector('.bottom-nav').getBoundingClientRect();
    return { scrollY: window.scrollY, headerTop: h.top, bottomNavTop: b.top, winH: window.innerHeight, docH: document.body.scrollHeight };
  });
  console.log(mob ? 'isMobile TRUE ' : 'isMobile FALSE', JSON.stringify(m));
  await page.screenshot({ path: `/home/z/my-project/qa/cmp-${mob ? 'mob' : 'desk'}-scrolled.png` });
  await ctx.close();
}
await browser.close();
