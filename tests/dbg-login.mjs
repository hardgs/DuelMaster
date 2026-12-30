import { chromium } from 'playwright';
const browser = await chromium.launch({ args: ['--no-sandbox', '--disable-dev-shm-usage'] });
const ctx = await browser.newContext({ viewport: { width: 1536, height: 960 } });
const page = await ctx.newPage();
const msgs = [];
page.on('console', (m) => { if (m.type() === 'error' || m.type() === 'warning') msgs.push(m.text().slice(0, 200)); });
await page.goto('http://127.0.0.1:3000/#login', { waitUntil: 'domcontentloaded' });
await page.waitForSelector('#username', { timeout: 15000 });
await page.fill('#username', 'qa_ppc');
await page.fill('#password', 'Test1234!');
await page.click('#auth-form button[type="submit"]');
await page.waitForTimeout(4000);
const state = await page.evaluate(() => ({
  hash: location.hash,
  hasQuickDuel: !!document.getElementById('quick-duel-btn'),
  toasts: [...document.querySelectorAll('.toast-title')].map((t) => t.textContent),
  hasLoginForm: !!document.getElementById('auth-form'),
}));
console.log(JSON.stringify(state), '| console:', msgs.slice(0, 6));
await page.screenshot({ path: '/home/z/my-project/qa/dbg-login.png' });
await browser.close();
