import { chromium } from 'playwright';
const browser = await chromium.launch({ args: ['--no-sandbox'] });
const ctx = await browser.newContext({ viewport: { width: 1536, height: 960 } });
const page = await ctx.newPage();
await page.goto('http://127.0.0.1:3000/#login');
await page.waitForSelector('#username', { timeout: 15000 });
await page.fill('#username', 'qa_ppc'); await page.fill('#password', 'Test1234!');
await page.click('#auth-form button[type="submit"]');
await page.waitForSelector('#quick-duel-btn, #dl-board', { timeout: 15000 });
if (await page.locator('#dl-board').count()) {
  await page.click('#btn-surrender'); await page.waitForSelector('#confirm-surrender');
  await page.click('#confirm-surrender'); await page.waitForTimeout(800);
  await page.goto('http://127.0.0.1:3000/#lobby'); await page.waitForSelector('#quick-duel-btn');
}
await page.click('#quick-duel-btn'); await page.waitForSelector('#confirm-quick-duel');
await page.click('#confirm-quick-duel'); await page.waitForSelector('#dl-board'); await page.waitForTimeout(1500);
console.log(JSON.stringify(await page.evaluate(() => {
  const mid = document.querySelector('.dl-mid');
  const kids = [...mid.children].map((c) => ({ cls: c.className, w: Math.round(c.offsetWidth), h: Math.round(c.offsetHeight) }));
  return { midW: Math.round(mid.offsetWidth), midH: Math.round(mid.offsetHeight), cw: getComputedStyle(document.getElementById('dl-board')).getPropertyValue('--cw'), kids };
}), null, 1));
await browser.close();
