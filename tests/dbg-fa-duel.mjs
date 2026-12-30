import { chromium } from 'playwright';
const browser = await chromium.launch({ args: ['--no-sandbox'] });
const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true });
const page = await ctx.newPage();
page.on('pageerror', (e) => console.log('PAGEERROR:', String(e).slice(0, 200)));
await page.goto('http://127.0.0.1:3000/#login');
await page.waitForSelector('#username', { timeout: 15000 });
// set language to fa BEFORE login (localStorage)
await page.evaluate(() => localStorage.setItem('dm_lang','fa'));
await page.reload(); await page.waitForTimeout(1200);
await page.fill('#username', 'qa_pmob'); await page.fill('#password', 'Test1234!');
await page.click('#auth-form button[type="submit"]');
await page.waitForSelector('#quick-duel-btn, #dl-board', { timeout: 15000 });
if (await page.locator('#dl-board').count()) {
  await page.click('#btn-surrender'); await page.waitForSelector('#confirm-surrender');
  await page.click('#confirm-surrender'); await page.waitForTimeout(800);
  await page.goto('http://127.0.0.1:3000/#lobby'); await page.waitForSelector('#quick-duel-btn');
}
await page.waitForTimeout(600);
await page.screenshot({ path: '/home/z/my-project/qa2/fa-lobby.png' });
await page.click('#quick-duel-btn'); await page.waitForSelector('#confirm-quick-duel');
await page.screenshot({ path: '/home/z/my-project/qa2/fa-quickduel.png' });
await page.click('#confirm-quick-duel'); await page.waitForSelector('#dl-board'); await page.waitForTimeout(1500);
await page.screenshot({ path: '/home/z/my-project/qa2/fa-duel.png' });
// tap a hand card to see localized name in the menu + panel
const card = page.locator('#my-hand .dc').first();
if (await card.count()) { await card.click(); await page.waitForTimeout(800); await page.screenshot({ path: '/home/z/my-project/qa2/fa-duel-card.png' }); }
await page.click('#btn-info'); await page.waitForTimeout(700);
await page.screenshot({ path: '/home/z/my-project/qa2/fa-duel-info.png' });
await browser.close();
console.log('done');
