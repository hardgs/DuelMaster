// Visual + functional check of the v3 UI (login, i18n switch, RTL, learn page, card details)
import { chromium } from 'playwright';

const BASE = 'http://localhost:3000';
const shot = (n) => `/tmp/render/${n}.png`;

const run = async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1280, height: 800 } });
  const errors = [];
  page.on('pageerror', (e) => errors.push('pageerror: ' + e.message));
  page.on('console', (m) => { if (m.type() === 'error') errors.push('console: ' + m.text()); });
  page.on('response', (r) => { if (r.status() === 401) errors.push('401: ' + r.url()); });

  await page.goto(BASE, { waitUntil: 'networkidle' });
  await page.waitForTimeout(1200);
  await page.screenshot({ path: shot('01-login') });

  // login as guest
  const guestBtn = page.locator('#guest-btn');
  if (await guestBtn.count()) {
    await guestBtn.click();
    await page.waitForTimeout(2000);
  }
  await page.screenshot({ path: shot('02-lobby') });

  // language switcher -> Persian
  await page.locator('#lang-btn').click();
  await page.waitForTimeout(300);
  await page.screenshot({ path: shot('03-lang-dropdown') });
  await page.locator('.lang-option[data-lang="fa"]').click();
  await page.waitForTimeout(2500);
  const dir = await page.evaluate(() => document.documentElement.dir);
  console.log('dir after fa:', dir);
  await page.screenshot({ path: shot('04-lobby-fa') });

  // back to english, check learn page
  await page.locator('#lang-btn').click();
  await page.locator('.lang-option[data-lang="en"]').click();
  await page.waitForTimeout(2500);
  await page.goto(BASE + '/#learn', { waitUntil: 'networkidle' }).catch(() => {});
  await page.waitForTimeout(2000);
  await page.screenshot({ path: shot('05-learn') });

  // deck builder with bigger cards
  await page.goto(BASE + '/#deck', { waitUntil: 'networkidle' }).catch(() => {});
  await page.waitForTimeout(2500);
  await page.screenshot({ path: shot('06-deck') });

  // click a card to open details modal (if results are present)
  const cardItem = page.locator('#card-results .card-item').first();
  if (await cardItem.count()) {
    await cardItem.click();
    await page.waitForTimeout(1200);
    await page.screenshot({ path: shot('07-card-details') });
    const modalVisible = await page.locator('#modal-overlay').isVisible().catch(() => false);
    console.log('card details modal visible:', modalVisible);
  } else {
    console.log('no card results rendered');
  }

  // mobile viewport
  const mob = await browser.newPage({ viewport: { width: 390, height: 844 } });
  mob.on('pageerror', (e) => errors.push('mob pageerror: ' + e.message));
  await mob.goto(BASE, { waitUntil: 'networkidle' });
  await mob.waitForTimeout(1200);
  await mob.screenshot({ path: shot('08-mobile-login') });
  await mob.locator('#guest-btn').click().catch(() => {});
  await mob.waitForTimeout(2200);
  await mob.screenshot({ path: shot('09-mobile-lobby') });

  console.log('ERRORS:', errors.length ? errors.slice(0, 12) : 'none');
  await browser.close();
};

run().catch((e) => { console.error('E2E failed:', e.message); process.exit(1); });
