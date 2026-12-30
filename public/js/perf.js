// Lite mode for weak devices. Add ?lite=1 or ?lite=0 to the address to force it (remembered).
(() => {
  let saved = null;
  try {
    const q = new URLSearchParams(location.search).get('lite');
    if (q !== null) localStorage.setItem('dm-lite', q);
    saved = localStorage.getItem('dm-lite');
  } catch (e) { /* storage blocked */ }
  window.DM_LITE = saved === '1'; // opt-in only: every effect is on by default
  document.documentElement.classList.toggle('lite', window.DM_LITE);
})();
