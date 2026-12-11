// Copyright © 2026 Fang.Ventures. All rights reserved.
// Links still open the original capture when JavaScript or <dialog> is unavailable.
(() => {
  const viewer = document.querySelector('.screenshot-viewer');
  if (!viewer || typeof viewer.showModal !== 'function') return;
  const image = viewer.querySelector('.viewer-image');
  const title = viewer.querySelector('#viewer-title');
  const caption = viewer.querySelector('.viewer-caption');
  const close = viewer.querySelector('.viewer-close');
  const original = viewer.querySelector('.viewer-original');
  let trigger;
  let previousOverflow;

  for (const link of document.querySelectorAll('.screenshot-link')) {
    link.addEventListener('click', (event) => {
      if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      trigger = link;
      image.src = link.href;
      original.href = link.href;
      image.alt = link.querySelector('img').alt;
      title.textContent = link.dataset.galleryTitle;
      caption.textContent = `Actual Android gameplay · ${link.dataset.galleryCaption}`;
      previousOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      viewer.showModal();
      viewer.scrollTop = 0;
      close.focus({ preventScroll: true });
    });
  }
  close.addEventListener('click', () => viewer.close());
  viewer.addEventListener('click', (event) => {
    const bounds = viewer.getBoundingClientRect();
    if (event.target === viewer && (event.clientX < bounds.left || event.clientX > bounds.right || event.clientY < bounds.top || event.clientY > bounds.bottom)) viewer.close();
  });
  viewer.addEventListener('close', () => {
    document.body.style.overflow = previousOverflow ?? '';
    trigger?.focus({ preventScroll: true });
  });
})();
