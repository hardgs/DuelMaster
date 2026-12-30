// Multi-device visual + functional check of the v5 UI.
// Proves with real measurements: protobuf join fix, no AudioContext warnings,
// pack images load, bigger duel cards on PC, fullscreen button, page scroll on
// phones, RTL (fa/ar) rendering.
import { chromium } from 'playwright';

const BASE = 'http://localhost:3000';
const shot = (n) => `/tmp/render/${n}.png`;
const errors = [];
const report = { cw: {}, packs: {}, scroll: {}, fullscreen: null, errors: [] };

const collect = (page, tag) => {
  page.on('pageerror', (e) => errors.push(`[${tag}] pageerror: ${e.message}`));
  page.on('console', (m) => {
    if (m.type() === 'error') errors.push(`[${tag}] console: ${m.text()}`);
    if (m.type() === 'warning' && /AudioContext/i.test(m.text())) errors.push(`[${tag}] audio: ${m.text()}`);
  });
};

async function guestLogin(page) {
  await page.goto(BASE, { waitUntil: 'networkidle' });
  await page.waitForTimeout(1200);
  await page.locator('#guest-btn').click();
  await page.waitForTimeout(2500);
}

async function startAIDuel(page) {
  await page.locator('#quick-duel-btn').click();
  await page.waitForTimeout(600);
  await page.locator('#confirm-quick-duel').click();
  await page.waitForTimeout(3500); // duel starts, first AI turn may run
}

const cwOf = (page) =>
  page.evaluate(() => {
    const b = document.getElementById('dl-board');
    return b ? getComputedStyle(b).getPropertyValue('--cw').trim() : null;
  });

const run = async () => {
  const browser = await chromium.launch({ args: ['--mute-audio'] });

  // ---------- desktop 1920x1080 (EN) ----------
  const pc = await browser.newPage({ viewport: { width: 1920, height: 1080 } });
  collect(pc, 'pc');
  await pc.goto(BASE, { waitUntil: 'networkidle' });
  await pc.waitForTimeout(1000);
  await pc.screenshot({ path: shot('01-pc-login') });
  await guestLogin(pc);
  await pc.screenshot({ path: shot('02-pc-lobby') });
  await startAIDuel(pc);
  report.cw.pc1080 = await cwOf(pc);
  report.fullscreenBtn = await pc.locator('#btn-fullscreen.fs-supported').count();
  await pc.screenshot({ path: shot('03-pc-duel') });
  // fullscreen attempt (headless chrome supports the API in most builds)
  try {
    await pc.locator('#btn-fullscreen').click();
    await pc.waitForTimeout(900);
    report.fullscreen = await pc.evaluate(() => !!document.fullscreenElement);
    await pc.screenshot({ path: shot('04-pc-duel-fullscreen') });
    report.cw.pc1080fs = await cwOf(pc);
    await pc.evaluate(() => document.exitFullscreen?.());
    await pc.waitForTimeout(400);
  } catch (e) { report.fullscreen = 'err: ' + e.message; }
  await pc.close();

  // ---------- laptop 1366x768 (EN) ----------
  const lap = await browser.newPage({ viewport: { width: 1366, height: 768 } });
  collect(lap, 'laptop');
  await guestLogin(lap);
  await startAIDuel(lap);
  report.cw.laptop768 = await cwOf(lap);
  await lap.screenshot({ path: shot('05-laptop-duel') });
  await lap.close();

  // ---------- phone 390x844 (EN) ----------
  const mob = await browser.newPage({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
  collect(mob, 'phone');
  await guestLogin(mob);
  await mob.screenshot({ path: shot('06-phone-lobby') });
  // shop: pack images must exist (404 fix)
  await mob.goto(BASE + '/#shop', { waitUntil: 'networkidle' }).catch(() => {});
  await mob.waitForTimeout(2200);
  report.packs = await mob.evaluate(() =>
    [...document.querySelectorAll('img')].filter((i) => /assets\/packs/.test(i.src))
      .map((i) => ({ src: i.src.split('/').pop(), ok: i.naturalWidth > 0 })));
  await mob.screenshot({ path: shot('07-phone-shop') });
  // deck page must scroll as a whole page (no trapped inner box)
  await mob.goto(BASE + '/#deck', { waitUntil: 'networkidle' }).catch(() => {});
  await mob.waitForTimeout(2200);
  report.scroll.deckPhone = await mob.evaluate(() => ({
    pageScrollable: document.documentElement.scrollHeight > window.innerHeight + 80,
  }));
  await mob.screenshot({ path: shot('08-phone-deck') });
  // duel on phone (back to the lobby first — the quick-duel button lives there)
  await mob.goto(BASE + '/#lobby', { waitUntil: 'networkidle' }).catch(() => {});
  await mob.waitForTimeout(1500);
  await startAIDuel(mob);
  report.cw.phone390 = await cwOf(mob);
  report.fabOnDuel = await mob.evaluate(() => {
    const f = document.getElementById('duel-fab');
    return f ? !f.hidden : null;
  });
  await mob.screenshot({ path: shot('09-phone-duel') });
  await mob.close();

  // ---------- tablet 768x1024 ----------
  const tab = await browser.newPage({ viewport: { width: 768, height: 1024 } });
  collect(tab, 'tablet');
  await guestLogin(tab);
  await tab.screenshot({ path: shot('10-tablet-lobby') });
  await startAIDuel(tab);
  report.cw.tablet768 = await cwOf(tab);
  await tab.screenshot({ path: shot('11-tablet-duel') });
  await tab.close();

  // ---------- RTL: fa (desktop) + ar (phone) ----------
  const fa = await browser.newPage({ viewport: { width: 1440, height: 900 } });
  collect(fa, 'fa');
  await fa.goto(BASE, { waitUntil: 'networkidle' });
  await fa.waitForTimeout(900);
  await fa.evaluate(() => localStorage.setItem('dm_lang', 'fa'));
  await fa.reload({ waitUntil: 'networkidle' });
  await fa.waitForTimeout(1200);
  await fa.locator('#guest-btn').click();
  await fa.waitForTimeout(2500);
  report.faDir = await fa.evaluate(() => document.documentElement.dir);
  await fa.screenshot({ path: shot('12-fa-lobby') });
  await startAIDuel(fa);
  await fa.screenshot({ path: shot('13-fa-duel') });
  await fa.close();

  const ar = await browser.newPage({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true });
  collect(ar, 'ar');
  await ar.goto(BASE, { waitUntil: 'networkidle' });
  await ar.waitForTimeout(900);
  await ar.evaluate(() => localStorage.setItem('dm_lang', 'ar'));
  await ar.reload({ waitUntil: 'networkidle' });
  await ar.waitForTimeout(1200);
  await ar.locator('#guest-btn').click();
  await ar.waitForTimeout(2500);
  report.arDir = await ar.evaluate(() => document.documentElement.dir);
  await ar.screenshot({ path: shot('14-ar-lobby') });
  await startAIDuel(ar);
  await ar.screenshot({ path: shot('15-ar-duel') });
  await ar.close();

  await browser.close();
  report.errors = errors.slice(0, 15);
  console.log(JSON.stringify(report, null, 2));
};

run().catch((e) => { console.error('E2E failed:', e.message); process.exit(1); });
