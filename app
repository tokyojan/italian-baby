<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no, viewport-fit=cover" />
  <title>Italia Anki — Italiano Quotidiano</title>

  <!-- iOS Home Screen / Standalone PWA Meta Tags -->
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent" />
  <meta name="apple-mobile-web-app-title" content="Italia Anki" />
  <meta name="theme-color" id="theme-color-meta" content="#FAF7F2" />

  <!-- Inline SVG App Icon & Favicon (Terracotta square with cream Italian emblem) -->
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 180 180'%3E%3Crect width='180' height='180' rx='40' fill='%23C8553D'/%3E%3Crect x='22' y='22' width='136' height='136' rx='26' fill='none' stroke='%23FAF7F2' stroke-opacity='0.35' stroke-width='3'/%3E%3Ctext x='90' y='108' text-anchor='middle' font-family='Georgia,serif' font-size='78' font-weight='700' fill='%23FAF7F2'%3EIt%3C/text%3E%3Crect x='54' y='128' width='24' height='8' rx='4' fill='%233F6A4F'/%3E%3Crect x='78' y='128' width='24' height='8' rx='4' fill='%23FAF7F2'/%3E%3Crect x='102' y='128' width='24' height='8' rx='4' fill='%23E36E54'/%3E%3C/svg%3E" />
  <link rel="apple-touch-icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 180 180'%3E%3Crect width='180' height='180' rx='40' fill='%23C8553D'/%3E%3Crect x='22' y='22' width='136' height='136' rx='26' fill='none' stroke='%23FAF7F2' stroke-opacity='0.35' stroke-width='3'/%3E%3Ctext x='90' y='108' text-anchor='middle' font-family='Georgia,serif' font-size='78' font-weight='700' fill='%23FAF7F2'%3EIt%3C/text%3E%3Crect x='54' y='128' width='24' height='8' rx='4' fill='%233F6A4F'/%3E%3Crect x='78' y='128' width='24' height='8' rx='4' fill='%23FAF7F2'/%3E%3Crect x='102' y='128' width='24' height='8' rx='4' fill='%23E36E54'/%3E%3C/svg%3E" />

  <style>
    :root {
      --bg: #FAF7F2;
      --card: #FFFFFF;
      --elev: #F3EDE4;
      --text: #1E1916;
      --muted: #6B6058;
      --border: #E8E0D5;
      --accent: #C8553D;
      --accent-bg: rgba(200, 85, 61, 0.11);
      --olive: #3F6A4F;
      --olive-bg: rgba(63, 106, 79, 0.12);
      --ochre: #C5892A;
      --ochre-bg: rgba(197, 137, 42, 0.13);
      --masc: #2B6CB0;
      --masc-bg: rgba(43, 108, 176, 0.11);
      --fem: #C04851;
      --fem-bg: rgba(192, 72, 81, 0.11);
      --sat: env(safe-area-inset-top, 0px);
      --sab: env(safe-area-inset-bottom, 0px);
      --font-sans: -apple-system, BlinkMacSystemFont, "SF Pro Display", "Segoe UI", system-ui, sans-serif;
      --font-serif: "Georgia", "Times New Roman", serif;
    }

    html.dark {
      --bg: #141210;
      --card: #1F1B18;
      --elev: #2A2420;
      --text: #F5EFE6;
      --muted: #A99E94;
      --border: #332C27;
      --accent: #E36E54;
      --accent-bg: rgba(227, 110, 84, 0.16);
      --olive: #6BA37C;
      --olive-bg: rgba(107, 163, 124, 0.16);
      --ochre: #E0A84B;
      --ochre-bg: rgba(224, 168, 75, 0.16);
      --masc: #63A4E6;
      --masc-bg: rgba(99, 164, 230, 0.16);
      --fem: #E6737B;
      --fem-bg: rgba(230, 115, 123, 0.16);
    }

    * { box-sizing: border-box; -webkit-tap-highlight-color: transparent; }

    html, body {
      width: 100%; height: 100dvh; margin: 0; padding: 0; overflow: hidden;
      background: var(--bg); color: var(--text); font-family: var(--font-sans);
      -webkit-text-size-adjust: 100%; user-select: none;
    }

    @media (display-mode: standalone), (display-mode: fullscreen) {
      html, body { height: 100vh !important; min-height: 100vh !important; }
    }

    #app {
      height: 100%; width: 100%; max-width: 440px; margin: 0 auto;
      display: flex; flex-direction: column; position: relative; overflow: hidden;
      background: var(--bg);
    }

    @media (min-width: 460px) {
      #app {
        border-left: 1px solid var(--border);
        border-right: 1px solid var(--border);
        box-shadow: 0 24px 60px rgba(30, 25, 22, 0.14);
      }
    }

    #screen-root { flex: 1; min-height: 0; display: flex; flex-direction: column; overflow: hidden; }
    .view-scroll { flex: 1; min-height: 0; overflow-y: auto; -webkit-overflow-scrolling: touch; overscroll-behavior-y: contain; }
    .no-sb::-webkit-scrollbar { display: none; }
    .no-sb { -ms-overflow-style: none; scrollbar-width: none; }

    .safe-top { padding-top: max(14px, var(--sat)); }
    .safe-bottom { padding-bottom: max(12px, var(--sab)); }
    .serif { font-family: var(--font-serif); }
    .tap { transition: transform 0.11s ease, opacity 0.11s ease; cursor: pointer; }
    .tap:active { transform: scale(0.96); opacity: 0.85; }
    .hidden { display: none !important; }

    /* Bottom Navigation */
    #bottom-nav {
      background: var(--card); border-top: 1px solid var(--border);
      padding: 6px 8px max(10px, var(--sab)); flex-shrink: 0;
    }
    .nav-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 4px; }
    .nav-btn {
      background: none; border: none; color: var(--muted); font-family: inherit;
      display: flex; flex-direction: column; align-items: center; justify-content: center;
      padding: 5px 0; border-radius: 12px; font-size: 11px; font-weight: 700; cursor: pointer;
    }
    .nav-btn.active { color: var(--accent); }
    .nav-ico { font-size: 19px; line-height: 1.1; margin-bottom: 2px; }

    /* Layout Utilities */
    .pad { padding-left: 16px; padding-right: 16px; }
    .row { display: flex; align-items: center; }
    .between { display: flex; align-items: center; justify-content: space-between; }
    .col { display: flex; flex-direction: column; }
    .gap-1 { gap: 6px; } .gap-2 { gap: 10px; } .gap-3 { gap: 14px; }
    .flex-1 { flex: 1; min-width: 0; }
    .shrink-0 { flex-shrink: 0; }
    .truncate { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
    .center { text-align: center; }

    /* Surfaces & Controls */
    .card {
      background: var(--card); border: 1px solid var(--border);
      border-radius: 20px; padding: 14px;
    }
    .btn {
      border: none; border-radius: 14px; font-family: inherit; font-weight: 700;
      cursor: pointer; display: inline-flex; align-items: center; justify-content: center; gap: 6px;
    }
    .btn-primary { background: var(--accent); color: #fff; }
    .btn-olive { background: var(--olive); color: #fff; }
    .btn-soft { background: var(--elev); color: var(--text); border: 1px solid var(--border); }
    .btn-accent-soft { background: var(--accent-bg); color: var(--accent); border: 1px solid rgba(200,85,61,0.28); }
    .btn-ochre-soft { background: var(--ochre-bg); color: var(--ochre); border: 1px solid rgba(197,137,42,0.3); }
    .btn-olive-soft { background: var(--olive-bg); color: var(--olive); border: 1px solid rgba(63,106,79,0.28); }
    .btn-lg { width: 100%; min-height: 54px; padding: 14px; font-size: 16px; border-radius: 18px; }

    .seg {
      display: grid; background: var(--elev); padding: 4px; border-radius: 14px; gap: 4px;
      border: 1px solid var(--border);
    }
    .seg-2 { grid-template-columns: 1fr 1fr; }
    .seg-3 { grid-template-columns: 1fr 1fr 1fr; }
    .seg-btn {
      border: none; background: transparent; color: var(--muted); font-family: inherit;
      font-size: 12px; font-weight: 700; padding: 8px 6px; border-radius: 10px; cursor: pointer;
    }
    .seg-btn.active { background: var(--card); color: var(--text); box-shadow: 0 1px 4px rgba(30,25,22,0.08); }

    .pill {
      display: inline-flex; align-items: center; gap: 4px; padding: 5px 11px;
      border-radius: 999px; font-size: 11px; font-weight: 700; border: 1px solid var(--border);
      background: var(--card); color: var(--muted); cursor: pointer; white-space: nowrap;
    }
    .pill.active { background: var(--accent); color: #fff; border-color: var(--accent); }

    /* Badges */
    .badge { padding: 2px 9px; border-radius: 999px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; }
    .b-a1 { background: var(--olive-bg); color: var(--olive); }
    .b-a2 { background: var(--ochre-bg); color: var(--ochre); }
    .b-m { background: var(--masc-bg); color: var(--masc); }
    .b-f { background: var(--fem-bg); color: var(--fem); }
    .b-v { background: var(--olive-bg); color: var(--olive); }
    .b-adj { background: var(--ochre-bg); color: var(--ochre); }
    .b-phr { background: var(--elev); color: var(--muted); }

    /* Hero Banner */
    .hero {
      background: linear-gradient(135deg, #C8553D, #9E3B27); color: #FAF7F2;
      border-radius: 22px; padding: 16px; margin-bottom: 14px;
      box-shadow: 0 10px 26px rgba(200, 85, 61, 0.22);
    }
    .hero-chip {
      background: rgba(250, 247, 242, 0.18); padding: 4px 10px;
      border-radius: 10px; font-size: 12px; font-weight: 700;
    }

    /* Deck Icons & Progress */
    .deck-ico {
      width: 44px; height: 44px; border-radius: 14px; display: flex; align-items: center;
      justify-content: center; font-size: 21px; flex-shrink: 0; background: var(--elev);
      border: 1px solid var(--border);
    }
    .mini-bar { height: 4px; border-radius: 999px; background: var(--elev); overflow: hidden; margin-top: 6px; }
    .mini-fill { height: 100%; background: var(--olive); border-radius: 999px; transition: width 0.25s ease; }

    /* Study Screen */
    .study-hdr {
      padding: max(12px, var(--sat)) 12px 10px; background: var(--card);
      border-bottom: 1px solid var(--border); flex-shrink: 0;
    }
    .prog-bar { height: 4px; background: var(--elev); flex-shrink: 0; }
    .prog-fill { height: 100%; background: var(--accent); transition: width 0.25s ease; }
    .study-ftr {
      padding: 10px 14px max(12px, var(--sab)); background: var(--bg);
      border-top: 1px solid var(--border); flex-shrink: 0;
    }
    .rate-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 8px; }
    .rate-btn {
      min-height: 54px; border: none; border-radius: 16px; color: #fff; font-family: inherit;
      display: flex; flex-direction: column; align-items: center; justify-content: center; cursor: pointer;
    }
    .rate-1 { background: #C04851; }
    .rate-2 { background: #C5892A; }
    .rate-3 { background: #3F6A4F; }
    .rate-4 { background: #2B6CB0; }

    /* Info Boxes */
    .ex-box { background: var(--elev); border: 1px solid var(--border); border-radius: 16px; padding: 12px; }
    .pat-box { background: var(--ochre-bg); border: 1px solid rgba(197, 137, 42, 0.32); border-radius: 16px; padding: 12px; }
    .forms-box { background: var(--olive-bg); border: 1px solid rgba(63, 106, 79, 0.26); border-radius: 14px; padding: 9px 12px; }

    /* Scene Map */
    .map-stage {
      position: relative; border-radius: 22px; overflow: hidden;
      border: 1px solid var(--border); background: var(--card); margin: 0 auto;
    }
    .map-pin {
      position: absolute; transform: translate(-50%, -50%);
      display: flex; align-items: center; gap: 4px; border-radius: 999px;
      border: 1.5px solid var(--border); background: var(--card); color: var(--text);
      padding: 4px 8px; font-size: 10px; font-weight: 700;
      box-shadow: 0 2px 7px rgba(30,25,22,0.12); cursor: pointer; z-index: 10; max-width: 112px;
    }
    .map-pin.blind { padding: 7px; }
    .map-pin.mastered { background: var(--olive-bg); border-color: var(--olive); }
    .map-pin.learning { background: var(--ochre-bg); border-color: var(--ochre); }
    .map-pin.due { background: var(--accent-bg); border-color: var(--accent); animation: pulsePin 2s infinite; }
    .map-pin.selected { outline: 2.5px solid var(--accent); z-index: 20; transform: translate(-50%, -50%) scale(1.08); }
    .pin-dot { width: 7px; height: 7px; border-radius: 50%; flex-shrink: 0; background: var(--muted); }
    .map-pin.mastered .pin-dot { background: var(--olive); }
    .map-pin.learning .pin-dot { background: var(--ochre); }
    .map-pin.due .pin-dot { background: var(--accent); }
    @keyframes pulsePin { 0%,100%{box-shadow:0 0 0 0 rgba(200,85,61,0.35)} 50%{box-shadow:0 0 0 6px rgba(200,85,61,0)} }

    /* On-Screen Italian Keyboard */
    .kb-row { display: grid; gap: 4px; margin-bottom: 5px; }
    .kb-key {
      height: 42px; border-radius: 9px; border: 1px solid var(--border);
      background: var(--card); color: var(--text); font-family: inherit;
      font-size: 15px; font-weight: 700; display: flex; align-items: center;
      justify-content: center; cursor: pointer; padding: 0;
    }
    .kb-key.acc { background: var(--ochre-bg); color: var(--ochre); border-color: rgba(197,137,42,0.35); }

    /* Modal & Toast */
    #modal-root {
      position: fixed; inset: 0; z-index: 50; background: rgba(20, 18, 16, 0.56);
      display: flex; align-items: flex-end; justify-content: center;
      backdrop-filter: blur(3px); -webkit-backdrop-filter: blur(3px);
    }
    .sheet {
      width: 100%; max-width: 440px; max-height: 88dvh; background: var(--card);
      border-radius: 26px 26px 0 0; display: flex; flex-direction: column; overflow: hidden;
      animation: slideUp 0.22s ease-out;
    }
    @keyframes slideUp { from { transform: translateY(36px); opacity: 0.6; } to { transform: translateY(0); opacity: 1; } }
    @keyframes shake { 0%,100%{transform:translateX(0)} 25%{transform:translateX(-5px)} 75%{transform:translateX(5px)} }
    .shake { animation: shake 0.25s ease; }

    #toast {
      position: fixed; top: max(18px, var(--sat)); left: 50%; transform: translateX(-50%);
      z-index: 70; background: #1E1916; color: #FAF7F2;
      font-size: 12px; font-weight: 700; padding: 9px 16px; border-radius: 999px;
      pointer-events: none; opacity: 0; transition: opacity 0.2s ease; white-space: nowrap;
    }
    html.dark #toast { background: #F5EFE6; color: #141210; }
    #toast.show { opacity: 1; }

    input, select {
      width: 100%; padding: 11px 12px; border-radius: 12px; border: 1px solid var(--border);
      background: var(--elev); color: var(--text); font-family: inherit; font-size: 14px; outline: none;
    }
    input:focus, select:focus { border-color: var(--accent); }

    table.ref-tbl { width: 100%; border-collapse: collapse; font-size: 12px; }
    table.ref-tbl th, table.ref-tbl td { padding: 7px 6px; border-bottom: 1px solid var(--border); text-align: left; }
    table.ref-tbl th { font-size: 10px; text-transform: uppercase; color: var(--muted); }
  </style>
</head>
<body>
  <div id="app">
    <main id="screen-root"></main>
    <nav id="bottom-nav">
      <div class="nav-grid">
        <button class="nav-btn active" data-nav="decks"><span class="nav-ico">🗂️</span><span>Decks</span></button>
        <button class="nav-btn" data-nav="practice"><span class="nav-ico">✍️</span><span>Practice</span></button>
        <button class="nav-btn" data-nav="browse"><span class="nav-ico">🔍</span><span>Browse</span></button>
        <button class="nav-btn" data-nav="stats"><span class="nav-ico">📊</span><span>Stats</span></button>
      </div>
    </nav>
    <div id="modal-root" class="hidden"></div>
    <div id="toast"></div>
  </div>

  <script>
  (function() {
    "use strict";

    /* =========================================================================
     * 1. PATTERNS, ROOTS & FALSE FRIENDS DICTIONARY (18 High-Value Rules)
     * ========================================================================= */
    const PATTERNS = {
      gender_o_a: {
        title: "Classic -o / -a Gender",
        tag: "Grammar",
        desc: "Most Italian nouns ending in -o are masculine (plural -i), and nouns ending in -a are feminine (plural -e)."
      },
      article_lo: {
        title: "The 'lo' Article Rule",
        tag: "Articles",
        desc: "Use 'lo' (plural 'gli') for masculine nouns starting with s+consonant (sp, st, sc), z, gn, ps, x, or y."
      },
      article_elision: {
        title: "Vowel Elision (l')",
        tag: "Articles",
        desc: "Both 'il' and 'la' contract to l' before any vowel (a, e, i, o, u) to keep Italian speech flowing smoothly."
      },
      suffix_zione: {
        title: "Feminine -zione Suffix",
        tag: "Word Pattern",
        desc: "Nouns ending in -zione (often matching English -tion) are ALWAYS feminine and use 'la'."
      },
      double_cons: {
        title: "Double Consonants (Doppie)",
        tag: "Pronunciation",
        desc: "Hold double consonants twice as long! Pausing slightly changes meaning (e.g. nono = ninth vs nonno = grandpa)."
      },
      soft_c_g: {
        title: "Soft C & G before E / I",
        tag: "Pronunciation",
        desc: "Before e or i, C sounds like 'ch' (cibo) and G sounds like 'j' (gelato). Before a, o, u they stay hard."
      },
      hard_ch_gh: {
        title: "Hard CH & GH",
        tag: "Pronunciation",
        desc: "Adding an 'h' after c or g before e/i keeps the sound hard: 'chi' = kee, 'che' = keh, 'ghi' = gee."
      },
      gn_sound: {
        title: "The GN Sound",
        tag: "Pronunciation",
        desc: "GN is always pronounced like the 'ny' in 'canyon' or 'lasagna' (bagno = BAH-nyo)."
      },
      gl_sound: {
        title: "The GLI Sound",
        tag: "Pronunciation",
        desc: "GLI sounds like the 'lli' in 'million' (sveglia = ZVÉ-lya, famiglia = fa-MÌ-lya)."
      },
      sc_sound: {
        title: "SC before E / I = 'SH'",
        tag: "Pronunciation",
        desc: "SC before e or i sounds like 'sh' in 'shoe' (uscire = oo-SHÌ-re, pesce = PÉ-she)."
      },
      reflexive_si: {
        title: "Reflexive Verbs (-si)",
        tag: "Verbs",
        desc: "Verbs ending in -si mean doing an action to oneself. Move the pronoun before the verb: mi sveglio, ti vesti."
      },
      verb_are: {
        title: "Regular -are Verbs",
        tag: "Verbs",
        desc: "The largest Italian verb group. Present endings: -o, -i, -a, -iamo, -ate, -ano."
      },
      verb_ere: {
        title: "Regular -ere Verbs",
        tag: "Verbs",
        desc: "Second conjugation verbs. Present endings: -o, -i, -e, -iamo, -ete, -ono."
      },
      verb_ire: {
        title: "-ire Verbs (& -isc- group)",
        tag: "Verbs",
        desc: "Third conjugation verbs end in -o, -i, -e (dormire), while many like pulire/capire add -isc- (io pulisco)."
      },
      false_friend: {
        title: "False Friend Alert!",
        tag: "Watch Out",
        desc: "Looks like an English word but means something different in Italian (e.g. caldo = hot, camera = bedroom, freddo ≠ friend)."
      },
      latin_root: {
        title: "Shared Latin Root",
        tag: "Cognate",
        desc: "Easy win for English speakers! Many Italian words share Latin roots with English vocabulary."
      },
      diminutive_ino: {
        title: "Diminutive -ino / -etto",
        tag: "Word Pattern",
        desc: "Endings like -ino/-ina or -etto/-etta make things smaller or affectionate (cornetto = little horn, spazzolino = little brush)."
      },
      invariable: {
        title: "Invariable Nouns",
        tag: "Grammar",
        desc: "Nouns ending in an accented vowel (caffè, menù), foreign loanwords (computer), or shortened words (foto, cinema) do not change in plural."
      }
    };

    const SOUND_RULES = [
      { title: "Soft C (ce / ci)", sound: "like 'ch' in cheese", ex: "cena", py: "CHÉ-na", en: "dinner" },
      { title: "Hard C (ca / co / cu / che / chi)", sound: "like 'k' in key", ex: "chiavi", py: "KYÀ-vi", en: "keys" },
      { title: "Soft G (ge / gi)", sound: "like 'j' in jam", ex: "agenda", py: "a-JÈN-da", en: "schedule" },
      { title: "Hard G (ga / go / gu / ghe / ghi)", sound: "like 'g' in go", ex: "parcheggio", py: "par-KÈD-jo", en: "parking" },
      { title: "GL + i (gli)", sound: "like 'lli' in million", ex: "famiglia", py: "fa-MÌ-lya", en: "family" },
      { title: "GN", sound: "like 'ny' in canyon", ex: "bagno", py: "BÀ-nyo", en: "bathroom" },
      { title: "SC + e / i", sound: "like 'sh' in shoe", ex: "uscire", py: "oo-SHÌ-re", en: "to go out" },
      { title: "Double Consonants", sound: "hold the consonant longer", ex: "caffè", py: "kaf-FÈ", en: "coffee" },
      { title: "Z / ZZ", sound: "like 'ts' in pizza or 'dz' in zero", ex: "tazza", py: "TÀT-tsa", en: "cup" },
      { title: "Pure Vowels (a e i o u)", sound: "crisp, never glide/diphthong", ex: "mare", py: "MÀ-re", en: "sea" },
      { title: "QU", sound: "always 'kw' as in quick", ex: "quaderno", py: "kwa-DÈR-no", en: "notebook" },
      { title: "Rolled / Tapped R", sound: "light tap of tongue behind teeth", ex: "treno", py: "TRÈ-no", en: "train" }
    ];

    /* =========================================================================
     * 2. 12 DECKS & 240 EVERYDAY ITALIAN WORDS (A1-A2)
     * [id, deckId, level, english, italian, pos, stressGuide, formsNote, patternKey, exItalian, exEnglish, mapX, mapY]
     * ========================================================================= */
    const DECKS = [
      { id: "morning", ico: "☕", it: "Mattina e Caffè", en: "Morning & Caffè" },
      { id: "commute", ico: "🚆", it: "Trasporti e Strada", en: "Commuting & Transport" },
      { id: "work", ico: "💼", it: "Lavoro e Ufficio", en: "Work & Office" },
      { id: "restaurant", ico: "🍝", it: "Bar e Trattoria", en: "Bar, Trattoria & Food" },
      { id: "kitchen", ico: "🍅", it: "Supermercato e Cucina", en: "Supermarket & Kitchen" },
      { id: "fitness", ico: "🧗", it: "Palestra e Arrampicata", en: "Gym, Climbing & Fitness" },
      { id: "evening", ico: "🌙", it: "Sera e Notte", en: "Evening & Bedtime" },
      { id: "home", ico: "🏡", it: "Casa e Faccende", en: "Home & Chores" },
      { id: "shopping", ico: "🛍️", it: "Negozi e Commissioni", en: "Shops & Errands" },
      { id: "weather", ico: "🌤️", it: "Tempo e Stagioni", en: "Weather & Time" },
      { id: "health", ico: "🩺", it: "Corpo e Salute", en: "Body & Health" },
      { id: "social", ico: "🥂", it: "Amici e Tempo Libero", en: "Friends & Free Time" }
    ];

    const RAW_CARDS = [
      // 1. MORNING & CAFFE (20)
      ["m01","morning","A1","alarm clock","la sveglia","f","la ZVÉ-lya","pl. le sveglie","gl_sound","La sveglia suona alle sette.","The alarm clock rings at seven.",70,88],
      ["m02","morning","A1","to wake up","svegliarsi","v","zve-LYÀR-si","io mi sveglio · tu ti svegli · lui si sveglia","reflexive_si","Mi sveglio presto ogni mattina.","I wake up early every morning.",140,88],
      ["m03","morning","A1","bed","il letto","m","il LÈT-to","pl. i letti","double_cons","Il letto è molto comodo.","The bed is very comfortable.",95,148],
      ["m04","morning","A1","pillow","il cuscino","m","il koo-SHÌ-no","pl. i cuscini","sc_sound","Ho bisogno di un altro cuscino.","I need another pillow.",145,148],
      ["m05","morning","A1","shower","la doccia","f","la DÒT-cha","pl. le docce","soft_c_g","Faccio una doccia calda.","I take a hot shower.",270,88],
      ["m06","morning","A2","toothbrush","lo spazzolino","m","lo spat-tso-LÌ-no","pl. gli spazzolini","article_lo","Dove ho messo lo spazzolino?","Where did I put the toothbrush?",320,140],
      ["m07","morning","A2","towel","l'asciugamano","m","la-shoo-ga-MÀ-no","pl. gli asciugamani","article_elision","L'asciugamano è pulito.","The towel is clean.",245,158],
      ["m08","morning","A2","mirror","lo specchio","m","lo SPÈK-kyo","pl. gli specchi","hard_ch_gh","Mi guardo allo specchio.","I look at myself in the mirror.",315,88],
      ["m09","morning","A1","to get dressed","vestirsi","v","ve-STÌR-si","io mi vesto · tu ti vesti · lui si veste","reflexive_si","Mi vesto in cinque minuti.","I get dressed in five minutes.",65,245],
      ["m10","morning","A1","shirt","la camicia","f","la ka-MÌ-cha","pl. le camicie","soft_c_g","Indosso una camicia bianca.","I am wearing a white shirt.",65,315],
      ["m11","morning","A1","shoes","le scarpe","f","le SKÀR-pe","sg. la scarpa","gender_o_a","Queste scarpe sono nuove.","These shoes are new.",65,390],
      ["m12","morning","A1","breakfast","la colazione","f","la ko-la-TSYÒ-ne","pl. le colazioni","suffix_zione","Faccio colazione al bar.","I have breakfast at the café.",185,255],
      ["m13","morning","A1","coffee","il caffè","m","il kaf-FÈ","inv. i caffè","invariable","Prendo un caffè espresso.","I will have an espresso coffee.",295,255],
      ["m14","morning","A1","milk","il latte","m","il LÀT-te","inv. il latte","double_cons","Metto un po' di latte nel caffè.","I put a little milk in the coffee.",185,320],
      ["m15","morning","A1","croissant","il cornetto","m","il kor-NÈT-to","pl. i cornetti","diminutive_ino","Vorrei un cornetto alla crema.","I would like a cream croissant.",295,320],
      ["m16","morning","A1","cup","la tazza","f","la TÀT-tsa","pl. le tazze","double_cons","Bevo il tè in una tazza grande.","I drink tea in a big cup.",185,385],
      ["m17","morning","A1","bread","il pane","m","il PÀ-ne","pl. i pani","gender_o_a","Il pane fresco profuma tanto.","Fresh bread smells so good.",295,385],
      ["m18","morning","A2","jam","la marmellata","f","la mar-mel-LÀ-ta","pl. le marmellate","double_cons","Mangio pane e marmellata.","I eat bread and jam.",235,450],
      ["m19","morning","A1","keys","le chiavi","f","le KYÀ-vi","sg. la chiave","hard_ch_gh","Non trovo le chiavi di casa!","I cannot find the house keys!",75,475],
      ["m20","morning","A1","to leave / go out","uscire","v","oo-SHÌ-re","io esco · tu esci · lui esce","sc_sound","Esco di casa alle otto.","I leave home at eight.",165,515],

      // 2. COMMUTING & TRANSPORT (20)
      ["c01","commute","A1","car","la macchina","f","la MÀK-ki-na","pl. le macchine","hard_ch_gh","Vado al lavoro in macchina.","I go to work by car.",85,335],
      ["c02","commute","A1","to drive","guidare","v","gwee-DÀ-re","io guido · tu guidi · lui guida","verb_are","Mi piace guidare in città.","I like driving in the city.",85,390],
      ["c03","commute","A2","steering wheel","il volante","m","il vo-LÀN-te","pl. i volanti","latin_root","Tieni le mani sul volante.","Keep your hands on the steering wheel.",175,390],
      ["c04","commute","A2","traffic light","il semaforo","m","il se-MÀ-fo-ro","pl. i semafori","gender_o_a","Il semaforo è rosso, fermati!","The traffic light is red, stop!",190,235],
      ["c05","commute","A1","road / street","la strada","f","la STRÀ-da","pl. le strade","gender_o_a","Questa strada è molto lunga.","This street is very long.",190,335],
      ["c06","commute","A2","parking","il parcheggio","m","il par-KÈD-jo","pl. i parcheggi","hard_ch_gh","Cerco un parcheggio vicino.","I am looking for nearby parking.",75,485],
      ["c07","commute","A2","gasoline / fuel","la benzina","f","la ben-DZÌ-na","inv. la benzina","gender_o_a","Devo fare benzina oggi.","I need to get gas today.",185,485],
      ["c08","commute","A1","bus","l'autobus","m","LÀW-to-boos","inv. gli autobus","invariable","L'autobus arriva tra due minuti.","The bus arrives in two minutes.",295,130],
      ["c09","commute","A1","train","il treno","m","il TRÈ-no","pl. i treni","gender_o_a","Prendo il treno per Milano.","I take the train to Milan.",85,88],
      ["c10","commute","A1","subway / metro","la metropolitana","f","la me-tro-po-li-TÀ-na","pl. le metropolitane","latin_root","La metropolitana è velocissima.","The subway is very fast.",85,148],
      ["c11","commute","A1","ticket","il biglietto","m","il bee-LYÈT-to","pl. i biglietti","gl_sound","Ho comprato il biglietto online.","I bought the ticket online.",195,88],
      ["c12","commute","A1","stop / station","la fermata","f","la fer-MÀ-ta","pl. le fermate","gender_o_a","Scendo alla prossima fermata.","I get off at the next stop.",295,88],
      ["c13","commute","A1","bicycle","la bicicletta","f","la bee-chee-KLÈT-ta","pl. le biciclette","double_cons","Vado in centro in bicicletta.","I go downtown by bicycle.",295,335],
      ["c14","commute","A2","backpack","lo zaino","m","lo DZÀY-no","pl. gli zaini","article_lo","Metto il computer nello zaino.","I put the computer in the backpack.",305,400],
      ["c15","commute","A2","crosswalk","le strisce pedonali","f","le STRÌ-she pe-do-NÀ-li","sg. la striscia","sc_sound","Attraversa sulle strisce pedonali.","Cross at the crosswalk.",190,285],
      ["c16","commute","A1","traffic","il traffico","m","il TRÀF-fi-ko","inv. il traffico","double_cons","C'è molto traffico stamattina.","There is a lot of traffic this morning.",190,435],
      ["c17","commute","A1","left","a sinistra","phr","a see-NÌ-stra","opposto: a destra","latin_root","Gira a sinistra al semaforo.","Turn left at the traffic light.",75,235],
      ["c18","commute","A1","right","a destra","phr","a DÈ-stra","opposto: a sinistra","latin_root","La stazione è a destra.","The station is on the right.",305,235],
      ["c19","commute","A1","straight ahead","sempre dritto","phr","SÈM-pre DRÌT-to","invariabile","double_cons","Vai sempre dritto per cento metri.","Go straight ahead for 100 meters.",190,158],
      ["c20","commute","A1","late","in ritardo","phr","in ree-TÀR-do","opposto: in anticipo","latin_root","Scusa, sono in ritardo!","Sorry, I am late!",295,485],

      // 3. WORK & OFFICE (20)
      ["w01","work","A1","office","l'ufficio","m","loof-FÌ-cho","pl. gli uffici","article_elision","Lavoro in un ufficio in centro.","I work in a downtown office.",85,82],
      ["w02","work","A1","colleague","il collega","m","il kol-LÈ-ga","f. la collega · pl. i colleghi","double_cons","Il mio collega è molto simpatico.","My colleague is very friendly.",195,140],
      ["w03","work","A2","boss / manager","il capo","m","il KÀ-po","pl. i capi","gender_o_a","Il capo è in riunione adesso.","The boss is in a meeting now.",305,92],
      ["w04","work","A1","computer","il computer","m","il kom-PYÙ-ter","inv. i computer","invariable","Accendo il computer alle nove.","I turn on the computer at nine.",85,205],
      ["w05","work","A2","keyboard","la tastiera","f","la ta-STYÈ-ra","pl. le tastiere","gender_o_a","Questa tastiera è silenziosa.","This keyboard is quiet.",85,265],
      ["w06","work","A2","screen","lo schermo","m","lo SKÈR-mo","pl. gli schermi","article_lo","Lo schermo è molto luminoso.","The screen is very bright.",185,205],
      ["w07","work","A1","desk","la scrivania","f","la skree-va-NÌ-a","pl. le scrivanie","gender_o_a","La mia scrivania è vicino alla finestra.","My desk is near the window.",185,265],
      ["w08","work","A1","chair","la sedia","f","la SÈ-dya","pl. le sedie","gender_o_a","Questa sedia è comoda per lavorare.","This chair is comfortable for working.",85,335],
      ["w09","work","A2","meeting","la riunione","f","la ree-oo-NYÒ-ne","pl. le riunioni","suffix_zione","Abbiamo una riunione alle dieci.","We have a meeting at ten.",305,235],
      ["w10","work","A1","email","l'email","f","lee-MÈYL","inv. le email","article_elision","Devo rispondere a tre email.","I have to reply to three emails.",185,335],
      ["w11","work","A2","project","il progetto","m","il pro-JÈT-to","pl. i progetti","soft_c_g","Stiamo finendo un nuovo progetto.","We are finishing a new project.",305,305],
      ["w12","work","A2","deadline","la scadenza","f","la ska-DÈN-tsa","pl. le scadenze","gender_o_a","La scadenza è venerdì prossimo.","The deadline is next Friday.",305,375],
      ["w13","work","A2","schedule / agenda","l'agenda","f","la-JÈN-da","pl. le agende","soft_c_g","Segno tutto sulla mia agenda.","I write everything in my planner.",85,405],
      ["w14","work","A1","pen","la penna","f","la PÈN-na","pl. le penne","double_cons","Hai una penna blu?","Do you have a blue pen?",185,405],
      ["w15","work","A1","notebook","il quaderno","m","il kwa-DÈR-no","pl. i quaderni","gender_o_a","Prendo appunti sul quaderno.","I take notes in the notebook.",295,445],
      ["w16","work","A1","to work","lavorare","v","la-vo-RÀ-re","io lavoro · tu lavori · lui lavora","verb_are","Lavoro dal lunedì al venerdì.","I work from Monday to Friday.",185,82],
      ["w17","work","A2","to send","inviare","v","in-VYÀ-re","io invio · tu invii · lui invia","verb_are","Ti invio il file subito.","I will send you the file right away.",305,165],
      ["w18","work","A1","break","la pausa","f","la PÀW-za","pl. le pause","latin_root","Facciamo una pausa caffè?","Shall we take a coffee break?",85,485],
      ["w19","work","A2","busy","impegnato","adj","im-pe-NYÀ-to","impegnato / impegnata","gn_sound","Oggi sono molto impegnato.","Today I am very busy.",185,485],
      ["w20","work","A1","tired","stanco","adj","STÀN-ko","stanco / stanca · pl. stanchi","gender_o_a","Dopo il lavoro sono stanco.","After work I am tired.",295,505],

      // 4. BAR, TRATTORIA & FOOD (20)
      ["r01","restaurant","A1","menu","il menù","m","il me-NÙ","inv. i menù","invariable","Possiamo vedere il menù, per favore?","May we see the menu, please?",80,95],
      ["r02","restaurant","A1","waiter","il cameriere","m","il ka-me-RYÈ-re","f. la cameriera","gender_o_a","Il cameriere è molto gentile.","The waiter is very kind.",175,95],
      ["r03","restaurant","A1","table","il tavolo","m","il TÀ-vo-lo","pl. i tavoli","gender_o_a","Un tavolo per due, per favore.","A table for two, please.",80,165],
      ["r04","restaurant","A1","to order","ordinare","v","or-dee-NÀ-re","io ordino · tu ordini · lui ordina","verb_are","Siamo pronti per ordinare.","We are ready to order.",175,165],
      ["r05","restaurant","A2","appetizer","l'antipasto","m","lan-tee-PÀ-sto","pl. gli antipasti","article_elision","Dividiamo un antipasto misto?","Shall we share a mixed appetizer?",80,235],
      ["r06","restaurant","A1","first course","il primo","m","il PRÌ-mo","pl. i primi","gender_o_a","Come primo prendo la pasta.","For the first course I will have pasta.",80,300],
      ["r07","restaurant","A1","main course","il secondo","m","il se-KÒN-do","pl. i secondi","latin_root","Come secondo prendo il pesce.","For the main course I will have fish.",80,365],
      ["r08","restaurant","A2","side dish","il contorno","m","il kon-TÒR-no","pl. i contorni","gender_o_a","Vorrei le patate come contorno.","I would like potatoes as a side dish.",175,300],
      ["r09","restaurant","A1","dessert","il dolce","m","il DÒL-che","pl. i dolci","soft_c_g","Il tiramisù è il mio dolce preferito.","Tiramisu is my favorite dessert.",175,365],
      ["r10","restaurant","A1","still water","l'acqua naturale","f","LÀK-kwa na-too-RÀ-le","inv. l'acqua naturale","article_elision","Una bottiglia d'acqua naturale.","A bottle of still water.",295,105],
      ["r11","restaurant","A1","sparkling water","l'acqua frizzante","f","LÀK-kwa freet-TSÀN-te","inv. l'acqua frizzante","double_cons","Preferisco l'acqua frizzante.","I prefer sparkling water.",295,175],
      ["r12","restaurant","A1","red wine","il vino rosso","m","il VÌ-no RÒS-so","pl. i vini rossi","double_cons","Un calice di vino rosso della casa.","A glass of house red wine.",295,245],
      ["r13","restaurant","A1","glass","il bicchiere","m","il beek-KYÈ-re","pl. i bicchieri","hard_ch_gh","Mi porta un bicchiere pulito?","Could you bring me a clean glass?",295,315],
      ["r14","restaurant","A2","napkin","il tovagliolo","m","il to-va-LYÒ-lo","pl. i tovaglioli","gl_sound","Mi serve un altro tovagliolo.","I need another napkin.",175,235],
      ["r15","restaurant","A1","delicious","buonissimo","adj","bwo-NÌS-see-mo","buonissimo / buonissima","double_cons","Questa pasta è buonissima!","This pasta is delicious!",80,445],
      ["r16","restaurant","A2","spicy","piccante","adj","peek-KÀN-te","pl. piccanti","double_cons","Mi piace il cibo un po' piccante.","I like food a little spicy.",185,445],
      ["r17","restaurant","A2","vegetarian","vegetariano","adj","ve-je-ta-RYÀ-no","vegetariano / vegetariana","soft_c_g","Avete piatti vegetariani?","Do you have vegetarian dishes?",295,385],
      ["r18","restaurant","A1","the bill","il conto","m","il KÒN-to","pl. i conti","gender_o_a","Il conto, per favore!","The bill, please!",115,510],
      ["r19","restaurant","A1","to pay","pagare","v","pa-GÀ-re","io pago · tu paghi · lui paga","verb_are","Posso pagare con la carta?","Can I pay by card?",215,510],
      ["r20","restaurant","A2","cover charge","il coperto","m","il ko-PÈR-to","pl. i coperti","false_friend","Il coperto è due euro a persona.","The cover charge is two euros per person.",305,470],

      // 5. SUPERMARKET & KITCHEN (20)
      ["k01","kitchen","A1","supermarket","il supermercato","m","il soo-per-mer-KÀ-to","pl. i supermercati","latin_root","Vado al supermercato dopo lavoro.","I go to the supermarket after work.",70,82],
      ["k02","kitchen","A2","cart","il carrello","m","il kar-RÈL-lo","pl. i carrelli","double_cons","Prendo un carrello all'ingresso.","I grab a cart at the entrance.",70,150],
      ["k03","kitchen","A1","bag","la busta","f","la BÙ-sta","pl. le buste","gender_o_a","Ho portato la mia busta.","I brought my own bag.",70,218],
      ["k04","kitchen","A2","receipt","lo scontrino","m","lo skon-TRÌ-no","pl. gli scontrini","article_lo","Tieni sempre lo scontrino.","Always keep the receipt.",70,286],
      ["k05","kitchen","A1","fruit","la frutta","f","la FRÙT-ta","inv. la frutta","double_cons","Compro frutta fresca al mercato.","I buy fresh fruit at the market.",70,354],
      ["k06","kitchen","A1","vegetables","la verdura","f","la ver-DÙ-ra","pl. le verdure","gender_o_a","Mangio verdura tutti i giorni.","I eat vegetables every day.",70,422],
      ["k07","kitchen","A1","tomato","il pomodoro","m","il po-mo-DÒ-ro","pl. i pomodori","gender_o_a","Faccio un sugo al pomodoro.","I am making a tomato sauce.",70,490],
      ["k08","kitchen","A1","olive oil","l'olio d'oliva","m","LÒ-lyo do-LÌ-va","inv. l'olio d'oliva","article_elision","Aggiungo un filo d'olio d'oliva.","I add a drizzle of olive oil.",195,90],
      ["k09","kitchen","A1","salt","il sale","m","il SÀ-le","inv. il sale","gender_o_a","Manca un pizzico di sale.","It needs a pinch of salt.",305,90],
      ["k10","kitchen","A1","cheese","il formaggio","m","il for-MÀD-jo","pl. i formaggi","soft_c_g","Metto il formaggio sulla pasta.","I put cheese on the pasta.",195,158],
      ["k11","kitchen","A1","eggs","le uova","f","le WÒ-va","sg. l'uovo (m.)","gender_o_a","Compro sei uova fresche.","I am buying six fresh eggs.",305,158],
      ["k12","kitchen","A1","chicken","il pollo","m","il PÒL-lo","pl. i polli","double_cons","Stasera cucino il pollo al forno.","Tonight I am baking chicken.",195,226],
      ["k13","kitchen","A2","bowl","la ciotola","f","la CHÒ-to-la","pl. le ciotole","soft_c_g","Metto l'insalata nella ciotola.","I put the salad in the bowl.",305,226],
      ["k14","kitchen","A1","knife","il coltello","m","il kol-TÈL-lo","pl. i coltelli","double_cons","Questo coltello taglia benissimo.","This knife cuts really well.",195,296],
      ["k15","kitchen","A1","fork","la forchetta","f","la for-KÈT-ta","pl. le forchette","hard_ch_gh","Manca una forchetta sul tavolo.","A fork is missing on the table.",305,296],
      ["k16","kitchen","A1","spoon","il cucchiaio","m","il kook-KYÀ-yo","pl. i cucchiai","hard_ch_gh","Uso il cucchiaio per la zuppa.","I use the spoon for soup.",195,366],
      ["k17","kitchen","A1","plate","il piatto","m","il PYÀT-to","pl. i piatti","double_cons","Apparecchio con i piatti bianchi.","I set the table with white plates.",305,366],
      ["k18","kitchen","A2","pot / pan","la pentola","f","la PÈN-to-la","pl. le pentole","gender_o_a","L'acqua bolle nella pentola.","The water is boiling in the pot.",195,436],
      ["k19","kitchen","A1","to cut","tagliare","v","ta-LYÀ-re","io taglio · tu tagli · lui taglia","gl_sound","Taglio i pomodori a cubetti.","I cut the tomatoes into cubes.",305,436],
      ["k20","kitchen","A1","to cook","cucinare","v","koo-chee-NÀ-re","io cucino · tu cucini · lui cucina","soft_c_g","Mi rilassa cucinare la sera.","Cooking in the evening relaxes me.",250,505],

      // 6. GYM, CLIMBING & FITNESS (20)
      ["g01","fitness","A1","gym","la palestra","f","la pa-LÈ-stra","pl. le palestre","gender_o_a","Vado in palestra tre volte a settimana.","I go to the gym three times a week.",80,82],
      ["g02","fitness","A2","climbing","l'arrampicata","f","lar-ram-pee-KÀ-ta","inv. l'arrampicata","article_elision","Adoro l'arrampicata indoor.","I love indoor climbing.",195,82],
      ["g03","fitness","A2","wall","la parete","f","la pa-RÈ-te","pl. le pareti","gender_o_a","Questa parete è molto alta.","This wall is very tall.",85,160],
      ["g04","fitness","A2","route / path","la via","f","la VÌ-a","pl. le vie","gender_o_a","Provo questa via blu oggi.","I am trying this blue route today.",185,160],
      ["g05","fitness","A2","climbing shoes","le scarpette","f","le skar-PÈT-te","sg. la scarpetta","diminutive_ino","Metto le scarpette prima di salire.","I put on climbing shoes before climbing.",85,365],
      ["g06","fitness","A2","chalk","la magnesite","f","la ma-nye-ZÌ-te","inv. la magnesite","gn_sound","Metto un po' di magnesite sulle mani.","I put some chalk on my hands.",185,365],
      ["g07","fitness","A2","mat / pad","il materasso","m","il ma-te-RÀS-so","pl. i materassi","double_cons","Cado sempre sul materasso morbido.","I always land on the soft mat.",135,280],
      ["g08","fitness","A2","rope","la corda","f","la KÒR-da","pl. le corde","gender_o_a","Controlla sempre la corda.","Always check the rope.",305,155],
      ["g09","fitness","A1","to run","correre","v","KÒR-re-re","io corro · tu corri · p.p. corso","verb_ere","Mi piace correre al parco.","I like running in the park.",305,235],
      ["g10","fitness","A2","to train","allenarsi","v","al-le-NÀR-si","io mi alleno · tu ti alleni","reflexive_si","Mi alleno ogni martedì sera.","I train every Tuesday evening.",305,310],
      ["g11","fitness","A2","warm-up","il riscaldamento","m","il ree-skal-da-MÈN-to","pl. i riscaldamenti","gender_o_a","Faccio dieci minuti di riscaldamento.","I do ten minutes of warm-up.",85,440],
      ["g12","fitness","A2","stretching","lo stretching","m","lo STRÈ-ching","inv. lo stretching","article_lo","Alla fine faccio sempre stretching.","At the end I always do stretching.",195,440],
      ["g13","fitness","A2","muscle","il muscolo","m","il MÙ-sko-lo","pl. i muscoli","latin_root","Ho i muscoli delle braccia stanchi.","My arm muscles are tired.",85,225],
      ["g14","fitness","A1","strength","la forza","f","la FÒR-tsa","pl. le forze","gender_o_a","Serve molta forza nelle dita.","You need a lot of finger strength.",185,225],
      ["g15","fitness","A2","water bottle","la borraccia","f","la bor-RÀT-cha","pl. le borracce","double_cons","Riempio la borraccia d'acqua.","I fill up my water bottle.",305,385],
      ["g16","fitness","A2","sweat","il sudore","m","il soo-DÒ-re","inv. il sudore","latin_root","Asciugo il sudore con l'asciugamano.","I wipe off the sweat with a towel.",305,455],
      ["g17","fitness","A2","rest","il riposo","m","il ree-PÒ-zo","pl. i riposi","gender_o_a","Oggi è il mio giorno di riposo.","Today is my rest day.",85,510],
      ["g18","fitness","A1","heavy","pesante","adj","pe-ZÀN-te","pl. pesanti","gender_o_a","Questo peso è troppo pesante.","This weight is too heavy.",185,510],
      ["g19","fitness","A1","fast","veloce","adj","ve-LÒ-che","pl. veloci","soft_c_g","Corri davvero molto veloce!","You run really fast!",295,82],
      ["g20","fitness","A1","strong","forte","adj","FÒR-te","pl. forti","latin_root","Sei diventato molto forte.","You have become very strong.",295,510],

      // 7. EVENING & BEDTIME (20)
      ["e01","evening","A1","to come home","tornare a casa","v","tor-NÀ-re a KÀ-za","io torno · tu torni · p.p. tornato","verb_are","Torno a casa verso le sette.","I come home around seven.",75,85],
      ["e02","evening","A1","dinner","la cena","f","la CHÉ-na","pl. le cene","soft_c_g","La cena è pronta in tavola.","Dinner is ready on the table.",165,85],
      ["e03","evening","A1","sofa","il divano","m","il dee-VÀ-no","pl. i divani","gender_o_a","Mi rilasso sul divano dopo cena.","I relax on the sofa after dinner.",95,180],
      ["e04","evening","A1","television","la televisione","f","la te-le-vee-ZYÒ-ne","pl. le televisioni","suffix_zione","Guardo un film in televisione.","I watch a movie on television.",95,255],
      ["e05","evening","A1","book","il libro","m","il LÌ-bro","pl. i libri","gender_o_a","Leggo un libro prima di dormire.","I read a book before sleeping.",95,330],
      ["e06","evening","A1","to read","leggere","v","LÈD-je-re","io leggo · tu leggi · p.p. letto","verb_ere","Mi piace leggere romanzi.","I like reading novels.",95,405],
      ["e07","evening","A1","music","la musica","f","la MÙ-zee-ka","inv. la musica","latin_root","Ascolto musica tranquilla.","I listen to calm music.",95,480],
      ["e08","evening","A1","phone","il telefono","m","il te-LÈ-fo-no","pl. i telefoni","latin_root","Metto il telefono in modalità notte.","I put my phone on night mode.",285,115],
      ["e09","evening","A2","charger","il caricabatterie","m","il ka-ree-ka-bat-te-RÌ-e","inv. i caricabatterie","invariable","Dove è il caricabatterie?","Where is the charger?",285,180],
      ["e10","evening","A1","light / lamp","la lampada","f","la LÀM-pa-da","pl. le lampade","latin_root","Accendo la lampada sul comodino.","I turn on the bedside lamp.",285,245],
      ["e11","evening","A1","window","la finestra","f","la fee-NÈ-stra","pl. le finestre","gender_o_a","Chiudo la finestra perché fa freddo.","I close the window because it is cold.",205,245],
      ["e12","evening","A2","curtain","la tenda","f","la TÈN-da","pl. le tende","false_friend","Tiro la tenda prima di dormire.","I draw the curtain before sleeping.",205,310],
      ["e13","evening","A2","blanket","la coperta","f","la ko-PÈR-ta","pl. le coperte","gender_o_a","Questa coperta è caldissima.","This blanket is super warm.",295,355],
      ["e14","evening","A2","pajamas","il pigiama","m","il pee-JÀ-ma","pl. i pigiami","soft_c_g","Metto il pigiama dopo la doccia.","I put on pajamas after my shower.",295,420],
      ["e15","evening","A2","quiet","silenzioso","adj","see-len-TSYÒ-zo","silenzioso / silenziosa","latin_root","Di notte il quartiere è silenzioso.","At night the neighborhood is quiet.",205,380],
      ["e16","evening","A2","sleepy","assonnato","adj","as-son-NÀ-to","assonnato / assonnata","double_cons","Sono già molto assonnato.","I am already very sleepy.",205,445],
      ["e17","evening","A2","to turn off","spegnere","v","SPÈ-nye-re","io spengo · tu spegni · p.p. spento","gn_sound","Puoi spegnere la luce?","Can you turn off the light?",295,485],
      ["e18","evening","A1","dream","il sogno","m","il SÒ-nyo","pl. i sogni","gn_sound","Ho fatto un bellissimo sogno.","I had a wonderful dream.",205,510],
      ["e19","evening","A1","goodnight","buonanotte","phr","bwo-na-NÒT-te","invariabile","double_cons","Buonanotte, a domani!","Goodnight, see you tomorrow!",295,530],
      ["e20","evening","A1","to sleep","dormire","v","dor-MÌ-re","io dormo · tu dormi · lui dorme","verb_ire","Devo dormire otto ore stanotte.","I need to sleep eight hours tonight.",100,530],

      // 8. HOME & CHORES (20)
      ["h01","home","A1","apartment","l'appartamento","m","lap-par-ta-MÈN-to","pl. gli appartamenti","article_elision","Il mio appartamento è al terzo piano.","My apartment is on the third floor.",80,175],
      ["h02","home","A1","living room","il soggiorno","m","il sod-JÒR-no","pl. i soggiorni","soft_c_g","Il soggiorno è molto luminoso.","The living room is very bright.",190,235],
      ["h03","home","A1","bedroom","la camera da letto","f","la KÀ-me-ra da LÈT-to","pl. le camere da letto","false_friend","La camera da letto è silenziosa.","The bedroom is quiet.",80,310],
      ["h04","home","A1","bathroom","il bagno","m","il BÀ-nyo","pl. i bagni","gn_sound","Dov'è il bagno, per favore?","Where is the bathroom, please?",300,175],
      ["h05","home","A1","balcony","il balcone","m","il bal-KÒ-ne","pl. i balconi","latin_root","Bevo il caffè sul balcone.","I drink coffee on the balcony.",135,85],
      ["h06","home","A1","door","la porta","f","la PÒR-ta","pl. le porte","gender_o_a","Chiudi bene la porta a chiave.","Lock the door well.",300,480],
      ["h07","home","A1","stairs","le scale","f","le SKÀ-le","sg. la scala","gender_o_a","Faccio le scale invece dell'ascensore.","I take the stairs instead of the elevator.",80,480],
      ["h08","home","A2","elevator","l'ascensore","m","la-shen-SÒ-re","pl. gli ascensori","sc_sound","L'ascensore è occupato adesso.","The elevator is busy right now.",185,480],
      ["h09","home","A2","washing machine","la lavatrice","f","la la-va-TRÌ-che","pl. le lavatrici","soft_c_g","Accendo la lavatrice nel weekend.","I run the washing machine on weekends.",300,245],
      ["h10","home","A2","laundry","il bucato","m","il boo-KÀ-to","inv. il bucato","gender_o_a","Devo stendere il bucato sul balcone.","I need to hang the laundry on the balcony.",245,85],
      ["h11","home","A2","detergent","il detersivo","m","il de-ter-SÌ-vo","pl. i detersivi","latin_root","È finito il detersivo per i piatti.","We are out of dish detergent.",300,310],
      ["h12","home","A2","vacuum cleaner","l'aspirapolvere","m","la-spee-ra-PÒL-ve-re","inv. gli aspirapolvere","article_elision","Passo l'aspirapolvere in soggiorno.","I vacuum the living room.",190,310],
      ["h13","home","A2","broom","la scopa","f","la SKÒ-pa","pl. le scope","gender_o_a","Dove hai messo la scopa?","Where did you put the broom?",80,380],
      ["h14","home","A2","trash","la spazzatura","f","la spat-tsa-TÙ-ra","inv. la spazzatura","double_cons","Stasera porto fuori la spazzatura.","Tonight I am taking out the trash.",80,530],
      ["h15","home","A1","to clean","pulire","v","poo-LÌ-re","io pulisco · tu pulisci · lui pulisce","verb_ire","Pulisco la cucina dopo cena.","I clean the kitchen after dinner.",190,380],
      ["h16","home","A1","to wash","lavare","v","la-VÀ-re","io lavo · tu lavi · lui lava","verb_are","Devo lavare i piatti.","I have to wash the dishes.",300,380],
      ["h17","home","A2","tidy","ordinato","adj","or-dee-NÀ-to","ordinato / ordinata","gender_o_a","Mi piace avere la casa ordinata.","I like having a tidy home.",80,245],
      ["h18","home","A1","dirty","sporco","adj","SPÒR-ko","sporco / sporca · pl. sporchi","gender_o_a","Il pavimento è un po' sporco.","The floor is a bit dirty.",190,175],
      ["h19","home","A2","rent","l'affitto","m","laf-FÌT-to","pl. gli affitti","double_cons","Pago l'affitto all'inizio del mese.","I pay rent at the start of the month.",185,530],
      ["h20","home","A2","neighbor","il vicino","m","il vee-CHÌ-no","f. la vicina","soft_c_g","Il mio vicino è molto silenzioso.","My neighbor is very quiet.",300,530],

      // 9. SHOPS & ERRANDS (20)
      ["s01","shopping","A1","shop / store","il negozio","m","il ne-GÒ-tsyo","pl. i negozi","gender_o_a","Questo negozio apre alle nove.","This shop opens at nine.",80,95],
      ["s02","shopping","A2","bakery","il panificio","m","il pa-nee-FÌ-cho","pl. i panifici","soft_c_g","Compro la focaccia al panificio.","I buy focaccia at the bakery.",80,165],
      ["s03","shopping","A1","pharmacy","la farmacia","f","la far-ma-CHÌ-a","pl. le farmacie","soft_c_g","C'è una farmacia aperta vicino?","Is there an open pharmacy nearby?",80,235],
      ["s04","shopping","A1","bank","la banca","f","la BÀN-ka","pl. le banche","latin_root","Vado in banca a prelevare.","I am going to the bank to withdraw cash.",295,95],
      ["s05","shopping","A1","post office","la posta","f","la PÒ-sta","pl. le poste","latin_root","Devo spedire una lettera alla posta.","I need to mail a letter at the post office.",295,165],
      ["s06","shopping","A1","price","il prezzo","m","il PRÈT-tso","pl. i prezzi","double_cons","Qual è il prezzo di questa giacca?","What is the price of this jacket?",185,95],
      ["s07","shopping","A2","discount","lo sconto","m","lo SKÒN-to","pl. gli sconti","article_lo","C'è uno sconto del venti per cento.","There is a twenty percent discount.",185,165],
      ["s08","shopping","A2","cash","i contanti","m","ee kon-TÀN-tee","usato al plurale","gender_o_a","Preferisco pagare in contanti.","I prefer to pay in cash.",185,435],
      ["s09","shopping","A1","credit card","la carta di credito","f","la KÀR-ta dee KRÈ-dee-to","pl. le carte di credito","latin_root","Accettate la carta di credito?","Do you accept credit cards?",295,435],
      ["s10","shopping","A2","wallet","il portafoglio","m","il por-ta-FÒ-lyo","pl. i portafogli","gl_sound","Ho lasciato il portafoglio nello zaino.","I left my wallet in the backpack.",295,500],
      ["s11","shopping","A2","size","la taglia","f","la TÀ-lya","pl. le taglie","gl_sound","Avete una taglia più grande?","Do you have a larger size?",80,315],
      ["s12","shopping","A1","to try on","provare","v","pro-VÀ-re","io provo · tu provi · lui prova","verb_are","Posso provare questi pantaloni?","Can I try on these pants?",80,385],
      ["s13","shopping","A1","to buy","comprare","v","kom-PRÀ-re","io compro · tu compri · lui compra","verb_are","Voglio comprare un regalo.","I want to buy a gift.",185,245],
      ["s14","shopping","A1","to look for","cercare","v","cher-KÀ-re","io cerco · tu cerchi · lui cerca","soft_c_g","Cerco un paio di scarpe comode.","I am looking for comfortable shoes.",185,315],
      ["s15","shopping","A1","open","aperto","adj","a-PÈR-to","aperto / aperta","gender_o_a","Il negozio è aperto fino alle otto.","The shop is open until eight.",80,455],
      ["s16","shopping","A1","closed","chiuso","adj","KYÙ-zo","chiuso / chiusa","hard_ch_gh","La domenica molti negozi sono chiusi.","On Sundays many shops are closed.",80,515],
      ["s17","shopping","A1","expensive","caro","adj","KÀ-ro","caro / cara","gender_o_a","Questo ristorante è un po' caro.","This restaurant is a bit expensive.",185,375],
      ["s18","shopping","A2","cheap","economico","adj","e-ko-NÒ-mee-ko","economico / economica","latin_root","Ho trovato un albergo economico.","I found an affordable hotel.",185,500],
      ["s19","shopping","A2","package","il pacco","m","il PÀK-ko","pl. i pacchi","double_cons","Devo ritirare un pacco oggi.","I have to pick up a package today.",295,245],
      ["s20","shopping","A2","line / queue","la fila","f","la FÌ-la","pl. le file","gender_o_a","C'è una lunga fila alla cassa.","There is a long line at the checkout.",295,335],

      // 10. WEATHER & TIME (20)
      ["t01","weather","A1","sun","il sole","m","il SÒ-le","inv. il sole","latin_root","Oggi c'è un bel sole!","Today there is lovely sunshine!",80,88],
      ["t02","weather","A1","rain","la pioggia","f","la PYÒD-ja","pl. le piogge","soft_c_g","Non mi piace camminare sotto la pioggia.","I do not like walking in the rain.",295,88],
      ["t03","weather","A1","cloud","la nuvola","f","la NÙ-vo-la","pl. le nuvole","gender_o_a","Ci sono molte nuvole nel cielo.","There are many clouds in the sky.",185,88],
      ["t04","weather","A1","wind","il vento","m","il VÈN-to","pl. i venti","latin_root","Oggi tira un vento forte.","A strong wind is blowing today.",185,155],
      ["t05","weather","A1","snow","la neve","f","la NÉ-ve","inv. la neve","gender_o_a","In montagna c'è già la neve.","There is already snow in the mountains.",295,155],
      ["t06","weather","A1","umbrella","l'ombrello","m","lom-BRÈL-lo","pl. gli ombrelli","article_elision","Prendi l'ombrello, sta per piovere.","Take the umbrella, it is about to rain.",295,225],
      ["t07","weather","A1","hot / warm","caldo","adj","KÀL-do","caldo / calda","false_friend","Ad agosto fa molto caldo.","In August it is very hot.",80,155],
      ["t08","weather","A1","cold","freddo","adj","FRÈD-do","freddo / fredda","double_cons","Stamattina fa davvero freddo.","This morning it is really cold.",80,225],
      ["t09","weather","A2","humid","umido","adj","Ù-mee-do","umido / umida","latin_root","L'aria è molto umida stasera.","The air is very humid tonight.",185,225],
      ["t10","weather","A1","spring","la primavera","f","la pree-ma-VÈ-ra","pl. le primavere","gender_o_a","In primavera fioriscono gli alberi.","In spring the trees blossom.",75,305],
      ["t11","weather","A1","summer","l'estate","f","le-STÀ-te","pl. le estati","article_elision","D'estate vado sempre al mare.","In summer I always go to the sea.",155,305],
      ["t12","weather","A1","autumn","l'autunno","m","law-TÙN-no","pl. gli autunni","double_cons","In autunno cadono le foglie.","In autumn the leaves fall.",235,305],
      ["t13","weather","A1","winter","l'inverno","m","leen-VÈR-no","pl. gli inverni","article_elision","L'inverno quest'anno è mite.","Winter this year is mild.",310,305],
      ["t14","weather","A1","today","oggi","phr","ÒD-jee","invariabile","double_cons","Cosa fai oggi pomeriggio?","What are you doing this afternoon?",190,395],
      ["t15","weather","A1","tomorrow","domani","phr","do-MÀ-nee","invariabile","gender_o_a","Ci vediamo domani mattina.","See you tomorrow morning.",300,395],
      ["t16","weather","A1","yesterday","ieri","phr","YÈ-ree","invariabile","gender_o_a","Ieri sono andato al cinema.","Yesterday I went to the cinema.",80,395],
      ["t17","weather","A1","morning","la mattina","f","la mat-TÌ-na","pl. le mattine","double_cons","Studio italiano ogni mattina.","I study Italian every morning.",80,470],
      ["t18","weather","A1","afternoon","il pomeriggio","m","il po-me-RÌD-jo","pl. i pomeriggi","soft_c_g","Nel pomeriggio vado in palestra.","In the afternoon I go to the gym.",190,470],
      ["t19","weather","A1","evening","la sera","f","la SÉ-ra","pl. le sere","gender_o_a","La sera cucino sempre a casa.","In the evening I always cook at home.",300,470],
      ["t20","weather","A1","weekend","il fine settimana","m","il FÌ-ne set-tee-MÀ-na","inv. i fine settimana","double_cons","Buon fine settimana!","Have a great weekend!",190,525],

      // 11. BODY & HEALTH (20)
      ["b01","health","A1","head","la testa","f","la TÈ-sta","pl. le teste","gender_o_a","Oggi ho un po' di mal di testa.","Today I have a bit of a headache.",115,82],
      ["b02","health","A1","eye","l'occhio","m","LÒK-kyo","pl. gli occhi","hard_ch_gh","Mi brucia un occhio.","One of my eyes is stinging.",65,135],
      ["b03","health","A1","ear","l'orecchio","m","lo-RÈK-kyo","pl. le orecchie","hard_ch_gh","Ho mal d'orecchio dopo il volo.","I have an earache after the flight.",165,135],
      ["b04","health","A1","mouth","la bocca","f","la BÒK-ka","pl. le bocche","double_cons","Apri la bocca, dice il medico.","Open your mouth, says the doctor.",65,190],
      ["b05","health","A1","tooth","il dente","m","il DÈN-te","pl. i denti","latin_root","Devo andare dal dentista per un dente.","I need to see the dentist for a tooth.",165,190],
      ["b06","health","A1","neck","il collo","m","il KÒL-lo","pl. i colli","double_cons","Ho dormito male e mi fa male il collo.","I slept badly and my neck hurts.",115,240],
      ["b07","health","A2","shoulder","la spalla","f","la SPÀL-la","pl. le spalle","double_cons","Ho una spalla indolenzita.","I have a sore shoulder.",65,295],
      ["b08","health","A2","back","la schiena","f","la SKYÈ-na","pl. le schiene","hard_ch_gh","Stare seduti fa male alla schiena.","Sitting hurts the back.",165,295],
      ["b09","health","A1","arm","il braccio","m","il BRÀT-cho","pl. le braccia","double_cons","Mi sono fatto male al braccio.","I hurt my arm.",60,355],
      ["b10","health","A1","hand","la mano","f","la MÀ-no","pl. le mani","gender_o_a","Lava bene le mani prima di mangiare.","Wash your hands well before eating.",60,415],
      ["b11","health","A2","finger","il dito","m","il DÌ-to","pl. le dita","gender_o_a","Mi sono tagliato un dito in cucina.","I cut a finger in the kitchen.",60,475],
      ["b12","health","A2","knee","il ginocchio","m","il jee-NÒK-kyo","pl. le ginocchia","hard_ch_gh","Dopo la corsa mi fa male il ginocchio.","After running my knee hurts.",160,440],
      ["b13","health","A1","foot","il piede","m","il PYÈ-de","pl. i piedi","gender_o_a","Ho camminato tanto e ho male ai piedi.","I walked a lot and my feet hurt.",160,515],
      ["b14","health","A1","heart","il cuore","m","il KWÒ-re","pl. i cuori","gender_o_a","Il cuore batte forte quando corro.","My heart beats fast when I run.",160,355],
      ["b15","health","A1","stomach","lo stomaco","m","lo STÒ-ma-ko","pl. gli stomaci","article_lo","Ho mal di stomaco oggi.","I have a stomachache today.",115,395],
      ["b16","health","A2","pain / ache","il dolore","m","il do-LÒ-re","pl. i dolori","latin_root","Il dolore è passato finalmente.","The pain has finally gone away.",295,120],
      ["b17","health","A1","fever","la febbre","f","la FÈB-bre","inv. la febbre","double_cons","Credo di avere la febbre.","I think I have a fever.",295,205],
      ["b18","health","A1","medicine","la medicina","f","la me-dee-CHÌ-na","pl. le medicine","soft_c_g","Prendo la medicina dopo i pasti.","I take the medicine after meals.",295,295],
      ["b19","health","A1","doctor","il medico","m","il MÈ-dee-ko","pl. i medici","latin_root","Ho prenotato una visita dal medico.","I booked an appointment with the doctor.",295,385],
      ["b20","health","A1","healthy","sano","adj","SÀ-no","sano / sana","latin_root","Cerco di mangiare cibo sano.","I try to eat healthy food.",295,480],

      // 12. FRIENDS & FREE TIME (20)
      ["l01","social","A1","friend","l'amico","m","la-MÌ-ko","f. l'amica · pl. gli amici","article_elision","Esco a cena con un amico.","I am going out to dinner with a friend.",80,90],
      ["l02","social","A1","girlfriend / partner","la ragazza","f","la ra-GÀT-tsa","m. il ragazzo","double_cons","La mia ragazza parla bene italiano.","My girlfriend speaks Italian well.",185,90],
      ["l03","social","A1","family","la famiglia","f","la fa-MÌ-lya","pl. le famiglie","gl_sound","La domenica pranzo con la famiglia.","On Sunday I have lunch with family.",80,158],
      ["l04","social","A1","party","la festa","f","la FÈ-sta","pl. le feste","latin_root","Sabato sera c'è una festa.","Saturday night there is a party.",185,158],
      ["l05","social","A1","aperitivo","l'aperitivo","m","la-pe-ree-TÌ-vo","pl. gli aperitivi","article_elision","Facciamo un aperitivo alle sette?","Shall we have an aperitivo at seven?",80,226],
      ["l06","social","A1","cinema","il cinema","m","il CHÌ-ne-ma","inv. i cinema","invariable","Andiamo al cinema stasera?","Shall we go to the cinema tonight?",185,226],
      ["l07","social","A1","museum","il museo","m","il moo-ZÈ-o","pl. i musei","latin_root","Domani visitiamo un museo.","Tomorrow we are visiting a museum.",80,294],
      ["l08","social","A1","park","il parco","m","il PÀR-ko","pl. i parchi","latin_root","Leggo un libro al parco.","I read a book in the park.",185,294],
      ["l09","social","A1","mountain","la montagna","f","la mon-TÀ-nya","pl. le montagne","gn_sound","Adoro fare escursioni in montagna.","I love hiking in the mountains.",300,105],
      ["l10","social","A1","sea / beach","il mare","m","il MÀ-re","pl. i mari","gender_o_a","Andiamo al mare questo weekend.","Let us go to the beach this weekend.",300,180],
      ["l11","social","A1","trip / travel","il viaggio","m","il VYÀD-jo","pl. i viaggi","soft_c_g","Sto organizzando un viaggio in Italia.","I am planning a trip to Italy.",300,255],
      ["l12","social","A1","photo","la foto","f","la FÒ-to","inv. le foto","invariable","Facciamo una foto insieme!","Let us take a photo together!",300,330],
      ["l13","social","A2","to meet up","incontrarsi","v","in-kon-TRÀR-si","ci incontriamo · vi incontrate","reflexive_si","Ci incontriamo in piazza alle sei.","We are meeting in the piazza at six.",80,370],
      ["l14","social","A2","to chat","chiacchierare","v","kyak-kye-RÀ-re","io chiacchiero · tu chiacchieri","hard_ch_gh","Mi piace chiacchierare davanti a un caffè.","I like chatting over a coffee.",185,370],
      ["l15","social","A1","to laugh","ridere","v","RÌ-de-re","io rido · tu ridi · p.p. riso","verb_ere","Con loro rido sempre tantissimo.","With them I always laugh so much.",80,440],
      ["l16","social","A2","to invite","invitare","v","in-vee-TÀ-re","io invito · tu inviti · lui invita","verb_are","Ti voglio invitare a cena.","I want to invite you to dinner.",185,440],
      ["l17","social","A1","fun / funny","divertente","adj","dee-ver-TÈN-te","pl. divertenti","gender_o_a","Questo film è molto divertente.","This movie is very funny.",300,405],
      ["l18","social","A1","interesting","interessante","adj","in-te-res-SÀN-te","pl. interessanti","double_cons","È un libro davvero interessante.","It is a really interesting book.",300,470],
      ["l19","social","A1","together","insieme","phr","in-SYÈ-me","invariabile","gender_o_a","Studiamo italiano insieme.","We study Italian together.",110,518],
      ["l20","social","A1","see you soon","a presto","phr","a PRÈ-sto","invariabile","latin_root","Grazie di tutto, a presto!","Thanks for everything, see you soon!",255,522]
    ];

    const BASE_CARDS = RAW_CARDS.map(r => ({
      id: r[0], deck: r[1], lvl: r[2], en: r[3], it: r[4], pos: r[5],
      stress: r[6], forms: r[7], pat: r[8], exIt: r[9], exEn: r[10],
      mapX: r[11], mapY: r[12]
    }));

    /* =========================================================================
     * 3. STATE, STORAGE & HELPERS
     * ========================================================================= */
    const STORAGE_KEY = "italia_anki_v1";
    const DEFAULT_STATE = {
      theme: "light",
      levelFilter: "ALL",
      showStress: true,
      srs: {},
      customCards: [],
      practice: { artOk: 0, artTot: 0, artStreak: 0, spOk: 0, spTot: 0, earOk: 0, earTot: 0 },
      stats: { streak: 0, lastStudyDate: null, todayDate: null, todayCount: 0, totalReviews: 0 }
    };

    function cloneDefault() { return JSON.parse(JSON.stringify(DEFAULT_STATE)); }

    function loadState() {
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        if (raw) {
          const p = JSON.parse(raw);
          if (p && typeof p === "object") {
            const b = cloneDefault();
            return {
              ...b, ...p,
              practice: { ...b.practice, ...(p.practice || {}) },
              stats: { ...b.stats, ...(p.stats || {}) },
              customCards: Array.isArray(p.customCards) ? p.customCards : []
            };
          }
        }
      } catch (e) {}
      return cloneDefault();
    }

    let state = loadState();
    let currentTab = "decks";
    let deckViewMode = "cards"; // "cards" | "map"
    let mapState = { deckId: "morning", filter: "all", cue: "en", zoom: 1, selectedId: null, revealed: false };
    let studySession = null;
    let browseSub = "words"; // "words" | "patterns"
    let browseQuery = "";
    let browseDeck = "ALL";
    let guideState = { tab: "rules", card: null };
    let pracState = {
      mode: "articles", // "articles" | "spell" | "ear"
      artCard: null, artRes: null,
      spCard: null, spInput: "", spHint: false, spRes: null, spShake: false,
      earCard: null, earOpts: [], earRes: null
    };

    function saveState() {
      try { localStorage.setItem(STORAGE_KEY, JSON.stringify(state)); } catch (e) {}
    }

    if (navigator.storage && navigator.storage.persist) {
      navigator.storage.persist().catch(function(){});
    }

    function getAllCards() { return BASE_CARDS.concat(state.customCards || []); }
    function getTodayStr() {
      const d = new Date();
      return d.getFullYear() + "-" + String(d.getMonth() + 1).padStart(2, "0") + "-" + String(d.getDate()).padStart(2, "0");
    }

    function applyTheme() {
      const dark = state.theme === "dark";
      document.documentElement.classList.toggle("dark", dark);
      const m = document.getElementById("theme-color-meta");
      if (m) m.setAttribute("content", dark ? "#141210" : "#FAF7F2");
    }

    function showToast(msg) {
      const el = document.getElementById("toast");
      if (!el) return;
      el.textContent = msg;
      el.classList.add("show");
      clearTimeout(el._t);
      el._t = setTimeout(() => el.classList.remove("show"), 2000);
    }

    function escHtml(s) {
      return String(s || "").replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/"/g,"&quot;");
    }

    function posLabel(pos) {
      if (pos === "m") return { txt: "masculine", cls: "b-m" };
      if (pos === "f") return { txt: "feminine", cls: "b-f" };
      if (pos === "v") return { txt: "verb", cls: "b-v" };
      if (pos === "adj") return { txt: "adjective", cls: "b-adj" };
      return { txt: "phrase", cls: "b-phr" };
    }

    function splitArticle(it) {
      const m = String(it || "").match(/^(l'|il |lo |la |i |gli |le )(.+)$/i);
      if (m) return { art: m[1], noun: m[2] };
      return { art: "", noun: String(it || "") };
    }

    function formatItalianWithArticle(it, pos) {
      const sp = splitArticle(it);
      if (!sp.art) return escHtml(it);
      const col = pos === "f" ? "var(--fem)" : "var(--masc)";
      return `<span style="color:${col};font-weight:700;">${escHtml(sp.art)}</span>${escHtml(sp.noun)}`;
    }

    /* =========================================================================
     * 4. SPEECH SYNTHESIS (it-IT)
     * ========================================================================= */
    let itVoice = null;
    function loadVoices() {
      if (!("speechSynthesis" in window)) return;
      const vs = window.speechSynthesis.getVoices() || [];
      itVoice = vs.find(v => v.lang === "it-IT" || v.lang === "it_IT")
        || vs.find(v => (v.lang || "").toLowerCase().startsWith("it"))
        || null;
    }
    if ("speechSynthesis" in window) {
      loadVoices();
      window.speechSynthesis.onvoiceschanged = loadVoices;
    }

    function speakIT(text, rate) {
      if (!text || !("speechSynthesis" in window)) return;
      try {
        window.speechSynthesis.cancel();
        const u = new SpeechSynthesisUtterance(text);
        u.lang = "it-IT";
        if (itVoice) u.voice = itVoice;
        u.rate = rate || 0.94;
        window.speechSynthesis.speak(u);
      } catch (e) {}
    }

    /* =========================================================================
     * 5. SM-2 SPACED REPETITION
     * ========================================================================= */
    function getSRS(id) {
      return state.srs[id] || { reps: 0, interval: 0, ease: 2.5, due: 0, status: "new" };
    }

    function previewInterval(id, q) {
      const s = getSRS(id);
      if (q === 1) return "<1m";
      if (q === 2) return (s.reps === 0 ? "10m" : Math.max(1, Math.round(s.interval * 1.2)) + "d");
      if (q === 3) {
        if (s.reps === 0) return "1d";
        if (s.reps === 1) return "6d";
        return Math.max(2, Math.round(s.interval * s.ease)) + "d";
      }
      if (s.reps === 0) return "4d";
      if (s.reps === 1) return "8d";
      return Math.max(4, Math.round(s.interval * s.ease * 1.3)) + "d";
    }

    function rateCard(id, q) {
      const s = Object.assign({}, getSRS(id));
      const now = Date.now(), DAY = 86400000;
      if (q === 1) {
        s.reps = 0; s.interval = 0; s.ease = Math.max(1.3, s.ease - 0.2);
        s.status = "learning"; s.due = now;
      } else {
        if (q === 2) {
          s.interval = s.reps === 0 ? 1 : Math.max(1, Math.round(s.interval * 1.2));
          s.ease = Math.max(1.3, s.ease - 0.15); s.reps = Math.max(1, s.reps);
        } else if (q === 3) {
          if (s.reps === 0) s.interval = 1;
          else if (s.reps === 1) s.interval = 6;
          else s.interval = Math.max(2, Math.round(s.interval * s.ease));
          s.reps += 1;
        } else {
          if (s.reps === 0) s.interval = 4;
          else if (s.reps === 1) s.interval = 8;
          else s.interval = Math.max(4, Math.round(s.interval * s.ease * 1.3));
          s.ease = Math.min(3.0, s.ease + 0.15); s.reps += 1;
        }
        s.status = s.interval >= 6 ? "mastered" : "learning";
        s.due = now + s.interval * DAY;
      }
      state.srs[id] = s;

      const today = getTodayStr();
      if (state.stats.todayDate !== today) {
        const y = new Date(Date.now() - DAY);
        const yStr = y.getFullYear() + "-" + String(y.getMonth() + 1).padStart(2, "0") + "-" + String(y.getDate()).padStart(2, "0");
        state.stats.streak = (state.stats.lastStudyDate === yStr) ? state.stats.streak + 1 : 1;
        state.stats.todayDate = today;
        state.stats.todayCount = 0;
      }
      state.stats.todayCount += 1;
      state.stats.totalReviews += 1;
      state.stats.lastStudyDate = today;
      saveState();
    }

    function getDeckCounts(deckId) {
      const now = Date.now();
      const cards = getAllCards().filter(c =>
        (deckId === "ALL" || c.deck === deckId) &&
        (state.levelFilter === "ALL" || c.lvl === state.levelFilter)
      );
      let newC = 0, learnC = 0, dueC = 0, mastC = 0;
      for (const c of cards) {
        const s = state.srs[c.id];
        if (!s || s.status === "new") newC++;
        else if (s.due <= now) dueC++;
        else if (s.status === "mastered") mastC++;
        else learnC++;
      }
      return { total: cards.length, newC, learnC, dueC, mastC };
    }

    /* =========================================================================
     * 6. ROUTER
     * ========================================================================= */
    function render() {
      const nav = document.getElementById("bottom-nav");
      const root = document.getElementById("screen-root");
      if (!nav || !root) return;

      if (studySession) {
        nav.classList.add("hidden");
        renderStudy(root);
        return;
      }

      nav.classList.remove("hidden");
      document.querySelectorAll(".nav-btn").forEach(b => {
        b.classList.toggle("active", b.dataset.nav === currentTab);
      });

      if (currentTab === "decks") {
        if (deckViewMode === "map") renderMap(root);
        else renderDecks(root);
      } else if (currentTab === "practice") {
        renderPractice(root);
      } else if (currentTab === "browse") {
        renderBrowse(root);
      } else {
        renderStats(root);
      }
    }

    /* =========================================================================
     * 7. DECKS DASHBOARD
     * ========================================================================= */
    function renderDecks(root) {
      const g = getDeckCounts("ALL");
      const todayCount = state.stats.todayDate === getTodayStr() ? state.stats.todayCount : 0;

      root.innerHTML = `
        <div class="view-scroll no-sb pad safe-top" style="padding-bottom:20px;">
          <div class="between" style="margin-bottom:12px;">
            <div>
              <div style="font-size:22px;font-weight:800;letter-spacing:-0.02em;">Italia Anki <span class="serif" style="color:var(--accent);font-size:17px;font-style:italic;">Quotidiano</span></div>
              <div style="font-size:11px;color:var(--muted);font-weight:600;">A1–A2 Everyday Italian · ${g.total} words</div>
            </div>
            <div class="row gap-1">
              <button id="btn-guide-home" class="btn btn-accent-soft tap" style="padding:8px 11px;font-size:12px;border-radius:999px;">Pronuncia ?</button>
              <button id="btn-theme" class="btn btn-soft tap" style="width:38px;height:38px;border-radius:50%;font-size:16px;">${state.theme === "dark" ? "☀️" : "🌙"}</button>
            </div>
          </div>

          <div class="seg seg-2" style="margin-bottom:12px;">
            <button class="seg-btn active">🗂️ Cards</button>
            <button id="go-map-mode" class="seg-btn">🗺️ Scene Map</button>
          </div>

          <div class="hero">
            <div class="between" style="margin-bottom:12px;">
              <div class="row gap-1">
                <span class="hero-chip">🔥 ${state.stats.streak}d Streak</span>
                <span class="hero-chip">✓ ${todayCount} Today</span>
              </div>
              <span style="font-size:12px;font-weight:700;opacity:0.95;">${g.dueC + g.newC} due/new</span>
            </div>
            <button id="btn-quick-study" class="btn tap" style="width:100%;padding:12px;background:#FAF7F2;color:#C8553D;font-size:14px;border-radius:14px;font-weight:800;">▶ Study All Due &amp; New</button>
          </div>

          <div class="between" style="margin-bottom:10px;">
            <span style="font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:0.06em;color:var(--muted);">12 Daily-Life Decks</span>
            <div class="seg seg-3" style="width:144px;padding:3px;">
              ${["ALL","A1","A2"].map(l => `<button data-lvl="${l}" class="lvl-btn seg-btn ${state.levelFilter === l ? "active" : ""}" style="padding:4px 0;font-size:11px;">${l === "ALL" ? "All" : l}</button>`).join("")}
            </div>
          </div>

          <div class="col gap-2">
            ${DECKS.map(d => {
              const c = getDeckCounts(d.id);
              const pct = c.total > 0 ? Math.round((c.mastC / c.total) * 100) : 0;
              return `
                <div class="card row gap-2" style="padding:11px 12px;">
                  <button data-deck="${d.id}" class="deck-open tap row gap-2 flex-1" style="background:none;border:none;color:inherit;text-align:left;padding:0;font-family:inherit;">
                    <div class="deck-ico">${d.ico}</div>
                    <div class="flex-1">
                      <div class="between gap-1">
                        <span class="truncate" style="font-size:14px;font-weight:800;">${d.en}</span>
                        <span class="serif shrink-0" style="font-size:11px;color:var(--muted);font-style:italic;">${d.it}</span>
                      </div>
                      <div class="row gap-2" style="margin-top:4px;font-size:11px;font-weight:700;">
                        <span style="color:var(--masc);">${c.newC} New</span>
                        <span style="color:var(--ochre);">${c.learnC} Learn</span>
                        <span style="color:var(--olive);">${c.dueC} Due</span>
                      </div>
                      <div class="mini-bar"><div class="mini-fill" style="width:${pct}%;"></div></div>
                    </div>
                  </button>
                  <button data-mdeck="${d.id}" class="deck-map-open btn btn-soft tap shrink-0" style="width:38px;height:38px;border-radius:12px;font-size:16px;" title="Scene Map">🗺️</button>
                </div>
              `;
            }).join("")}
          </div>
        </div>
      `;

      const bG = root.querySelector("#btn-guide-home");
      if (bG) bG.onclick = () => openGuide("rules", null);
      const bT = root.querySelector("#btn-theme");
      if (bT) bT.onclick = () => { state.theme = state.theme === "dark" ? "light" : "dark"; saveState(); applyTheme(); render(); };
      const bM = root.querySelector("#go-map-mode");
      if (bM) bM.onclick = () => { deckViewMode = "map"; render(); };
      const bQ = root.querySelector("#btn-quick-study");
      if (bQ) bQ.onclick = () => startStudy("ALL");

      root.querySelectorAll(".lvl-btn").forEach(b => { b.onclick = () => { state.levelFilter = b.dataset.lvl; saveState(); render(); }; });
      root.querySelectorAll(".deck-open").forEach(b => { b.onclick = () => startStudy(b.dataset.deck); });
      root.querySelectorAll(".deck-map-open").forEach(b => {
        b.onclick = () => { mapState.deckId = b.dataset.mdeck; mapState.selectedId = null; deckViewMode = "map"; render(); };
      });
    }

    /* =========================================================================
     * 8. STUDY VIEW (ANKI SM-2)
     * ========================================================================= */
    function startStudy(deckId) {
      const now = Date.now();
      const pool = getAllCards().filter(c =>
        (deckId === "ALL" || c.deck === deckId) &&
        (state.levelFilter === "ALL" || c.lvl === state.levelFilter)
      );
      const due = pool.filter(c => state.srs[c.id] && state.srs[c.id].due <= now);
      const fresh = pool.filter(c => !state.srs[c.id] || state.srs[c.id].status === "new");
      let queue = due.concat(fresh.slice(0, 20));
      if (queue.length === 0) {
        queue = pool.slice().sort(() => Math.random() - 0.5).slice(0, 20);
        if (queue.length === 0) { showToast("No cards match filter"); return; }
        showToast("All caught up! Practice review set.");
      }
      studySession = { deckId, queue, index: 0, revealed: false };
      render();
    }

    function highlightWordInSentence(sentence, itWord) {
      const sp = splitArticle(itWord);
      const core = sp.noun.split(" ")[0];
      if (!core || core.length < 2) return escHtml(sentence);
      const stem = core.length > 4 ? core.slice(0, -1) : core;
      const esc = stem.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
      try {
        return escHtml(sentence).replace(new RegExp("([\\wàèéìòù']*" + esc + "[\\wàèéìòù']*)", "i"), '<span style="color:var(--accent);font-weight:800;">$1</span>');
      } catch (e) {
        return escHtml(sentence);
      }
    }

    function renderCardBackHTML(card) {
      const pInfo = posLabel(card.pos);
      const pat = PATTERNS[card.pat];
      const related = pat ? getAllCards().filter(c => c.pat === card.pat && c.id !== card.id).slice(0, 3) : [];
      const exHtml = highlightWordInSentence(card.exIt, card.it);

      return `
        <div class="col gap-3" style="border-top:1px solid var(--border);padding-top:14px;margin-top:10px;">
          <div class="center">
            <div class="serif" style="font-size:32px;font-weight:700;line-height:1.2;">${formatItalianWithArticle(card.it, card.pos)}</div>
            <div class="row gap-1" style="justify-content:center;margin-top:6px;">
              <span class="badge ${pInfo.cls}">${pInfo.txt}</span>
              ${state.showStress && card.stress ? `
                <button class="tap-pron btn btn-soft tap" style="padding:3px 9px;font-size:11px;border-radius:999px;font-family:monospace;">${escHtml(card.stress)} · ?</button>
              ` : ""}
            </div>
          </div>

          <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;">
            <button class="play-norm btn btn-accent-soft tap" style="padding:11px;font-size:14px;">🔊 Listen</button>
            <button class="play-slow btn btn-soft tap" style="padding:11px;font-size:14px;">🐢 Slow 0.7x</button>
          </div>

          ${card.forms ? `
            <div class="forms-box between gap-2">
              <div>
                <div style="font-size:10px;font-weight:800;text-transform:uppercase;letter-spacing:0.05em;color:var(--olive);">Grammar &amp; Forms</div>
                <div style="font-size:13px;font-weight:700;margin-top:2px;">${escHtml(card.forms)}</div>
              </div>
            </div>
          ` : ""}

          <div class="ex-box">
            <div class="between gap-1" style="margin-bottom:6px;">
              <span style="font-size:10px;font-weight:800;text-transform:uppercase;letter-spacing:0.06em;color:var(--muted);">Everyday Example</span>
              <div class="row gap-1">
                <button class="play-ex btn btn-soft tap" style="padding:4px 8px;font-size:11px;border-radius:8px;color:var(--accent);">🔊 Play</button>
                <button class="play-ex-slow btn btn-soft tap" style="padding:4px 8px;font-size:11px;border-radius:8px;" title="Slow">🐢</button>
              </div>
            </div>
            <div style="font-size:15px;font-weight:700;line-height:1.4;">${exHtml}</div>
            <div style="font-size:12px;color:var(--muted);font-weight:600;margin-top:4px;">${escHtml(card.exEn)}</div>
          </div>

          ${pat ? `
            <div class="pat-box">
              <div class="between" style="margin-bottom:4px;">
                <span style="font-size:12px;font-weight:800;color:var(--ochre);">✨ ${pat.title}</span>
                <span class="badge b-a2">${pat.tag}</span>
              </div>
              <div style="font-size:12px;color:var(--text);line-height:1.45;margin-bottom:8px;">${pat.desc}</div>
              ${related.length ? `
                <div class="row gap-1" style="flex-wrap:wrap;">
                  ${related.map(r => `<button data-sp="${escHtml(r.it)}" class="rel-sp btn btn-soft tap" style="padding:4px 8px;font-size:11px;border-radius:9px;"><strong>${escHtml(r.it)}</strong> (${escHtml(r.en)}) 🔊</button>`).join("")}
                </div>
              ` : ""}
            </div>
          ` : ""}
        </div>
      `;
    }

    function bindCardBack(scope, card) {
      const tp = scope.querySelector(".tap-pron");
      if (tp) tp.onclick = () => openGuide("card", card);
      const bN = scope.querySelector(".play-norm");
      const bS = scope.querySelector(".play-slow");
      const bE = scope.querySelector(".play-ex");
      const bES = scope.querySelector(".play-ex-slow");
      if (bN) bN.onclick = () => speakIT(card.it, 0.94);
      if (bS) bS.onclick = () => speakIT(card.it, 0.7);
      if (bE) bE.onclick = () => speakIT(card.exIt || card.it, 0.94);
      if (bES) bES.onclick = () => speakIT(card.exIt || card.it, 0.7);
      scope.querySelectorAll(".rel-sp").forEach(b => { b.onclick = () => speakIT(b.dataset.sp, 0.92); });
    }

    function renderStudy(root) {
      const card = studySession.queue[studySession.index];
      if (!card) {
        root.innerHTML = `
          <div class="flex-1 col center pad safe-top safe-bottom" style="justify-content:center;align-items:center;">
            <div style="font-size:56px;margin-bottom:12px;">🎉</div>
            <div class="serif" style="font-size:26px;font-weight:700;margin-bottom:6px;">Ottimo lavoro!</div>
            <div style="font-size:13px;color:var(--muted);margin-bottom:24px;">Session complete. Your Italian is getting stronger every day.</div>
            <button id="btn-done-study" class="btn btn-primary btn-lg tap" style="max-width:280px;">Back to Decks</button>
          </div>
        `;
        const bd = root.querySelector("#btn-done-study");
        if (bd) bd.onclick = () => { studySession = null; render(); };
        return;
      }

      const dInfo = DECKS.find(d => d.id === card.deck) || { ico: "✨", en: "Custom" };
      const pInfo = posLabel(card.pos);
      const pct = Math.min(100, Math.round((studySession.index / Math.max(1, studySession.queue.length)) * 100));

      root.innerHTML = `
        <header class="study-hdr between gap-1">
          <button id="btn-exit-study" class="btn btn-soft tap" style="padding:7px 10px;font-size:12px;border-radius:10px;">‹ Decks</button>
          <div class="flex-1 center">
            <div class="truncate" style="font-size:12px;font-weight:800;">${dInfo.ico} ${dInfo.en}</div>
            <div style="font-size:10px;color:var(--muted);font-weight:700;">${studySession.index + 1} / ${studySession.queue.length}</div>
          </div>
          <div class="row gap-1">
            <button id="btn-s-guide" class="btn btn-ochre-soft tap" style="padding:6px 8px;font-size:11px;border-radius:9px;">Pronuncia ?</button>
            <button id="btn-t-str" class="btn tap ${state.showStress ? "btn-accent-soft" : "btn-soft"}" style="padding:6px 7px;font-size:11px;border-radius:9px;" title="Toggle Stress Guide">ABC</button>
          </div>
        </header>
        <div class="prog-bar"><div class="prog-fill" style="width:${pct}%;"></div></div>

        <div class="view-scroll no-sb pad" style="padding-top:14px;padding-bottom:14px;display:flex;flex-direction:column;">
          <div class="card col" style="flex:1;justify-content:center;padding:18px;">
            <div class="between" style="margin-bottom:8px;">
              <span class="badge ${card.lvl === "A1" ? "b-a1" : "b-a2"}">${card.lvl}</span>
              <span style="font-size:12px;color:var(--muted);font-style:italic;font-weight:600;">${pInfo.txt}</span>
            </div>
            <div class="center" style="${studySession.revealed ? "padding:4px 0;" : "flex:1;display:flex;flex-direction:column;justify-content:center;padding:28px 0;"}">
              <div style="font-size:30px;font-weight:800;line-height:1.25;">${escHtml(card.en)}</div>
              ${!studySession.revealed ? '<div style="font-size:12px;color:var(--muted);margin-top:10px;font-weight:600;">Recall the Italian word + article...</div>' : ""}
            </div>
            ${studySession.revealed ? renderCardBackHTML(card) : ""}
          </div>
        </div>

        <footer class="study-ftr">
          ${!studySession.revealed ? `
            <button id="btn-reveal" class="btn btn-primary btn-lg tap">Reveal Italian</button>
          ` : `
            <div class="rate-grid">
              <button data-q="1" class="rate-btn rate-1 tap"><span style="font-size:12px;font-weight:800;">Again</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,1)}</span></button>
              <button data-q="2" class="rate-btn rate-2 tap"><span style="font-size:12px;font-weight:800;">Hard</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,2)}</span></button>
              <button data-q="3" class="rate-btn rate-3 tap"><span style="font-size:12px;font-weight:800;">Good</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,3)}</span></button>
              <button data-q="4" class="rate-btn rate-4 tap"><span style="font-size:12px;font-weight:800;">Easy</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,4)}</span></button>
            </div>
          `}
        </footer>
      `;

      const bEx = root.querySelector("#btn-exit-study");
      if (bEx) bEx.onclick = () => { if ("speechSynthesis" in window) window.speechSynthesis.cancel(); studySession = null; render(); };
      const bSg = root.querySelector("#btn-s-guide");
      if (bSg) bSg.onclick = () => openGuide(studySession.revealed ? "card" : "rules", studySession.revealed ? card : null);
      const bTs = root.querySelector("#btn-t-str");
      if (bTs) bTs.onclick = () => { state.showStress = !state.showStress; saveState(); render(); };

      if (!studySession.revealed) {
        const bRev = root.querySelector("#btn-reveal");
        if (bRev) bRev.onclick = () => { studySession.revealed = true; render(); };
      } else {
        bindCardBack(root, card);
        root.querySelectorAll(".rate-btn").forEach(b => {
          b.onclick = () => handleStudyRate(Number(b.dataset.q));
        });
      }
    }

    function handleStudyRate(q) {
      if (!studySession || !studySession.revealed) return;
      const card = studySession.queue[studySession.index];
      rateCard(card.id, q);
      if (q === 1) {
        const at = Math.min(studySession.queue.length, studySession.index + 3);
        studySession.queue.splice(at, 0, card);
      }
      studySession.index += 1;
      studySession.revealed = false;
      render();
    }

    /* =========================================================================
     * 9. SPATIAL MEMORY PALACE SCENE MAP (PORTRAIT 380x560)
     * ========================================================================= */
    function getSceneSVG(deckId) {
      const dark = state.theme === "dark";
      const st = dark ? "#3E3630" : "#DDD3C5";
      const f1 = dark ? "#1C1815" : "#FAF6F0";
      const f2 = dark ? "#241F1B" : "#F3ECE2";
      const f3 = dark ? "#2B221D" : "#EFE4D6";
      const t = dark ? "#8A7E74" : "#9E9185";
      const s = {
        morning: `<rect x="8" y="8" width="180" height="190" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">CAMERA</text><rect x="196" y="8" width="176" height="190" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="210" y="30" font-size="11" font-weight="800" fill="${t}">BAGNO</text><rect x="8" y="206" width="116" height="346" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="20" y="228" font-size="11" font-weight="800" fill="${t}">ARMADIO</text><rect x="132" y="206" width="240" height="346" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="146" y="228" font-size="11" font-weight="800" fill="${t}">CUCINA &amp; CAFFÈ</text>`,
        commute: `<rect x="0" y="0" width="380" height="560" fill="${f2}"/><rect x="0" y="205" width="380" height="150" fill="${dark?"#2C2622":"#E7DED1"}"/><rect x="140" y="0" width="100" height="560" fill="${dark?"#2C2622":"#E7DED1"}"/><rect x="12" y="12" width="120" height="175" rx="12" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="24" y="34" font-size="11" font-weight="800" fill="${t}">STAZIONE</text><rect x="248" y="12" width="120" height="175" rx="12" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="260" y="34" font-size="11" font-weight="800" fill="${t}">FERMATA</text>`,
        work: `<rect x="8" y="8" width="364" height="544" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><rect x="244" y="16" width="120" height="175" rx="12" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="256" y="38" font-size="11" font-weight="800" fill="${t}">CAPO</text><rect x="244" y="198" width="120" height="215" rx="12" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="256" y="220" font-size="11" font-weight="800" fill="${t}">RIUNIONE</text><rect x="16" y="440" width="220" height="104" rx="12" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="28" y="462" font-size="11" font-weight="800" fill="${t}">PAUSA CAFFÈ</text>`,
        restaurant: `<rect x="8" y="8" width="218" height="400" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">TRATTORIA</text><rect x="234" y="8" width="138" height="400" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="246" y="30" font-size="11" font-weight="800" fill="${t}">BAR &amp; VINI</text><rect x="8" y="416" width="364" height="136" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="20" y="438" font-size="11" font-weight="800" fill="${t}">CASSA &amp; CONTO</text>`,
        kitchen: `<rect x="8" y="8" width="124" height="544" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="18" y="30" font-size="10" font-weight="800" fill="${t}">MERCATO</text><rect x="140" y="8" width="232" height="544" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="154" y="30" font-size="11" font-weight="800" fill="${t}">CUCINA DI CASA</text>`,
        fitness: `<rect x="8" y="8" width="236" height="310" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">PARETE ARRAMPICATA</text><rect x="252" y="8" width="120" height="310" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="262" y="30" font-size="10" font-weight="800" fill="${t}">CORDA &amp; CORSA</text><rect x="8" y="326" width="364" height="226" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="20" y="348" font-size="11" font-weight="800" fill="${t}">RISCALDAMENTO &amp; ATTREZZI</text>`,
        evening: `<rect x="8" y="8" width="170" height="544" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">SOGGIORNO</text><rect x="186" y="8" width="186" height="544" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="198" y="30" font-size="11" font-weight="800" fill="${t}">NOTTE &amp; CAMERA</text>`,
        home: `<rect x="8" y="8" width="364" height="110" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">BALCONE</text><rect x="8" y="126" width="364" height="300" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="20" y="148" font-size="11" font-weight="800" fill="${t}">APPARTAMENTO</text><rect x="8" y="434" width="364" height="118" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="20" y="456" font-size="11" font-weight="800" fill="${t}">INGRESSO &amp; SCALE</text>`,
        shopping: `<rect x="8" y="8" width="130" height="544" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="18" y="30" font-size="10" font-weight="800" fill="${t}">NEGOZI</text><rect x="146" y="8" width="90" height="390" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><rect x="244" y="8" width="128" height="390" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="254" y="30" font-size="10" font-weight="800" fill="${t}">SERVIZI</text><rect x="146" y="406" width="226" height="146" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="158" y="428" font-size="10" font-weight="800" fill="${t}">PAGAMENTO</text>`,
        weather: `<rect x="8" y="8" width="364" height="252" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">CIELO &amp; CLIMA</text><rect x="8" y="268" width="364" height="80" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="20" y="286" font-size="10" font-weight="800" fill="${t}">STAGIONI</text><rect x="8" y="356" width="364" height="196" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><text x="20" y="378" font-size="11" font-weight="800" fill="${t}">CALENDARIO &amp; TEMPO</text>`,
        health: `<rect x="8" y="8" width="212" height="544" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/><circle cx="114" cy="110" r="36" fill="${f3}" stroke="${st}" stroke-width="2"/><rect x="74" y="160" width="80" height="165" rx="28" fill="${f3}" stroke="${st}" stroke-width="2"/><rect x="228" y="8" width="144" height="544" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="240" y="30" font-size="11" font-weight="800" fill="${t}">SALUTE</text>`,
        social: `<rect x="8" y="8" width="226" height="470" rx="14" fill="${f2}" stroke="${st}" stroke-width="2"/><text x="20" y="30" font-size="11" font-weight="800" fill="${t}">PIAZZA &amp; CITTÀ</text><rect x="242" y="8" width="130" height="470" rx="14" fill="${f3}" stroke="${st}" stroke-width="2"/><text x="252" y="30" font-size="10" font-weight="800" fill="${t}">VIAGGI</text><rect x="8" y="486" width="364" height="66" rx="14" fill="${f1}" stroke="${st}" stroke-width="2"/>`
      };
      return `<svg viewBox="0 0 380 560" preserveAspectRatio="none" style="width:100%;height:100%;display:block;">${s[deckId] || s.morning}</svg>`;
    }

    function renderMap(root) {
      const deck = DECKS.find(d => d.id === mapState.deckId) || DECKS[0];
      const now = Date.now();
      const deckCards = getAllCards().filter(c => c.deck === deck.id && c.mapX != null);
      const vis = deckCards.filter(c => {
        const s = state.srs[c.id];
        if (mapState.filter === "studied") return s && s.status !== "new";
        if (mapState.filter === "due") return s && s.due <= now;
        return true;
      });

      root.innerHTML = `
        <div class="flex-1 col" style="overflow:hidden;">
          <div class="safe-top pad col gap-2 shrink-0" style="padding-bottom:8px;">
            <div class="row gap-2">
              <div class="seg seg-2 flex-1">
                <button id="map-back-cards" class="seg-btn">🗂️ Cards</button>
                <button class="seg-btn active">🗺️ Scene Map</button>
              </div>
              <button id="map-zoom" class="btn btn-soft tap" style="padding:8px 11px;font-size:12px;">${mapState.zoom === 1 ? "🔍 1.4x" : "🔍 1x"}</button>
            </div>

            <div class="row gap-1 no-sb" style="overflow-x:auto;padding-bottom:2px;">
              ${DECKS.map(d => `<button data-md="${d.id}" class="md-pill pill ${d.id === deck.id ? "active" : ""}">${d.ico} ${d.en.split(" ")[0]}</button>`).join("")}
            </div>

            <div class="between gap-1">
              <div class="seg seg-3" style="width:185px;padding:3px;">
                ${[["all","All"],["studied","Studied"],["due","Due"]].map(([k,lbl]) => `<button data-mf="${k}" class="mf-btn seg-btn ${mapState.filter === k ? "active" : ""}" style="padding:4px 0;font-size:11px;">${lbl}</button>`).join("")}
              </div>
              <button id="map-cue" class="btn tap ${mapState.cue === "blind" ? "btn-primary" : "btn-soft"}" style="padding:6px 10px;font-size:11px;border-radius:10px;">
                ${mapState.cue === "blind" ? "🙈 Blind" : "🏷️ EN Cue"}
              </button>
            </div>
          </div>

          <div class="flex-1" style="min-height:0;overflow:auto;padding:4px 12px 12px;display:flex;flex-direction:column;">
            ${vis.length === 0 ? `
              <div class="card flex-1 col center" style="justify-content:center;align-items:center;">
                <div style="font-size:36px;margin-bottom:8px;">🗺️</div>
                <div style="font-size:14px;font-weight:800;margin-bottom:4px;">No words in "${mapState.filter}" yet</div>
                <button id="map-show-all" class="btn btn-primary tap" style="padding:9px 16px;font-size:12px;margin-top:8px;">Show All Pins</button>
              </div>
            ` : `
              <div class="map-stage flex-1" style="width:${mapState.zoom === 1 ? "100%" : "140%"};min-height:${mapState.zoom === 1 ? "100%" : "140%"};">
                ${getSceneSVG(deck.id)}
                ${vis.map(c => {
                  const s = state.srs[c.id];
                  let cls = "";
                  if (s && s.due <= now) cls = "due";
                  else if (s && s.status === "mastered") cls = "mastered";
                  else if (s && s.status === "learning") cls = "learning";
                  if (mapState.selectedId === c.id) cls += " selected";
                  if (mapState.cue === "blind") cls += " blind";
                  const leftPct = ((c.mapX / 380) * 100).toFixed(1);
                  const topPct = ((c.mapY / 560) * 100).toFixed(1);
                  return `
                    <button data-pin="${c.id}" class="map-pin ${cls}" style="left:${leftPct}%;top:${topPct}%;">
                      <span class="pin-dot"></span>
                      ${mapState.cue === "en" ? `<span class="truncate">${escHtml(c.en)}</span>` : ""}
                    </button>
                  `;
                }).join("")}
              </div>
            `}
          </div>
        </div>
      `;

      const bBack = root.querySelector("#map-back-cards");
      if (bBack) bBack.onclick = () => { deckViewMode = "cards"; render(); };
      const bZoom = root.querySelector("#map-zoom");
      if (bZoom) bZoom.onclick = () => { mapState.zoom = mapState.zoom === 1 ? 1.4 : 1; render(); };
      const bCue = root.querySelector("#map-cue");
      if (bCue) bCue.onclick = () => { mapState.cue = mapState.cue === "en" ? "blind" : "en"; render(); };
      const bAll = root.querySelector("#map-show-all");
      if (bAll) bAll.onclick = () => { mapState.filter = "all"; render(); };

      root.querySelectorAll(".md-pill").forEach(b => { b.onclick = () => { mapState.deckId = b.dataset.md; mapState.selectedId = null; render(); }; });
      root.querySelectorAll(".mf-btn").forEach(b => { b.onclick = () => { mapState.filter = b.dataset.mf; render(); }; });
      root.querySelectorAll(".map-pin").forEach(b => {
        b.onclick = () => { mapState.selectedId = b.dataset.pin; mapState.revealed = false; openMapSheet(vis); };
      });
    }

    function openMapSheet(vis) {
      const card = vis.find(c => c.id === mapState.selectedId) || vis[0];
      if (!card) return;
      const idx = vis.findIndex(c => c.id === card.id);
      const nextCard = vis[(idx + 1) % vis.length];
      const modal = document.getElementById("modal-root");
      if (!modal) return;

      modal.innerHTML = `
        <div class="sheet">
          <div style="padding:12px 16px 10px;border-bottom:1px solid var(--border);" class="between">
            <span class="pill active" style="cursor:default;">📍 Scene Pin ${idx + 1}/${vis.length}</span>
            <div class="row gap-1">
              <button id="ms-next" class="btn btn-soft tap" style="padding:6px 10px;font-size:12px;border-radius:10px;">Next Pin →</button>
              <button id="ms-close" class="btn btn-soft tap" style="width:32px;height:32px;border-radius:50%;font-size:12px;">✕</button>
            </div>
          </div>
          <div class="view-scroll no-sb pad" style="padding-top:14px;padding-bottom:16px;">
            <div class="between" style="margin-bottom:8px;">
              <span class="badge ${card.lvl === "A1" ? "b-a1" : "b-a2"}">${card.lvl}</span>
              <span style="font-size:12px;color:var(--muted);font-style:italic;">${posLabel(card.pos).txt}</span>
            </div>
            <div class="center" style="padding:10px 0;">
              <div style="font-size:26px;font-weight:800;">${escHtml(card.en)}</div>
              ${!mapState.revealed ? '<div style="font-size:12px;color:var(--muted);margin-top:8px;">Recall the Italian word + article...</div>' : ""}
            </div>
            ${mapState.revealed ? renderCardBackHTML(card) : ""}
          </div>
          <div class="study-ftr" style="background:var(--card);">
            ${!mapState.revealed ? `
              <button id="ms-reveal" class="btn btn-primary btn-lg tap">Reveal Italian</button>
            ` : `
              <div class="rate-grid">
                <button data-mq="1" class="rate-btn rate-1 tap"><span style="font-size:12px;font-weight:800;">Again</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,1)}</span></button>
                <button data-mq="2" class="rate-btn rate-2 tap"><span style="font-size:12px;font-weight:800;">Hard</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,2)}</span></button>
                <button data-mq="3" class="rate-btn rate-3 tap"><span style="font-size:12px;font-weight:800;">Good</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,3)}</span></button>
                <button data-mq="4" class="rate-btn rate-4 tap"><span style="font-size:12px;font-weight:800;">Easy</span><span style="font-size:10px;opacity:0.9;">${previewInterval(card.id,4)}</span></button>
              </div>
            `}
          </div>
        </div>
      `;

      modal.classList.remove("hidden");
      modal.onclick = e => { if (e.target === modal) closeModal(); };
      const bC = modal.querySelector("#ms-close");
      if (bC) bC.onclick = closeModal;
      const bN = modal.querySelector("#ms-next");
      if (bN) bN.onclick = () => { mapState.selectedId = nextCard.id; mapState.revealed = false; render(); openMapSheet(vis); };

      if (!mapState.revealed) {
        const bR = modal.querySelector("#ms-reveal");
        if (bR) bR.onclick = () => { mapState.revealed = true; openMapSheet(vis); };
      } else {
        bindCardBack(modal, card);
        modal.querySelectorAll("[data-mq]").forEach(b => {
          b.onclick = () => { rateCard(card.id, Number(b.dataset.mq)); showToast("Saved!"); closeModal(); render(); };
        });
      }
    }

    /* =========================================================================
     * 10. PRACTICE TAB (ARTICLES, SPELL BUILDER, LISTENING EAR)
     * ========================================================================= */
    function explainArticle(art, noun, pos) {
      const a = art.trim().toLowerCase();
      if (a === "l'") return "Use l' before any singular noun starting with a vowel (" + noun + ").";
      if (a === "lo") return "Use 'lo' for masculine singular nouns starting with s+consonant, z, gn, ps, x, or y.";
      if (a === "il") return "Use 'il' for standard masculine singular nouns starting with a consonant.";
      if (a === "la") return "Use 'la' for feminine singular nouns starting with a consonant.";
      if (a === "gli") return "Use 'gli' for masculine plural nouns starting with a vowel, z, or s+consonant.";
      if (a === "i") return "Use 'i' for standard masculine plural nouns.";
      if (a === "le") return "Use 'le' for ALL feminine plural nouns.";
      return "Standard Italian definite article.";
    }

    function initArticleDrill() {
      const nouns = getAllCards().filter(c => (c.pos === "m" || c.pos === "f") && splitArticle(c.it).art);
      pracState.artCard = nouns[Math.floor(Math.random() * nouns.length)];
      pracState.artRes = null;
    }

    function initSpellDrill() {
      const all = getAllCards();
      pracState.spCard = all[Math.floor(Math.random() * all.length)];
      pracState.spInput = "";
      pracState.spHint = false;
      pracState.spRes = null;
      pracState.spShake = false;
    }

    function initEarDrill() {
      const all = getAllCards();
      const target = all[Math.floor(Math.random() * all.length)];
      const sameDeck = all.filter(c => c.deck === target.deck && c.id !== target.id);
      const opts = [target];
      while (opts.length < 4 && sameDeck.length) {
        const pick = sameDeck.splice(Math.floor(Math.random() * sameDeck.length), 1)[0];
        opts.push(pick);
      }
      pracState.earCard = target;
      pracState.earOpts = opts.sort(() => Math.random() - 0.5);
      pracState.earRes = null;
    }

    function checkSpellSubmit() {
      if (!pracState.spCard || pracState.spRes) return;
      const target = pracState.spCard.it.trim().toLowerCase();
      const guess = pracState.spInput.trim().toLowerCase();
      state.practice.spTot += 1;
      if (guess === target) {
        state.practice.spOk += 1;
        pracState.spRes = "ok";
        speakIT(pracState.spCard.it, 0.92);
      } else {
        pracState.spShake = true;
        setTimeout(() => { pracState.spShake = false; }, 300);
        showToast("Not quite — check accents & double letters");
      }
      saveState();
      render();
    }

    function renderPractice(root) {
      if (pracState.mode === "articles" && !pracState.artCard) initArticleDrill();
      if (pracState.mode === "spell" && !pracState.spCard) initSpellDrill();
      if (pracState.mode === "ear" && !pracState.earCard) initEarDrill();

      const p = state.practice;
      const tot = p.artTot + p.spTot + p.earTot;
      const ok = p.artOk + p.spOk + p.earOk;
      const acc = tot > 0 ? Math.round((ok / tot) * 100) : 100;

      let body = "";
      if (pracState.mode === "articles") {
        const c = pracState.artCard;
        const sp = splitArticle(c.it);
        const correctArt = sp.art.trim().toLowerCase();
        const arts = ["il", "lo", "l'", "la", "i", "gli", "le"];
        body = `
          <div class="col gap-3">
            <div class="card center col gap-2" style="padding:22px 16px;">
              <div style="font-size:11px;font-weight:800;text-transform:uppercase;color:var(--muted);">Choose the Definite Article</div>
              <div class="serif" style="font-size:30px;font-weight:700;">
                <span style="color:var(--accent);border-bottom:2px dashed var(--accent);padding:0 6px;">${pracState.artRes ? escHtml(sp.art.trim()) : "___"}</span> ${escHtml(sp.noun)}
              </div>
              <div style="font-size:14px;color:var(--muted);font-weight:600;">${escHtml(c.en)}</div>
            </div>

            <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px;">
              ${arts.map(a => {
                let st = "";
                if (pracState.artRes) {
                  if (a === correctArt) st = "background:var(--olive);color:#fff;border-color:var(--olive);";
                  else if (a === pracState.artRes.picked) st = "background:var(--fem);color:#fff;border-color:var(--fem);";
                }
                return `<button data-art="${a}" class="art-btn card tap center" style="padding:14px 0;font-size:18px;font-weight:800;cursor:pointer;${st}">${a}</button>`;
              }).join("")}
            </div>

            ${pracState.artRes ? `
              <div class="card col gap-2" style="border-color:${pracState.artRes.ok ? "var(--olive)" : "var(--fem)"};">
                <div class="between">
                  <strong style="color:${pracState.artRes.ok ? "var(--olive)" : "var(--fem)"};">${pracState.artRes.ok ? "✓ Esatto!" : "✗ Answer: " + escHtml(c.it)}</strong>
                  <button id="art-play" class="btn btn-soft tap" style="padding:5px 9px;font-size:11px;">🔊 Hear</button>
                </div>
                <div style="font-size:12px;color:var(--muted);line-height:1.45;">${explainArticle(sp.art, sp.noun, c.pos)}</div>
                <button id="art-next" class="btn btn-primary tap" style="width:100%;padding:12px;margin-top:4px;">Next Noun →</button>
              </div>
            ` : ""}
          </div>
        `;
      } else if (pracState.mode === "spell") {
        const c = pracState.spCard;
        const rows = [
          ["à","è","é","ì","ò","ù","'"],
          ["q","w","e","r","t","y","u","i","o","p"],
          ["a","s","d","f","g","h","j","k","l"],
          ["z","x","c","v","b","n","m"]
        ];
        body = `
          <div class="col flex-1" style="justify-content:space-between;gap:10px;">
            <div class="card col gap-2 ${pracState.spShake ? "shake" : ""}" style="padding:14px;">
              <div class="between">
                <div>
                  <div style="font-size:11px;font-weight:800;text-transform:uppercase;color:var(--muted);">Spell the Italian (with article)</div>
                  <div style="font-size:20px;font-weight:800;margin-top:2px;">${escHtml(c.en)}</div>
                </div>
                <button id="sp-play" class="btn btn-accent-soft tap" style="width:42px;height:42px;font-size:18px;">🔊</button>
              </div>
              <div style="background:var(--elev);border:1.5px solid var(--border);border-radius:12px;padding:12px;min-height:46px;font-size:19px;font-weight:800;letter-spacing:0.02em;color:${pracState.spRes === "ok" ? "var(--olive)" : "var(--text)"};">
                ${escHtml(pracState.spInput) || '<span style="color:var(--muted);font-weight:600;font-size:14px;">Tap letters or type...</span>'}
              </div>
              ${pracState.spHint ? `<div style="font-size:12px;color:var(--ochre);font-weight:700;">Hint: ${escHtml(c.stress)} (${c.it.length} chars)</div>` : ""}
              <div class="between">
                <button id="sp-hint" class="btn btn-ochre-soft tap" style="padding:6px 10px;font-size:11px;border-radius:9px;">💡 Hint</button>
                <button id="sp-giveup" class="btn btn-soft tap" style="padding:6px 10px;font-size:11px;border-radius:9px;">Show Answer</button>
              </div>
            </div>

            ${pracState.spRes ? `
              <div class="card center" style="background:var(--olive-bg);border-color:var(--olive);">
                <div class="serif" style="font-size:20px;font-weight:700;color:var(--olive);margin-bottom:8px;">${escHtml(c.it)}</div>
                <button id="sp-next" class="btn btn-olive tap" style="width:100%;padding:13px;">Next Word →</button>
              </div>
            ` : `
              <div>
                ${rows.map((r, ri) => `
                  <div class="kb-row" style="grid-template-columns:repeat(${r.length},1fr);">
                    ${r.map(ch => `<button data-k="${ch}" class="sp-k kb-key tap ${ri === 0 ? "acc" : ""}">${ch}</button>`).join("")}
                  </div>
                `).join("")}
                <div style="display:grid;grid-template-columns:1.5fr 1fr 1.2fr;gap:5px;margin-top:4px;">
                  <button data-k=" " class="sp-k kb-key tap" style="font-size:12px;">Space</button>
                  <button id="sp-bs" class="btn btn-soft tap" style="height:42px;font-size:13px;border-radius:9px;">⌫</button>
                  <button id="sp-check" class="btn btn-primary tap" style="height:42px;font-size:13px;border-radius:9px;">Check ✓</button>
                </div>
              </div>
            `}
          </div>
        `;
      } else {
        const c = pracState.earCard;
        body = `
          <div class="col gap-3">
            <div class="card center col gap-2" style="align-items:center;padding:22px 16px;">
              <div style="font-size:11px;font-weight:800;text-transform:uppercase;color:var(--muted);">Listen &amp; Identify the Word</div>
              <div class="row gap-2">
                <button id="ear-play" class="btn btn-accent-soft tap" style="width:68px;height:68px;border-radius:50%;font-size:28px;">🔊</button>
                <button id="ear-slow" class="btn btn-soft tap" style="width:48px;height:48px;border-radius:50%;font-size:18px;">🐢</button>
              </div>
            </div>
            <div class="col gap-2">
              ${pracState.earOpts.map(o => {
                let st = "";
                if (pracState.earRes) {
                  if (o.id === c.id) st = "background:var(--olive);color:#fff;border-color:var(--olive);";
                  else if (o.id === pracState.earRes.picked) st = "background:var(--fem);color:#fff;border-color:var(--fem);";
                }
                return `<button data-eo="${o.id}" class="eo-btn card tap between" style="padding:13px 16px;cursor:pointer;${st}"><span class="serif" style="font-size:18px;font-weight:700;">${escHtml(o.it)}</span>${pracState.earRes ? `<span style="font-size:12px;opacity:0.9;">${escHtml(o.en)}</span>` : ""}</button>`;
              }).join("")}
            </div>
            ${pracState.earRes ? `
              <div class="ex-box between">
                <div><strong style="font-size:13px;">${escHtml(c.it)}</strong> · <span style="font-size:12px;color:var(--muted);">${escHtml(c.stress)}</span></div>
                <button id="ear-next" class="btn btn-primary tap" style="padding:8px 14px;font-size:12px;">Next →</button>
              </div>
            ` : ""}
          </div>
        `;
      }

      root.innerHTML = `
        <div class="flex-1 col safe-top pad" style="overflow:hidden;padding-bottom:10px;">
          <div class="between shrink-0" style="margin-bottom:8px;">
            <div style="font-size:20px;font-weight:800;">Practice <span class="serif" style="color:var(--accent);font-style:italic;font-size:16px;">Esercizi</span></div>
            <div class="row gap-1" style="font-size:11px;font-weight:800;">
              <span class="badge b-a1">🎯 ${acc}%</span>
              <span class="badge b-a2">🔥 ${p.artStreak}</span>
            </div>
          </div>

          <div class="seg seg-3 shrink-0" style="margin-bottom:10px;">
            <button data-pm="articles" class="pm-btn seg-btn ${pracState.mode === "articles" ? "active" : ""}">il / lo / la</button>
            <button data-pm="spell" class="pm-btn seg-btn ${pracState.mode === "spell" ? "active" : ""}">✍️ Spell</button>
            <button data-pm="ear" class="pm-btn seg-btn ${pracState.mode === "ear" ? "active" : ""}">👂 Ear</button>
          </div>

          <div class="view-scroll no-sb col">${body}</div>
        </div>
      `;

      root.querySelectorAll(".pm-btn").forEach(b => { b.onclick = () => { pracState.mode = b.dataset.pm; render(); }; });

      if (pracState.mode === "articles") {
        const c = pracState.artCard;
        const correctArt = splitArticle(c.it).art.trim().toLowerCase();
        root.querySelectorAll(".art-btn").forEach(b => {
          b.onclick = () => {
            if (pracState.artRes) return;
            const picked = b.dataset.art, ok = picked === correctArt;
            pracState.artRes = { picked, ok };
            state.practice.artTot += 1;
            if (ok) { state.practice.artOk += 1; state.practice.artStreak += 1; }
            else state.practice.artStreak = 0;
            saveState();
            speakIT(c.it, 0.92);
            render();
          };
        });
        const bp = root.querySelector("#art-play");
        if (bp) bp.onclick = () => speakIT(c.it, 0.92);
        const bn = root.querySelector("#art-next");
        if (bn) bn.onclick = () => { initArticleDrill(); render(); };
      } else if (pracState.mode === "spell") {
        const bp = root.querySelector("#sp-play");
        if (bp) bp.onclick = () => speakIT(pracState.spCard.it, 0.9);
        const bh = root.querySelector("#sp-hint");
        if (bh) bh.onclick = () => { pracState.spHint = true; render(); };
        const bg = root.querySelector("#sp-giveup");
        if (bg) bg.onclick = () => { pracState.spInput = pracState.spCard.it; pracState.spRes = "shown"; speakIT(pracState.spCard.it, 0.9); render(); };
        const bn = root.querySelector("#sp-next");
        if (bn) bn.onclick = () => { initSpellDrill(); render(); };
        const bbs = root.querySelector("#sp-bs");
        if (bbs) bbs.onclick = () => { pracState.spInput = pracState.spInput.slice(0, -1); render(); };
        const bch = root.querySelector("#sp-check");
        if (bch) bch.onclick = checkSpellSubmit;
        root.querySelectorAll(".sp-k").forEach(b => {
          b.onclick = () => { pracState.spInput += b.dataset.k; render(); };
        });
      } else {
        const c = pracState.earCard;
        const bp = root.querySelector("#ear-play");
        if (bp) bp.onclick = () => speakIT(c.it, 0.92);
        const bs = root.querySelector("#ear-slow");
        if (bs) bs.onclick = () => speakIT(c.it, 0.68);
        root.querySelectorAll(".eo-btn").forEach(b => {
          b.onclick = () => {
            if (pracState.earRes) return;
            const picked = b.dataset.eo, ok = picked === c.id;
            pracState.earRes = { picked, ok };
            state.practice.earTot += 1;
            if (ok) state.practice.earOk += 1;
            saveState(); render();
          };
        });
        const bn = root.querySelector("#ear-next");
        if (bn) bn.onclick = () => { initEarDrill(); render(); speakIT(pracState.earCard.it, 0.92); };
      }
    }

    /* =========================================================================
     * 11. BROWSE TAB (ALL WORDS + PATTERNS & ROOTS + ADD CARD)
     * ========================================================================= */
    function renderBrowse(root) {
      const q = browseQuery.trim().toLowerCase();
      const list = getAllCards().filter(c => {
        if (browseDeck !== "ALL" && c.deck !== browseDeck) return false;
        if (state.levelFilter !== "ALL" && c.lvl !== state.levelFilter) return false;
        if (!q) return true;
        return c.en.toLowerCase().includes(q) || c.it.toLowerCase().includes(q) || c.stress.toLowerCase().includes(q) || c.exIt.toLowerCase().includes(q);
      });

      root.innerHTML = `
        <div class="flex-1 col safe-top" style="overflow:hidden;">
          <div class="pad col gap-2 shrink-0" style="padding-bottom:10px;">
            <div class="between">
              <div style="font-size:20px;font-weight:800;">Browse <span style="font-size:13px;color:var(--muted);">(${browseSub === "words" ? list.length : Object.keys(PATTERNS).length})</span></div>
              <button id="btn-add-card" class="btn btn-primary tap" style="padding:7px 12px;font-size:12px;">+ Add Card</button>
            </div>
            <div class="seg seg-2">
              <button data-bs="words" class="bs-btn seg-btn ${browseSub === "words" ? "active" : ""}">📖 All Words</button>
              <button data-bs="patterns" class="bs-btn seg-btn ${browseSub === "patterns" ? "active" : ""}">✨ Patterns &amp; Roots</button>
            </div>
            ${browseSub === "words" ? `
              <div style="display:grid;grid-template-columns:1.5fr 1fr;gap:8px;">
                <input id="br-search" type="search" value="${escHtml(browseQuery)}" placeholder="Search EN, IT, stress..." />
                <select id="br-deck">
                  <option value="ALL" ${browseDeck === "ALL" ? "selected" : ""}>All Decks</option>
                  ${DECKS.map(d => `<option value="${d.id}" ${browseDeck === d.id ? "selected" : ""}>${d.ico} ${d.en}</option>`).join("")}
                </select>
              </div>
            ` : ""}
          </div>

          <div class="view-scroll no-sb pad col gap-2" style="padding-bottom:20px;">
            ${browseSub === "words" ? list.map(c => `
              <div class="card col gap-1" style="padding:12px;">
                <div class="between gap-2">
                  <div class="flex-1">
                    <div class="row gap-1" style="align-items:baseline;flex-wrap:wrap;">
                      <span class="serif" style="font-size:18px;font-weight:700;">${formatItalianWithArticle(c.it, c.pos)}</span>
                      <span class="badge ${c.lvl === "A1" ? "b-a1" : "b-a2"}">${c.lvl}</span>
                    </div>
                    <div style="font-size:12px;color:var(--muted);margin-top:2px;"><strong style="color:var(--text);">${escHtml(c.en)}</strong> · ${escHtml(c.stress)}</div>
                  </div>
                  <button data-sp="${escHtml(c.it)}" class="sp-btn btn btn-accent-soft tap shrink-0" style="width:38px;height:38px;font-size:16px;">🔊</button>
                </div>
                ${c.exIt ? `
                  <div style="border-top:1px solid var(--border);padding-top:6px;margin-top:4px;font-size:12px;">
                    <div style="font-weight:600;">${escHtml(c.exIt)}</div>
                    <div style="color:var(--muted);font-size:11px;">${escHtml(c.exEn)}</div>
                  </div>
                ` : ""}
              </div>
            `).join("") : Object.entries(PATTERNS).map(([key, p]) => {
              const exs = getAllCards().filter(c => c.pat === key).slice(0, 4);
              return `
                <div class="card col gap-2" style="padding:12px;">
                  <div class="between"><strong style="font-size:14px;color:var(--ochre);">${p.title}</strong><span class="badge b-a2">${p.tag}</span></div>
                  <div style="font-size:12px;color:var(--muted);line-height:1.45;">${p.desc}</div>
                  <div class="row gap-1" style="flex-wrap:wrap;">
                    ${exs.map(e => `<button data-sp="${escHtml(e.it)}" class="sp-btn btn btn-soft tap" style="padding:4px 8px;font-size:11px;border-radius:9px;"><strong>${escHtml(e.it)}</strong> (${escHtml(e.en)}) 🔊</button>`).join("")}
                  </div>
                </div>
              `;
            }).join("")}
          </div>
        </div>
      `;

      const bAdd = root.querySelector("#btn-add-card");
      if (bAdd) bAdd.onclick = openAddCardModal;
      root.querySelectorAll(".bs-btn").forEach(b => { b.onclick = () => { browseSub = b.dataset.bs; render(); }; });
      root.querySelectorAll(".sp-btn").forEach(b => { b.onclick = () => speakIT(b.dataset.sp, 0.92); });
      const sel = root.querySelector("#br-deck");
      if (sel) sel.onchange = e => { browseDeck = e.target.value; render(); };
      const inp = root.querySelector("#br-search");
      if (inp) {
        inp.oninput = e => {
          browseQuery = e.target.value;
          renderBrowse(root);
          const n = root.querySelector("#br-search");
          if (n) { n.focus(); n.setSelectionRange(browseQuery.length, browseQuery.length); }
        };
      }
    }

    function openAddCardModal() {
      const modal = document.getElementById("modal-root");
      if (!modal) return;
      modal.innerHTML = `
        <div class="sheet">
          <div class="between" style="padding:14px 16px;border-bottom:1px solid var(--border);">
            <div style="font-size:16px;font-weight:800;">+ Add Custom Italian Card</div>
            <button id="ac-close" class="btn btn-soft tap" style="width:32px;height:32px;border-radius:50%;font-size:12px;">✕</button>
          </div>
          <form id="ac-form" class="view-scroll no-sb pad col gap-2" style="padding-top:12px;padding-bottom:24px;">
            <input name="en" required placeholder="English Word * (e.g. espresso)" />
            <input name="it" required placeholder="Italian with article * (e.g. il caffè)" />
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;">
              <select name="pos"><option value="m">Masculine (m)</option><option value="f">Feminine (f)</option><option value="v">Verb (v)</option><option value="adj">Adjective</option><option value="phr">Phrase</option></select>
              <select name="lvl"><option value="A1">A1</option><option value="A2">A2</option></select>
            </div>
            <select name="deck">${DECKS.map(d => `<option value="${d.id}">${d.ico} ${d.en}</option>`).join("")}</select>
            <input name="stress" placeholder="Stress Guide (e.g. il kaf-FÈ)" />
            <input name="forms" placeholder="Forms (e.g. pl. i caffè)" />
            <input name="exIt" required placeholder="Example Sentence (Italian) *" />
            <input name="exEn" placeholder="Example Translation (English)" />
            <button type="submit" class="btn btn-primary btn-lg tap" style="margin-top:6px;">Save Card</button>
          </form>
        </div>
      `;
      modal.classList.remove("hidden");
      modal.onclick = e => { if (e.target === modal) closeModal(); };
      modal.querySelector("#ac-close").onclick = closeModal;
      const fm = modal.querySelector("#ac-form");
      fm.onsubmit = e => {
        e.preventDefault();
        const fd = new FormData(fm);
        state.customCards.push({
          id: "custom_" + Date.now(), deck: String(fd.get("deck")), lvl: String(fd.get("lvl")),
          en: String(fd.get("en")).trim(), it: String(fd.get("it")).trim(), pos: String(fd.get("pos")),
          stress: String(fd.get("stress") || "").trim(), forms: String(fd.get("forms") || "").trim(),
          pat: "gender_o_a", exIt: String(fd.get("exIt")).trim(),
          exEn: String(fd.get("exEn") || "").trim() || String(fd.get("en")).trim(),
          mapX: 190, mapY: 280
        });
        saveState(); closeModal(); render(); showToast("Card added!");
      };
    }

    /* =========================================================================
     * 12. STATS & BACKUP TAB
     * ========================================================================= */
    function renderStats(root) {
      const g = getDeckCounts("ALL");
      const todayCount = state.stats.todayDate === getTodayStr() ? state.stats.todayCount : 0;

      root.innerHTML = `
        <div class="view-scroll no-sb pad safe-top col gap-3" style="padding-bottom:24px;">
          <div class="between">
            <div style="font-size:20px;font-weight:800;">Stats &amp; Backup</div>
            <button id="st-theme" class="btn btn-soft tap" style="padding:7px 12px;font-size:12px;">${state.theme === "dark" ? "☀️ Light" : "🌙 Dark"}</button>
          </div>
          <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;">
            <div class="card"><div style="font-size:11px;font-weight:700;color:var(--muted);">Daily Streak</div><div style="font-size:26px;font-weight:800;color:var(--accent);margin-top:4px;">🔥 ${state.stats.streak}</div></div>
            <div class="card"><div style="font-size:11px;font-weight:700;color:var(--muted);">Reviewed Today</div><div style="font-size:26px;font-weight:800;color:var(--masc);margin-top:4px;">${todayCount}</div></div>
            <div class="card"><div style="font-size:11px;font-weight:700;color:var(--muted);">Mastered</div><div style="font-size:26px;font-weight:800;color:var(--olive);margin-top:4px;">${g.mastC}<span style="font-size:12px;color:var(--muted);">/${g.total}</span></div></div>
            <div class="card"><div style="font-size:11px;font-weight:700;color:var(--muted);">Learning / New</div><div style="font-size:22px;font-weight:800;color:var(--ochre);margin-top:6px;">${g.learnC} / ${g.newC}</div></div>
          </div>

          <div class="card col gap-2">
            <div style="font-size:13px;font-weight:800;">Deck Mastery</div>
            ${DECKS.map(d => {
              const c = getDeckCounts(d.id);
              const pct = c.total > 0 ? Math.round((c.mastC / c.total) * 100) : 0;
              return `
                <div>
                  <div class="between" style="font-size:11px;font-weight:700;"><span>${d.ico} ${d.en}</span><span style="color:var(--muted);">${c.mastC}/${c.total} (${pct}%)</span></div>
                  <div class="mini-bar"><div class="mini-fill" style="width:${pct}%;"></div></div>
                </div>
              `;
            }).join("")}
          </div>

          <div class="card col gap-2">
            <div style="font-size:14px;font-weight:800;">Local Backup</div>
            <div style="font-size:12px;color:var(--muted);">Saved locally under <code>italia_anki_v1</code>. Export JSON to back up to iCloud Files.</div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-top:4px;">
              <button id="btn-export" class="btn btn-primary tap" style="padding:11px;font-size:12px;">⬇ Export JSON</button>
              <label class="btn btn-soft tap" style="padding:11px;font-size:12px;">⬆ Import JSON<input id="inp-import" type="file" accept="application/json" class="hidden" /></label>
            </div>
          </div>

          <button id="btn-reset" class="btn btn-accent-soft tap" style="width:100%;padding:13px;font-size:13px;">Reset All Progress</button>
        </div>
      `;

      root.querySelector("#st-theme").onclick = () => { state.theme = state.theme === "dark" ? "light" : "dark"; saveState(); applyTheme(); render(); };
      root.querySelector("#btn-export").onclick = () => {
        const blob = new Blob([JSON.stringify(state, null, 2)], { type: "application/json" });
        const url = URL.createObjectURL(blob);
        const a = document.createElement("a");
        a.href = url; a.download = "italia-anki-" + getTodayStr() + ".json"; a.click();
        URL.revokeObjectURL(url); showToast("Backup exported!");
      };
      root.querySelector("#inp-import").onchange = e => {
        const f = e.target.files && e.target.files[0]; if (!f) return;
        const r = new FileReader();
        r.onload = () => {
          try {
            const p = JSON.parse(r.result);
            if (!p || typeof p !== "object") throw new Error();
            state = Object.assign(cloneDefault(), p);
            saveState(); applyTheme(); render(); showToast("Backup restored!");
          } catch (err) { showToast("Invalid JSON file"); }
        };
        r.readAsText(f);
      };
      root.querySelector("#btn-reset").onclick = () => {
        const modal = document.getElementById("modal-root");
        if (!modal) return;
        modal.innerHTML = `
          <div class="sheet" style="padding:20px;text-align:center;">
            <div style="font-size:36px;margin-bottom:8px;">⚠️</div>
            <div style="font-size:18px;font-weight:800;margin-bottom:6px;">Reset All Progress?</div>
            <div style="font-size:12px;color:var(--muted);margin-bottom:18px;">This clears your streak, SRS intervals, and custom cards.</div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;">
              <button id="rs-no" class="btn btn-soft tap" style="padding:12px;">Cancel</button>
              <button id="rs-yes" class="btn tap" style="padding:12px;background:#C04851;color:#fff;">Yes, Reset</button>
            </div>
          </div>
        `;
        modal.classList.remove("hidden");
        modal.onclick = e => { if (e.target === modal) closeModal(); };
        modal.querySelector("#rs-no").onclick = closeModal;
        modal.querySelector("#rs-yes").onclick = () => {
          state = cloneDefault(); saveState(); applyTheme(); closeModal(); render(); showToast("Progress reset.");
        };
      };
    }

    /* =========================================================================
     * 13. PRONUNCIA ? BOTTOM SHEET (THIS CARD, SOUND RULES, ARTICLES & VERBS)
     * ========================================================================= */
    function closeModal() {
      const m = document.getElementById("modal-root");
      if (m) { m.classList.add("hidden"); m.innerHTML = ""; }
    }

    function openGuide(tab, card) {
      guideState.card = card;
      guideState.tab = (tab === "card" && card) ? "card" : (tab === "grammar" ? "grammar" : "rules");
      renderGuide();
    }

    function analyzeItalianCard(card) {
      const w = card.it.toLowerCase();
      const notes = [];
      const sp = splitArticle(card.it);
      if (sp.art) notes.push({ title: "Article: " + sp.art.trim(), desc: explainArticle(sp.art, sp.noun, card.pos) });
      if (/ch[ei]/.test(w)) notes.push({ title: "Hard CH", desc: "'ch' before e/i is always hard like 'k' in key." });
      if (/gh[ei]/.test(w)) notes.push({ title: "Hard GH", desc: "'gh' before e/i is always hard like 'g' in go." });
      if (/sc[ei]/.test(w)) notes.push({ title: "SC + e/i = 'SH'", desc: "Pronounced like 'sh' in shoe." });
      if (/(?<!s)c[ei]/.test(w) && !/ch[ei]/.test(w)) notes.push({ title: "Soft C", desc: "'c' before e/i sounds like 'ch' in cheese." });
      if (/g[ei]/.test(w) && !/gh[ei]/.test(w)) notes.push({ title: "Soft G", desc: "'g' before e/i sounds like 'j' in jam." });
      if (/gn/.test(w)) notes.push({ title: "GN Sound", desc: "Pronounced like 'ny' in canyon." });
      if (/gli/.test(w)) notes.push({ title: "GLI Sound", desc: "Pronounced like 'lli' in million." });
      if (/qu/.test(w)) notes.push({ title: "QU Sound", desc: "Always pronounced 'kw' as in quick." });
      if (/z/.test(w)) notes.push({ title: "Z / ZZ Sound", desc: "Pronounced like 'ts' in pizza or 'dz' in zero." });
      if (/([bcdfglmnpqrstvz])\1/.test(w)) notes.push({ title: "Double Consonant", desc: "Hold the doubled consonant slightly longer for natural rhythm." });
      if (/[àèéìòù]/.test(w)) notes.push({ title: "Written Accent", desc: "Stress falls directly on the accented final vowel." });
      return notes;
    }

    function renderGuide() {
      const modal = document.getElementById("modal-root");
      if (!modal) return;
      const { tab, card } = guideState;
      let content = "";

      if (tab === "card") {
        if (!card) {
          content = `<div class="center" style="padding:36px 12px;color:var(--muted);font-size:13px;">Reveal a flashcard first to analyze its Italian pronunciation &amp; article rules here.</div>`;
        } else {
          const notes = analyzeItalianCard(card);
          content = `
            <div class="col gap-2">
              <div class="ex-box between">
                <div>
                  <div class="serif" style="font-size:20px;font-weight:700;">${formatItalianWithArticle(card.it, card.pos)}</div>
                  <div style="font-size:12px;color:var(--muted);">${escHtml(card.stress)} · ${escHtml(card.en)}</div>
                </div>
                <button id="gd-play" class="btn btn-primary tap" style="padding:8px 12px;font-size:12px;">🔊 Hear</button>
              </div>
              ${notes.length ? notes.map(n => `
                <div class="card" style="padding:11px 13px;">
                  <div style="font-size:13px;font-weight:800;color:var(--accent);">${n.title}</div>
                  <div style="font-size:12px;color:var(--muted);margin-top:2px;line-height:1.4;">${n.desc}</div>
                </div>
              `).join("") : `<div class="card" style="font-size:12px;color:var(--muted);">Straightforward phonetic spelling! Every letter is pronounced cleanly.</div>`}
            </div>
          `;
        }
      } else if (tab === "rules") {
        content = `
          <div class="col gap-2">
            ${SOUND_RULES.map(r => `
              <button data-gsp="${r.ex}" class="gsp-btn card tap between" style="padding:11px 13px;text-align:left;cursor:pointer;">
                <div class="flex-1">
                  <div style="font-size:13px;font-weight:800;">${r.title}</div>
                  <div style="font-size:11px;color:var(--muted);margin-top:2px;">${r.sound}</div>
                </div>
                <div style="text-align:right;margin-left:8px;">
                  <div class="serif" style="font-size:15px;font-weight:700;color:var(--accent);">${r.ex} 🔊</div>
                  <div style="font-size:10px;color:var(--muted);">${r.py} (${r.en})</div>
                </div>
              </button>
            `).join("")}
          </div>
        `;
      } else {
        content = `
          <div class="col gap-3">
            <div class="card">
              <div style="font-size:12px;font-weight:800;color:var(--accent);margin-bottom:6px;">Definite Articles ("The")</div>
              <table class="ref-tbl">
                <thead><tr><th>Sg.</th><th>Pl.</th><th>When to Use</th></tr></thead>
                <tbody>
                  <tr><td><strong>il</strong></td><td><strong>i</strong></td><td>Masc. + standard consonant (il libro)</td></tr>
                  <tr><td><strong>lo</strong></td><td><strong>gli</strong></td><td>Masc. + s+cons, z, gn, ps (lo zaino)</td></tr>
                  <tr><td><strong>l'</strong></td><td><strong>gli</strong></td><td>Masc. + vowel (l'amico)</td></tr>
                  <tr><td><strong>la</strong></td><td><strong>le</strong></td><td>Fem. + consonant (la casa)</td></tr>
                  <tr><td><strong>l'</strong></td><td><strong>le</strong></td><td>Fem. + vowel (l'acqua)</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card">
              <div style="font-size:12px;font-weight:800;color:var(--olive);margin-bottom:6px;">Regular Present Tense Endings</div>
              <table class="ref-tbl">
                <thead><tr><th>Pronoun</th><th>-are</th><th>-ere</th><th>-ire</th></tr></thead>
                <tbody>
                  <tr><td>io</td><td>-o</td><td>-o</td><td>-o / -isco</td></tr>
                  <tr><td>tu</td><td>-i</td><td>-i</td><td>-i / -isci</td></tr>
                  <tr><td>lui / lei</td><td>-a</td><td>-e</td><td>-e / -isce</td></tr>
                  <tr><td>noi</td><td>-iamo</td><td>-iamo</td><td>-iamo</td></tr>
                  <tr><td>voi</td><td>-ate</td><td>-ete</td><td>-ite</td></tr>
                  <tr><td>loro</td><td>-ano</td><td>-ono</td><td>-ono / -iscono</td></tr>
                </tbody>
              </table>
            </div>
          </div>
        `;
      }

      modal.innerHTML = `
        <div class="sheet" style="height:86dvh;">
          <div style="padding:12px 16px 10px;border-bottom:1px solid var(--border);" class="shrink-0">
            <div class="between" style="margin-bottom:10px;">
              <div class="serif" style="font-size:18px;font-weight:700;color:var(--accent);">Pronuncia &amp; Grammatica</div>
              <button id="gd-close" class="btn btn-soft tap" style="width:32px;height:32px;border-radius:50%;font-size:12px;">✕</button>
            </div>
            <div class="seg seg-3">
              <button data-gt="card" class="gt-btn seg-btn ${tab === "card" ? "active" : ""}">This Card</button>
              <button data-gt="rules" class="gt-btn seg-btn ${tab === "rules" ? "active" : ""}">Sound Rules</button>
              <button data-gt="grammar" class="gt-btn seg-btn ${tab === "grammar" ? "active" : ""}">Articles &amp; Verbs</button>
            </div>
          </div>
          <div class="view-scroll no-sb pad" style="padding-top:12px;padding-bottom:24px;">${content}</div>
        </div>
      `;

      modal.classList.remove("hidden");
      modal.onclick = e => { if (e.target === modal) closeModal(); };
      modal.querySelector("#gd-close").onclick = closeModal;
      modal.querySelectorAll(".gt-btn").forEach(b => { b.onclick = () => { guideState.tab = b.dataset.gt; renderGuide(); }; });
      const bp = modal.querySelector("#gd-play");
      if (bp && card) bp.onclick = () => speakIT(card.it, 0.9);
      modal.querySelectorAll(".gsp-btn").forEach(b => { b.onclick = () => speakIT(b.dataset.gsp, 0.88); });
    }

    /* =========================================================================
     * 14. NAVIGATION, KEYBOARD SHORTCUTS & VIEWPORT INIT
     * ========================================================================= */
    document.querySelectorAll(".nav-btn").forEach(b => {
      b.onclick = () => { currentTab = b.dataset.nav; render(); };
    });

    document.addEventListener("keydown", e => {
      if (e.target && (e.target.tagName === "INPUT" || e.target.tagName === "SELECT")) return;
      const modal = document.getElementById("modal-root");
      if (modal && !modal.classList.contains("hidden")) {
        if (e.key === "Escape") closeModal();
        return;
      }
      if (!studySession && currentTab === "practice" && pracState.mode === "spell" && !pracState.spRes) {
        if (e.key === "Backspace") { pracState.spInput = pracState.spInput.slice(0, -1); render(); }
        else if (e.key === "Enter") { checkSpellSubmit(); }
        else if (e.key.length === 1 && /[a-zàèéìòù' ]/i.test(e.key)) { pracState.spInput += e.key.toLowerCase(); render(); }
        return;
      }
      if (!studySession) return;
      const card = studySession.queue[studySession.index];
      if (!card) return;
      if (e.code === "Space") {
        e.preventDefault();
        if (!studySession.revealed) { studySession.revealed = true; render(); }
      } else if (studySession.revealed) {
        if (["1","2","3","4"].includes(e.key)) handleStudyRate(Number(e.key));
        else if (e.key.toLowerCase() === "r") speakIT(card.it, 0.94);
      }
    });

    let rafId = null;
    const onResize = () => {
      if (rafId) cancelAnimationFrame(rafId);
      rafId = requestAnimationFrame(() => {
        if (!studySession && currentTab === "decks" && deckViewMode === "map") render();
      });
    };
    window.addEventListener("resize", onResize);
    if (window.visualViewport) window.visualViewport.addEventListener("resize", onResize);

    applyTheme();
    render();
  })();
  </script>
</body>
</html>
