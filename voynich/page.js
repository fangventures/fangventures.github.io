const board = document.querySelector('.board');
const statusLine = document.querySelector('.result span');
const deal = document.querySelector('#deal');
const labels = ['shedy', 'qokeedy', 'daiin', 'dar', 'keedy', 'qokedy'];
let first, pending, pairs;

function shuffle(items) {
  for (let i = items.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [items[i], items[j]] = [items[j], items[i]];
  }
  return items;
}

function turn(tile) {
  if (pending) return;
  if (first === tile) {
    first.setAttribute('aria-pressed', 'false');
    first = null;
    return;
  }
  tile.setAttribute('aria-pressed', 'true');
  if (!first) {
    first = tile;
    return;
  }
  const progress = () => pairs + ' of 3 pairs';
  if (first.dataset.word === tile.dataset.word) {
    first.disabled = tile.disabled = true;
    first = null;
    pairs++;
    statusLine.textContent = pairs === 3 ? 'All 3 pairs found!' : progress();
    if (pairs === 3) {
      deal.textContent = 'Play again';
      deal.focus({ preventScroll: true });
    }
  } else {
    statusLine.textContent = 'Look again';
    pending = setTimeout(() => {
      first.setAttribute('aria-pressed', 'false');
      tile.setAttribute('aria-pressed', 'false');
      first = pending = null;
      statusLine.textContent = progress();
    }, 850);
  }
}

function startRound() {
  clearTimeout(pending);
  first = pending = null;
  pairs = 0;
  statusLine.textContent = 'Find three pairs';
  deal.textContent = 'Shuffle';
  // Consecutive files are two distinct manuscript samples of the same word.
  const words = shuffle([...labels.keys()]).slice(0, 3);
  const scraps = shuffle(words.flatMap((word) => [2 * word, 2 * word + 1]));
  const angles = shuffle([90, -90, 180, -90, 90, 180]);
  board.replaceChildren(
    ...scraps.map((id, index) => {
      const tile = document.createElement('button');
      tile.type = 'button';
      tile.dataset.word = Math.floor(id / 2);
      tile.setAttribute('aria-pressed', 'false');
      tile.setAttribute(
        'aria-label',
        `Scrap ${index + 1}, ${labels[tile.dataset.word]}`,
      );
      tile.style.setProperty('--angle', angles[index] + 'deg');
      const scrap = new Image();
      scrap.alt = '';
      scrap.draggable = false;
      scrap.src = '/voynich/assets/scrap-' + id + '.png';
      tile.append(scrap);
      tile.addEventListener('click', () => turn(tile));
      return tile;
    }),
  );
}

startRound();
deal.hidden = false;
deal.addEventListener('click', () => {
  startRound();
  board.firstElementChild.focus({ preventScroll: true });
});

const viewer = document.querySelector('#viewer');
if (viewer.showModal) {
  const preview = viewer.querySelector('img');
  document.querySelectorAll('.screens a, .fv-media-open').forEach((link) => {
    link.addEventListener('click', (event) => {
      if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey)
        return;
      event.preventDefault();
      preview.alt = link.querySelector('img').alt;
      preview.src = link.href;
      viewer.showModal();
    });
  });
  viewer.addEventListener('click', (event) => {
    if (event.target !== preview) viewer.close();
  });
}
