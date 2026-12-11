// Copyright © 2026 Fang.Ventures. Austin, TX, USA. All rights reserved.
// A static, lazy-loaded poster is the default, including without JavaScript.
(() => {
  const preview = document.querySelector('.launch-preview');
  if (!preview) return;
  const image = preview.querySelector('[data-animation]');
  const toggle = preview.querySelector('.launch-preview-toggle');
  if (!image || !toggle) return;
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
  let userChoice = null;
  let inView = !('IntersectionObserver' in window);
  let failed = false;

  function render() {
    const wantsPlay = userChoice ?? !reducedMotion.matches;
    const playing = wantsPlay && inView && !document.hidden && !failed;
    const source = playing ? image.dataset.animation : image.dataset.poster;
    if (image.getAttribute('src') !== source) image.setAttribute('src', source);
    const label = failed ? 'Preview unavailable' : wantsPlay ? 'Pause animation' : 'Play animation';
    toggle.setAttribute('aria-label', label);
    toggle.replaceChildren();
    const icon = document.createElement('span');
    icon.setAttribute('aria-hidden', 'true');
    icon.textContent = wantsPlay && !failed ? 'Ⅱ' : '▶';
    toggle.append(icon, ` ${label}`);
    toggle.disabled = failed;
  }
  toggle.hidden = false;
  toggle.addEventListener('click', () => {
    userChoice = !(userChoice ?? !reducedMotion.matches);
    render();
  });
  reducedMotion.addEventListener('change', () => { userChoice = null; render(); });
  document.addEventListener('visibilitychange', render);
  image.addEventListener('error', () => {
    if (image.getAttribute('src') === image.dataset.animation) { failed = true; render(); }
  });
  if ('IntersectionObserver' in window) {
    new IntersectionObserver(([entry]) => {
      inView = entry.isIntersecting;
      render();
    }, { threshold: 0.12 }).observe(preview);
  }
  render();
})();
