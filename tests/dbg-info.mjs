import { chromium } from 'playwright';
const browser = await chromium.launch({ args: ['--no-sandbox'] });
const ctx = await browser.newContext({ viewport: { width: 820, height: 1180 }, hasTouch: true, isMobile: true });
const page = await ctx.newPage();
await page.goto('http://127.0.0.1:3000/#login');
await page.waitForSelector('#username', { timeout: 15000 });
await page.fill('#username', 'qa_ptab'); await page.fill('#password', 'Test1234!');
await page.click('#auth-form button[type="submit"]');
await page.waitForSelector('#quick-duel-btn, #dl-board', { timeout: 15000 });
if (await page.locator('#dl-board').count()) {
  await page.click('#btn-surrender'); await page.waitForSelector('#confirm-surrender');
  await page.click('#confirm-surrender'); await page.waitForTimeout(800);
  await page.goto('http://127.0.0.1:3000/#lobby'); await page.waitForSelector('#quick-duel-btn');
}
await page.click('#quick-duel-btn'); await page.waitForSelector('#confirm-quick-duel');
await page.click('#confirm-quick-duel'); await page.waitForSelector('#dl-board'); await page.waitForTimeout(1200);
console.log(JSON.stringify(await page.evaluate(() => {
  const b = document.getElementById('btn-info');
  const r = b.getBoundingClientRect();
  const cs = getComputedStyle(b);
  return { rect: { t: r.top, l: r.left, w: r.width, h: r.height }, display: cs.display, vis: cs.visibility, opacity: cs.opacity,
    midActionsW: document.querySelector('.dl-mid-actions')?.offsetWidth, midW: document.querySelector('.dl-mid')?.offsetWidth, midH: document.querySelector('.dl-mid')?.offsetHeight, boardW: document.getElementById('dl-board').clientWidth };
})));
await browser.close();
