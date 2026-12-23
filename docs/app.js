/**
 * AtaCanYmc Homebrew Tap Website Interactivity
 * Minimalist, dependency-free vanilla JavaScript (Craftsmanship C-1, C-2, R-26)
 */

// Storage can throw (blocked cookies, some privacy modes, file:// previews).
// Every read and write goes through these so one failure can't stop the rest of the script.
const safeStorage = {
  get(key) {
    try { return window.localStorage.getItem(key); } catch (err) { return null; }
  },
  set(key, value) {
    try { window.localStorage.setItem(key, value); } catch (err) { /* preference just isn't remembered */ }
  }
};

(function () {
  'use strict';

  // 1. Theme Management (R-21, R-34)
  const themeToggle = document.getElementById('theme-toggle');
  const themeLabel = document.getElementById('theme-label-text');
  const STORAGE_KEY = 'tap_theme_preference';

  function getPreferredTheme() {
    const saved = safeStorage.get(STORAGE_KEY);
    if (saved === 'light' || saved === 'dark') {
      return saved;
    }
    return window.matchMedia('(prefers-color-scheme: light)').matches ? 'light' : 'dark';
  }

  function applyTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    if (themeLabel) {
      themeLabel.textContent = theme === 'dark' ? 'Dark' : 'Light';
    }
    if (themeToggle) {
      themeToggle.setAttribute('aria-label', `Switch to ${theme === 'dark' ? 'light' : 'dark'} mode`);
    }
  }

  const currentTheme = getPreferredTheme();
  applyTheme(currentTheme);

  if (themeToggle) {
    themeToggle.addEventListener('click', function () {
      const active = document.documentElement.getAttribute('data-theme') || 'dark';
      const nextTheme = active === 'dark' ? 'light' : 'dark';
      safeStorage.set(STORAGE_KEY, nextTheme);
      applyTheme(nextTheme);
    });
  }

  // 2. Toast Notification
  const toast = document.getElementById('toast');
  let toastTimer = null;

  function showToast(message) {
    if (!toast) return;
    toast.textContent = message;
    toast.classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(function () {
      toast.classList.remove('show');
    }, 2200);
  }

  // 3. Copy to Clipboard (R-26)
  function copyTextToClipboard(text, onSuccess, onError) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(text).then(onSuccess).catch(onError);
    } else {
      // Fallback for non-secure contexts
      try {
        const textarea = document.createElement('textarea');
        textarea.value = text;
        textarea.style.position = 'fixed';
        textarea.style.opacity = '0';
        document.body.appendChild(textarea);
        textarea.select();
        const ok = document.execCommand('copy');
        document.body.removeChild(textarea);
        if (ok) onSuccess();
        else onError();
      } catch (err) {
        onError();
      }
    }
  }

  document.querySelectorAll('.copy-btn').forEach(function (button) {
    button.addEventListener('click', function () {
      const targetId = button.getAttribute('data-copy-target');
      if (!targetId) return;

      const targetEl = document.getElementById(targetId);
      if (!targetEl) return;

      const textToCopy = targetEl.textContent.trim();
      if (!textToCopy) return;

      copyTextToClipboard(
        textToCopy,
        function () {
          const originalText = button.querySelector('.copy-text')?.textContent || 'Copy';
          const copySpan = button.querySelector('.copy-text');
          if (copySpan) copySpan.textContent = 'Copied!';
          button.classList.add('copied');
          button.setAttribute('aria-label', 'Command copied to clipboard');

          showToast('Copied to clipboard');

          setTimeout(function () {
            if (copySpan) copySpan.textContent = originalText;
            button.classList.remove('copied');
            button.setAttribute('aria-label', `Copy ${textToCopy}`);
          }, 2000);
        },
        function () {
          showToast('Failed to copy');
        }
      );
    });
  });

  window.tapUi = { showToast: showToast, copyTextToClipboard: copyTextToClipboard };

  // 4. Live Formula Filter & Search (R-27: includes empty state)
  const searchInput = document.getElementById('formula-search');
  const formulaCards = document.querySelectorAll('.formula-card');
  const emptyState = document.getElementById('formula-empty-state');
  const clearSearchBtn = document.getElementById('clear-search-btn');

  const chips = document.querySelectorAll('.chip');
  const resultCount = document.getElementById('result-count');
  let activeFilter = 'all';

  function matchesFilter(card) {
    if (activeFilter === 'all') return true;
    if (activeFilter === 'mcp') return card.hasAttribute('data-mcp');
    return card.getAttribute('data-category') === activeFilter;
  }

  function applyFilters() {
    const term = searchInput ? searchInput.value.toLowerCase().trim() : '';
    let visibleCount = 0;

    formulaCards.forEach(function (card) {
      const text = `${card.getAttribute('data-keywords') || ''} ${card.textContent}`.toLowerCase();
      const visible = matchesFilter(card) && text.includes(term);
      card.hidden = !visible;
      if (visible) visibleCount++;
    });

    if (emptyState) emptyState.classList.toggle('hidden', visibleCount > 0);
    if (resultCount) resultCount.textContent = `${visibleCount} of ${formulaCards.length} formulae`;
  }

  function setFilter(filter) {
    activeFilter = filter;
    chips.forEach(function (chip) {
      chip.setAttribute('aria-pressed', String(chip.getAttribute('data-filter') === filter));
    });
    applyFilters();
  }

  function resetFilters() {
    if (searchInput) searchInput.value = '';
    setFilter('all');
  }

  chips.forEach(function (chip) {
    chip.addEventListener('click', function () { setFilter(chip.getAttribute('data-filter')); });
  });

  if (searchInput) {
    searchInput.addEventListener('input', applyFilters);

    // "/" jumps to search, unless the visitor is already typing somewhere
    document.addEventListener('keydown', function (e) {
      if (e.key !== '/' || e.ctrlKey || e.metaKey || e.altKey) return;
      if (e.target.closest('input, textarea, select, [contenteditable]')) return;
      e.preventDefault();
      searchInput.focus();
    });
  }

  if (clearSearchBtn && searchInput) {
    clearSearchBtn.addEventListener('click', function () {
      resetFilters();
      searchInput.focus();
    });
  }

  // Deep links such as #rtfs show that card, whatever filter is on, with its details open
  function openLinkedCard() {
    const card = document.getElementById(window.location.hash.slice(1));
    if (!card || !card.classList.contains('formula-card')) return;
    if (card.hidden) resetFilters();
    const more = card.querySelector('.card-more');
    if (more) more.open = true;
    card.scrollIntoView();
  }
  window.addEventListener('hashchange', openLinkedCard);
  window.tapUi.applyFilters = applyFilters;
  window.tapUi.openLinkedCard = openLinkedCard;
})();

  // 5. Interactive Install & MCP Config Builder
  // Only servers that answer an MCP initialize request as packaged by this tap.
  const MCP_SERVERS = {
    'forex-pytory': { command: 'forex-mcp' },
    'izko-gold-price-api': { command: 'izko-gold-price-mcp' },
    'izmir-cli': { command: 'izmir-mcp' },
    'izmir-data': { command: 'izmir-mcp' },
    'reels-wiki': { command: 'reels-wiki-mcp', env: { REELS_WIKI_VAULT: '/path/to/vault' } },
    'resmi-gazete-cli': { command: 'resmi-gazete-mcp' },
    'robo-market-search': { command: 'robo-mcp' },
    'rtfs': { command: 'rtfs', args: ['mcp', '--transport', 'stdio'] },
    'rubberorca': { command: 'rubberorca-mcp' },
    'rxresume': { command: 'rxresume-mcp' },
    'yargitay-karar-scraper': { command: 'yargitay-karar-mcp' }
  };

  // Pairs that install a binary with the same name; Homebrew links only one of each.
  const CONFLICTS = [
    ['izmir-cli', 'izmir-data', 'izmir-mcp'],
    ['rxresume', 'rxresume-js', 'rxresume']
  ];
  const { showToast, copyTextToClipboard } = window.tapUi;

  const panel = document.getElementById('builder-panel');
  const warningEl = document.getElementById('builder-warning');
  const countEl = document.getElementById('builder-count');
  const brewPre = document.getElementById('builder-brew-cmd');
  const mcpPre = document.getElementById('builder-mcp-json');
  const copyMcpBtn = document.getElementById('builder-copy-mcp');

  function updateBuilder() {
    if (!panel) return;
    const selected = Array.from(document.querySelectorAll('.formula-select:checked')).map((el) => el.value);
    panel.hidden = selected.length === 0;
    if (selected.length === 0) return;

    countEl.textContent = `${selected.length} selected`;

    const clashes = CONFLICTS.filter(([a, b]) => selected.includes(a) && selected.includes(b));
    if (warningEl) {
      warningEl.hidden = clashes.length === 0;
      warningEl.textContent = clashes
        .map(([a, b, bin]) => `${a} and ${b} both install ${bin}; Homebrew will only link one of them.`)
        .join(' ');
    }
    brewPre.textContent = `brew install ${selected.map((n) => `AtaCanYmc/tap/${n}`).join(' ')}`;

    const mcpEntries = {};
    selected.forEach((n) => {
      if (MCP_SERVERS[n]) mcpEntries[n] = MCP_SERVERS[n];
    });
    const hasMcp = Object.keys(mcpEntries).length > 0;
    mcpPre.hidden = !hasMcp;
    copyMcpBtn.hidden = !hasMcp;
    if (hasMcp) {
      mcpPre.textContent = JSON.stringify({ mcpServers: mcpEntries }, null, 2);
    }
  }

  document.querySelectorAll('.formula-card').forEach((card) => {
    const name = card.getAttribute('data-name');
    const header = card.querySelector('.card-header');
    if (!name || !header) return;
    if (MCP_SERVERS[name]) {
      card.setAttribute('data-mcp', '');
      const badge = document.createElement('span');
      badge.className = 'mcp-badge';
      badge.textContent = 'MCP';
      header.querySelector('.card-title-group').appendChild(badge);
    }
    const label = document.createElement('label');
    label.className = 'formula-select-label';
    label.innerHTML = `<input type="checkbox" class="formula-select" value="${name}"> Select`;
    header.insertBefore(label, header.querySelector('.card-link'));
  });

  document.addEventListener('change', (e) => {
    if (e.target.classList && e.target.classList.contains('formula-select')) updateBuilder();
  });

  const copyBrewBtn = document.getElementById('builder-copy-brew');
  if (copyBrewBtn) {
    copyBrewBtn.addEventListener('click', () => {
      copyTextToClipboard(brewPre.textContent, () => showToast('Copied brew install command'));
    });
  }
  if (copyMcpBtn) {
    copyMcpBtn.addEventListener('click', () => {
      copyTextToClipboard(mcpPre.textContent, () => showToast('Copied MCP JSON config'));
    });
  }
  const dlBtn = document.getElementById('builder-dl-brewfile');
  if (dlBtn) {
    dlBtn.addEventListener('click', () => {
      const selected = Array.from(document.querySelectorAll('.formula-select:checked')).map((el) => el.value);
      const content = ['tap "AtaCanYmc/tap"', ...selected.map((n) => `brew "${n}"`)].join('\n') + '\n';
      const a = document.createElement('a');
      a.href = URL.createObjectURL(new Blob([content], { type: 'text/plain' }));
      a.download = 'Brewfile';
      a.click();
    });
  }
  const clearBtn = document.getElementById('builder-clear');
  if (clearBtn) {
    clearBtn.addEventListener('click', () => {
      document.querySelectorAll('.formula-select:checked').forEach((el) => { el.checked = false; });
      updateBuilder();
    });
  }

  // 6. Cards / Compact List View Toggle
  const VIEW_KEY = 'tap_view_mode';
  const grid = document.querySelector('.formula-grid');
  const viewBtns = document.querySelectorAll('.view-btn');

  function applyView(mode) {
    if (!grid) return;
    grid.classList.toggle('view-list', mode === 'list');
    viewBtns.forEach((btn) => {
      const active = btn.getAttribute('data-view') === mode;
      btn.classList.toggle('active', active);
      btn.setAttribute('aria-pressed', active ? 'true' : 'false');
    });
  }

  const savedView = safeStorage.get(VIEW_KEY);
  if (savedView === 'list' || savedView === 'cards') applyView(savedView);

  viewBtns.forEach((btn) => {
    btn.addEventListener('click', () => {
      const mode = btn.getAttribute('data-view');
      safeStorage.set(VIEW_KEY, mode);
      applyView(mode);
    });
  });

  window.tapUi.applyFilters();
  window.tapUi.openLinkedCard();
