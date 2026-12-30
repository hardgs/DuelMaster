// Verify duel-ground fixes on PC / tablet / mobile
import { chromium } from 'playwright';
import fs from 'fs';

const BASE = 'http://127.0.0.1:3000';
const OUT = '/home/z/my-project/qa2';
fs.mkdirSync(OUT, { recursive: true });

const DEVICES = [
  { tag: 'pc', vp: { width: 1536, height: 960 } },
  { tag: 'tab', vp: { width: 820, height: 1180 }, touch: true },
  { tag: 'mob', vp: { width: 390, height: 844 }, touch: true },
];

const browser = await chromium.launch({ args: ['--no-sandbox', '--disable-dev-shm-usage'] });

for (const dev of DEVICES) {
  const ctx = await browser.newContext({ viewport: dev.vp, isMobile: !!dev.touch, hasTouch: !!dev.touch });
  const page = await ctx.newPage();
  const errs = [];
  page.on('pageerror', (e) => errs.push(String(e).slice(0, 200)));
  const shot = (n) => page.waitForTimeout(600).then(() => page.screenshot({ path: `${OUT}/${dev.tag}-${n}.png` }));

  // login (existing users qa_pXX from previous run)
  const user = { pc: 'qa_ppc', tab: 'qa_ptab', mob: 'qa_pmob' }[dev.tag];
  await page.goto(`${BASE}/#login`, { waitUntil: 'domcontentloaded' });
  await page.waitForSelector('#username', { timeout: 15000 });
  await page.fill('#username', user);
  await page.fill('#password', 'Test1234!');
  await page.click('#auth-form button[type="submit"]');
  // login lands on the lobby OR auto-resumes the previous live duel (server push)
  await page.waitForSelector('#quick-duel-btn, #dl-board', { timeout: 15000 });
  if (await page.locator('#dl-board').count()) {
    // a stale live duel resumed: surrender it to start clean
    await page.click('#btn-surrender');
    await page.waitForSelector('#confirm-surrender', { timeout: 6000 });
    await page.click('#confirm-surrender');
    await page.waitForTimeout(800);
    await page.goto(`${BASE}/#lobby`);
    await page.waitForSelector('#quick-duel-btn', { timeout: 15000 });
  }

  // start AI duel
  await page.click('#quick-duel-btn');
  await page.waitForSelector('#confirm-quick-duel', { state: 'visible', timeout: 8000 });
  await page.click('#confirm-quick-duel');
  await page.waitForSelector('#dl-board', { timeout: 15000 });
  await page.waitForTimeout(1800);

  const m = await page.evaluate(() => {
    const board = document.getElementById('dl-board');
    const barMe = document.getElementById('bar-me');
    const fab = document.getElementById('duel-fab');
    const fsBtn = document.getElementById('btn-fullscreen');
    const barRect = barMe?.getBoundingClientRect();
    return {
      barMeBottom: barRect ? Math.round(barRect.bottom) : null,
      boardH: board?.clientHeight,
      winH: window.innerHeight,
      barVisible: barRect ? barRect.bottom <= window.innerHeight + 1 && barRect.top >= 0 : false,
      fabRect: fab ? fab.getBoundingClientRect().toJSON() : null,
      barOppRect: document.getElementById('bar-opp')?.getBoundingClientRect().toJSON(),
      fsBtnVisible: fsBtn ? getComputedStyle(fsBtn).display !== 'none' : false,
      cw: getComputedStyle(board).getPropertyValue('--cw'),
      midH: document.querySelector('.dl-mid')?.offsetHeight,
    };
  });
  console.log(dev.tag, JSON.stringify(m));
  await shot('duel1');

  // FAB overlap check: intersection between FAB and opp bar rects
  if (m.fabRect && m.barOppRect) {
    const overlap = !(m.fabRect.right < m.barOppRect.left || m.fabRect.left > m.barOppRect.right || m.fabRect.bottom < m.barOppRect.top || m.fabRect.top > m.barOppRect.bottom);
    console.log(dev.tag, 'FAB overlaps opp bar:', overlap);
  }

  // PC: toggle info panel collapse
  if (dev.tag === 'pc') {
    await page.click('#btn-info');
    await page.waitForTimeout(600);
    await shot('duel2-collapsed');
    await page.click('#btn-info');
    await page.waitForTimeout(600);
  }
  // tablet/mobile: open info drawer
  if (dev.tag !== 'pc') {
    await page.click('#btn-info');
    await page.waitForTimeout(700);
    await shot('duel2-infodrawer');
    const close = page.locator('#dl-side-close');
    if (await close.count()) await close.click();
    await page.waitForTimeout(400);
  }

  // fullscreen: click and verify state
  await page.click('#btn-fullscreen');
  await page.waitForTimeout(900);
  const fs = await page.evaluate(() => ({
    real: !!(document.fullscreenElement || document.webkitFullscreenElement),
    fake: document.body.classList.contains('dl-fs-fake'),
  }));
  console.log(dev.tag, 'fullscreen after click:', JSON.stringify(fs));
  await shot('duel3-fullscreen');
  await page.click('#btn-fullscreen'); // exit
  await page.waitForTimeout(500);

  // click a hand card -> inspect panel
  const card = page.locator('#my-hand .dc').first();
  if (await card.count()) { await card.click(); await page.waitForTimeout(800); await shot('duel4-inspect'); }

  console.log(dev.tag, 'pageerrors:', errs.length ? errs.join(' | ') : 'none');
  await ctx.close();
}
await browser.close();
console.log('done ->', OUT);
