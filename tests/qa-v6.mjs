// QA pass: act as a player on PC / tablet / mobile, visit every screen,
// start a duel, and record screenshots + console errors + failed requests.
// Usage: node tests/qa-v6.mjs [baseURL]
import { chromium } from 'playwright';
import fs from 'fs';

const BASE = process.argv[2] || 'http://127.0.0.1:3000';
const OUT = '/home/z/my-project/qa';
fs.mkdirSync(OUT, { recursive: true });

const DEVICES = [
  { tag: 'pc', label: 'PC 1536x960', vp: { width: 1536, height: 960 }, desc: 'Desktop' },
  { tag: 'tab', label: 'Tablet 820x1180', vp: { width: 820, height: 1180 }, desc: 'iPad Air' },
  { tag: 'mob', label: 'Mobile 390x844', vp: { width: 390, height: 844 }, desc: 'iPhone 14', touch: true },
];

const report = {};

async function runDevice(dev) {
  const browser = await chromium.launch({ args: ['--no-sandbox', '--disable-dev-shm-usage'] });
  const ctx = await browser.newContext({
    viewport: dev.vp,
    deviceScaleFactor: 1,
    isMobile: !!dev.touch,
    hasTouch: !!dev.touch,
    userAgent: dev.touch ? 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1' : undefined,
  });
  const page = await ctx.newPage();
  const log = { console: [], pageerrors: [], failed: [] };
  page.on('console', (m) => { if (['error', 'warning'].includes(m.type())) log.console.push(`[${m.type()}] ${m.text().slice(0, 300)}`); });
  page.on('pageerror', (e) => log.pageerrors.push(String(e).slice(0, 300)));
  page.on('requestfailed', (r) => log.failed.push(`${r.method()} ${r.url().slice(0, 140)} :: ${r.failure()?.errorText}`));
  page.on('response', (r) => { if (r.status() >= 400) log.failed.push(`HTTP ${r.status()} ${r.url().slice(0, 140)}`); });

  const shot = async (name) => {
    await page.waitForTimeout(700);
    await page.screenshot({ path: `${OUT}/${dev.tag}-${name}.png` });
  };

  try {
    // ---- login page ----
    await page.goto(`${BASE}/#login`, { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(1800);
    await shot('01-login');

    // ---- login as player (register if needed) ----
    const stamp = 'p' + dev.tag;
    const user = `qa_${stamp}`;
    await page.fill('#username', user);
    await page.fill('#password', 'Test1234!');
    await page.click('#auth-form button[type="submit"]');
    await page.waitForTimeout(1500);
    // if "user not found", register first
    if (page.url().includes('login') || await page.locator('#auth-form').count()) {
      await page.goto(`${BASE}/#register`);
      await page.waitForTimeout(800);
      await page.fill('#username', user);
      await page.fill('#email', `${user}@t.com`);
      await page.fill('#password', 'Test1234!');
      await page.fill('#confirmPassword', 'Test1234!');
      await page.click('#auth-form button[type="submit"]');
      await page.waitForTimeout(2000);
    }
    await page.waitForTimeout(1200);
    await shot('02-lobby');

    // ---- quick duel modal ----
    const quickBtn = page.locator('#quick-duel-btn');
    if (await quickBtn.count()) {
      await quickBtn.click();
      await page.waitForTimeout(900);
      await shot('03-quickduel-modal');
      // start the duel
      const confirm = page.locator('#confirm-quick-duel');
      if (await confirm.count()) {
        await confirm.click();
        await page.waitForTimeout(2500);
        await shot('04-duel-start');
        // summon something if a hand card allows (player acting on the board)
        await page.waitForTimeout(800);
        await shot('05-duel-ground');
        // open the info side panel (btn-info only exists on <=980px widths; on PC the panel is always visible)
        const infoBtn = page.locator('#btn-info');
        if (await infoBtn.count() && await infoBtn.isVisible().catch(() => false)) {
          await infoBtn.click();
          await page.waitForTimeout(700);
          await shot('06-duel-infopanel');
          await page.locator('#dl-side-close').click().catch(() => {});
        } else {
          // PC: click a hand card to inspect (info panel preview)
          const card = page.locator('#my-hand .dc').first();
          if (await card.count()) { await card.click(); await page.waitForTimeout(700); await shot('06-duel-infopanel-pc'); }
        }
        // fullscreen button visibility check
        const fsBtn = page.locator('#btn-fullscreen');
        const fsVisible = await fsBtn.count() ? await fsBtn.isVisible().catch(() => false) : false;
        log.fsButtonVisible = fsVisible;
        log.fsSupported = await page.evaluate(() => !!(document.fullscreenEnabled || document.documentElement.requestFullscreen || document.documentElement.webkitRequestFullscreen));
        // duel FAB (focus mode) check
        const fab = page.locator('#duel-fab');
        log.fabVisible = await fab.count() ? await fab.isVisible().catch(() => false) : false;
        if (log.fabVisible) {
          await fab.click(); await page.waitForTimeout(600);
          await shot('07-duel-fab-sheet');
          await page.click('body', { position: { x: 10, y: 10 } }).catch(() => {});
          await page.waitForTimeout(400);
        }
      }
    }

    // ---- other pages ----
    for (const [route, name] of [['#deck', '10-deck'], ['#shop', '11-shop'], ['#learn', '12-learn'], ['#profile', '13-profile'], ['#history', '14-history']]) {
      await page.goto(`${BASE}/${route}`);
      await page.waitForTimeout(1600);
      // scroll to bottom & back to expose scroll issues, note scrollability
      log[route] = await page.evaluate(() => {
        const m = document.querySelector('.main-content');
        const before = m ? m.scrollHeight : 0;
        window.scrollTo(0, 999999);
        const y = window.scrollY;
        return { scrollHeight: before, canScroll: window.innerHeight < document.body.scrollHeight, scrolledTo: y };
      });
      await shot(name);
    }

    // ---- shop pack images ----
    await page.goto(`${BASE}/#shop`);
    await page.waitForTimeout(1800);
    log.packImgs = await page.evaluate(() =>
      [...document.querySelectorAll('img')].filter((i) => /packs/.test(i.src)).map((i) => ({ src: i.src.slice(-40), ok: i.complete && i.naturalWidth > 1 }))
    );
    await shot('15-shop-packs');
  } catch (e) {
    log.fatal = String(e).slice(0, 400);
    try { await page.screenshot({ path: `${OUT}/${dev.tag}-FATAL.png` }); } catch (_) {}
  }

  await browser.close();
  return log;
}

for (const dev of DEVICES) {
  console.log(`\n========== ${dev.label} ==========`);
  const log = await runDevice(dev);
  report[dev.tag] = log;
  console.log('console errors/warnings:', log.console.length ? '\n  ' + log.console.slice(0, 12).join('\n  ') : 'none');
  console.log('pageerrors:', log.pageerrors.length ? '\n  ' + log.pageerrors.slice(0, 8).join('\n  ') : 'none');
  console.log('failed requests:', log.failed.length ? '\n  ' + [...new Set(log.failed)].slice(0, 15).join('\n  ') : 'none');
  console.log('fullscreen btn visible:', log.fsButtonVisible, '| fsSupported:', log.fsSupported, '| duel FAB visible:', log.fabVisible);
}

fs.writeFileSync(`${OUT}/report.json`, JSON.stringify(report, null, 2));
console.log('\nSaved to', OUT);
