// Quick match (no room list) and player levels.
(() => {
  const TEXT = {
    en: { find: 'Find match', search: 'Searching for an opponent…', cancel: 'Cancel', none: 'No one is waiting yet. Keep searching, or play the AI.', ai: 'Play the AI', level: 'Level', up: 'Level up!' },
    fa: { find: 'یافتن حریف', search: 'در حال جستجوی حریف…', cancel: 'لغو', none: 'هنوز کسی منتظر نیست. صبر کنید یا با هوش مصنوعی بازی کنید.', ai: 'بازی با هوش مصنوعی', level: 'سطح', up: 'سطح شما بالا رفت!' },
    ar: { find: 'ابحث عن خصم', search: 'جارٍ البحث عن خصم…', cancel: 'إلغاء', none: 'لا أحد ينتظر الآن. واصل البحث أو العب ضد الحاسوب.', ai: 'العب ضد الحاسوب', level: 'المستوى', up: 'ارتفع مستواك!' },
  };
  const t = (k) => (TEXT[document.documentElement.lang?.slice(0, 2)] || TEXT.en)[k];
  const TIERS = [[50, 'fa-dragon', '#ff6b8b'], [30, 'fa-crown', '#ffd25a'], [20, 'fa-gem', '#67e0ff'], [10, 'fa-star', '#b99bff'], [5, 'fa-shield-halved', '#7fe08f'], [1, 'fa-seedling', '#d3a977']];
  // level n starts at 50·(n−1)² XP
  const info = (xp) => {
    const level = 1 + Math.floor(Math.sqrt(xp / 50)), lo = 50 * (level - 1) ** 2, hi = 50 * level ** 2;
    const [, icon, color] = TIERS.find(([n]) => level >= n);
    return { level, icon, color, pct: (100 * (xp - lo)) / (hi - lo), left: hi - xp };
  };
  const badge = (xp) => {
    const i = info(xp);
    return `<span class="dm-lv" style="--c:${i.color}" title="${xp} XP (+${i.left})"><i class="fa-solid ${i.icon}" aria-hidden="true"></i><b><span>${t('level')} </span>${i.level}</b><span class="dm-xp"><span style="width:${i.pct}%"></span></span></span>`;
  };
  const rpc = async (route, body) => {
    const r = await window.app.ws.rpc(route, body);
    const d = r?.data ?? r;
    return typeof d === 'string' ? JSON.parse(d) : d;
  };
  const inDuel = () => document.body.classList.contains('in-duel');

  let last = 0;
  async function header() {
    const host = document.getElementById('header-user');
    if (!host || host.style.display === 'none') return;
    const data = await rpc('level').catch(() => null);
    if (!data || data.xp === undefined) return;
    let el = document.getElementById('dm-lv-head');
    if (!el) { el = document.createElement('span'); el.id = 'dm-lv-head'; host.prepend(el); }
    el.innerHTML = badge(data.xp);
    const { level } = info(data.xp);
    if (last && level > last) window.app.ui.showToast('success', `${t('up')} ${t('level')} ${level}`);
    last = level;
  }
  async function paint(after, userId) {
    const data = await rpc('level', { userId }).catch(() => null);
    if (!data || data.xp === undefined || !after.isConnected) return;
    after.parentElement.querySelector(':scope > .dm-lv')?.remove();
    after.insertAdjacentHTML('afterend', badge(data.xp));
  }

  let overlay = null, timer = 0;
  function close(cancel) {
    clearInterval(timer);
    overlay?.remove(); overlay = null;
    if (cancel) rpc('match:cancel').catch(() => {});
  }
  function find() {
    if (overlay) return;
    overlay = document.createElement('div');
    overlay.className = 'dm-mm';
    overlay.setAttribute('role', 'dialog');
    overlay.setAttribute('aria-modal', 'true');
    overlay.innerHTML = `<div><i class="fa-solid fa-crosshairs dm-radar" aria-hidden="true"></i><h2>${t('search')}</h2><p class="dm-time">0:00</p><p class="dm-none" hidden>${t('none')}</p><button class="btn btn-secondary" data-mm="cancel">${t('cancel')}</button> <button class="btn btn-primary" data-mm="ai" hidden>${t('ai')}</button></div>`;
    document.body.append(overlay);
    const ask = async () => {
      const r = await rpc('match:find').catch(() => null);
      if (overlay && r?.success === false && !inDuel()) { close(); window.app.ui.showToast('error', r.error); }
    };
    let sec = 0;
    timer = setInterval(() => {
      if (inDuel()) return close();
      sec++;
      overlay.querySelector('.dm-time').textContent = `${Math.floor(sec / 60)}:${String(sec % 60).padStart(2, '0')}`;
      if (sec === 30) overlay.querySelectorAll('[hidden]').forEach((e) => { e.hidden = false; });
      if (sec % 4 === 0) ask(); // also re-joins the queue after a reconnect
    }, 1000);
    ask();
  }

  document.addEventListener('click', (e) => {
    if (e.target.closest('#find-match-btn')) return find();
    const act = e.target.closest('[data-mm]')?.dataset.mm;
    if (!act) return;
    close(true);
    if (act === 'ai') document.getElementById('quick-duel-btn')?.click();
  });
  window.addEventListener('hashchange', () => {
    if (overlay && !location.hash.includes('duel')) close(true);
    header();
  });

  document.head.insertAdjacentHTML('beforeend', `<style>
.dm-mm{position:fixed;inset:0;z-index:2000;display:grid;place-items:center;padding:24px;text-align:center;background:#060915ee}
.dm-radar{font-size:56px;color:#ffd25a;animation:dm-ping 1.4s ease-in-out infinite}
@keyframes dm-ping{50%{transform:scale(1.25);opacity:.45}}
.dm-time{font-size:32px;font-variant-numeric:tabular-nums}
.dm-lv{display:inline-flex;align-items:center;gap:6px;padding:3px 10px;border:1px solid var(--c);border-radius:99px;color:var(--c);font-size:13px;white-space:nowrap;width:max-content}
.dm-xp{width:44px;height:5px;border-radius:3px;background:#ffffff26;overflow:hidden}
.dm-xp span{display:block;height:100%;background:var(--c)}
@media(max-width:560px){#dm-lv-head b span,#dm-lv-head .dm-xp{display:none}#dm-lv-head .dm-lv{padding:2px 6px;gap:4px}}
</style>`);
  window.DMMatch = { t, header, paint };
})();
