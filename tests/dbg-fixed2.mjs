import { chromium } from 'playwright';
const BASE = 'http://127.0.0.1:3000';
const browser = await chromium.launch({ args: ['--no-sandbox', '--disable-dev-shm-usage'] });
const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
const page = await ctx.newPage();
await page.request.post(`${BASE}/api/auth/login`, { data: { username: 'dbg1', password: 'Test1234!' } }).catch(() => {});
await page.goto(`${BASE}/#deck`, { waitUntil: 'domcontentloaded' });
await page.waitForTimeout(2200);
// scroll gradually like a real user
for (let i = 0; i < 12; i++) { await page.mouse.wheel(0, 500); await page.waitForTimeout(120); }
await page.waitForTimeout(1200);
console.log(await page.evaluate(() => ({ scrollY: window.scrollY, headerTop: document.querySelector('.header').getBoundingClientRect().top })));
await page.screenshot({ path: '/home/z/my-project/qa/cmp-settled.png' });
await browser.close();
