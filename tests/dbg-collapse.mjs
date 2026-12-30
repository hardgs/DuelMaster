import { chromium } from 'playwright';
const browser = await chromium.launch({ args: ['--no-sandbox'] });
const ctx = await browser.newContext({ viewport: { width: 1536, height: 960 } });
const page = await ctx.newPage();
page.on('pageerror', (e) => console.log('PAGEERROR:', String(e).slice(0, 200)));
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
await page.click('#confirm-quick-duel'); await page.waitForSelector('#dl-board'); await page.waitForTimeout(1200);
await page.click('#btn-info'); await page.waitForTimeout(600);
console.log(JSON.stringify(await page.evaluate(() => {
  const root = document.getElementById('duel-root');
  const board = document.getElementById('dl-board');
  const br = board.getBoundingClientRect();
  const rr = root.getBoundingClientRect();
  return {
    rootClass: root.className, rootRect: { w: Math.round(rr.width), h: Math.round(rr.height) },
    boardRect: { w: Math.round(br.width), h: Math.round(br.height), t: Math.round(br.top) },
    gridCols: getComputedStyle(root).gridTemplateColumns,
    cw: getComputedStyle(board).getPropertyValue('--cw'),
    boardH: board.clientHeight, boardCH: board.clientWidth,
    bars: !!document.getElementById('bar-me'),
  };
})));
await page.screenshot({ path: '/home/z/my-project/qa2/dbg-collapse.png' });
await browser.close();
