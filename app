<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, viewport-fit=cover" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent" />
  <meta name="apple-mobile-web-app-title" content="My Baby" />
  <meta id="theme-color-meta" name="theme-color" content="#FAF7F2" />
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 180 180'%3E%3Crect width='180' height='180' rx='42' fill='%23C8553D'/%3E%3Cpath d='M90 134 C90 134 42 104 42 70 C42 52 56 40 72 40 C82 40 87 46 90 52 C93 46 98 40 108 40 C124 40 138 52 138 70 C138 104 90 134 90 134 Z' fill='%23FAF7F2'/%3E%3Crect x='66' y='74' width='16' height='10' rx='3' fill='%234A6B53'/%3E%3Crect x='82' y='74' width='16' height='10' rx='3' fill='%23FAF7F2' stroke='%23EAE2D7' stroke-width='1'/%3E%3Crect x='98' y='74' width='16' height='10' rx='3' fill='%23C8553D'/%3E%3C/svg%3E" />
  <link rel="apple-touch-icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 180 180'%3E%3Crect width='180' height='180' rx='42' fill='%23C8553D'/%3E%3Cpath d='M90 134 C90 134 42 104 42 70 C42 52 56 40 72 40 C82 40 87 46 90 52 C93 46 98 40 108 40 C124 40 138 52 138 70 C138 104 90 134 90 134 Z' fill='%23FAF7F2'/%3E%3Crect x='66' y='74' width='16' height='10' rx='3' fill='%234A6B53'/%3E%3Crect x='82' y='74' width='16' height='10' rx='3' fill='%23FAF7F2' stroke='%23EAE2D7' stroke-width='1'/%3E%3Crect x='98' y='74' width='16' height='10' rx='3' fill='%23C8553D'/%3E%3C/svg%3E" />
  <title>My Baby</title>
  <style>
    :root {
      --bg: #FAF7F2;
      --surface: #FFFFFF;
      --elev: #F2ECE2;
      --text: #231B17;
      --muted: #6F6258;
      --border: #EAE2D7;
      --accent: #C8553D;
      --accent-soft: rgba(200, 85, 61, 0.12);
      --olive: #4A6B53;
      --olive-soft: rgba(74, 107, 83, 0.14);
      --amber: #C5892A;
      --amber-soft: rgba(197, 137, 42, 0.15);
      --masc: #2563EB;
      --masc-soft: rgba(37, 99, 235, 0.12);
      --fem: #C8553D;
      --fem-soft: rgba(200, 85, 61, 0.12);
      --slate: #64748B;
      --slate-soft: rgba(100, 116, 139, 0.14);
      --shadow: 0 6px 20px rgba(35, 27, 23, 0.06);
      --sat: env(safe-area-inset-top, 0px);
      --sab: env(safe-area-inset-bottom, 0px);
      --font-sans: -apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      --font-serif: Georgia, "New York", "Times New Roman", serif;
    }

    html.dark {
      --bg: #181412;
      --surface: #231D1A;
      --elev: #2E2622;
      --text: #F7F1E8;
      --muted: #ABA095;
      --border: #3B322C;
      --accent: #E07A5F;
      --accent-soft: rgba(224, 122, 95, 0.16);
      --olive: #81B29A;
      --olive-soft: rgba(129, 178, 154, 0.16);
      --amber: #E2A94B;
      --amber-soft: rgba(226, 169, 75, 0.16);
      --masc: #60A5FA;
      --masc-soft: rgba(96, 165, 250, 0.16);
      --fem: #F07B67;
      --fem-soft: rgba(240, 123, 103, 0.16);
      --slate: #94A3B8;
      --slate-soft: rgba(148, 163, 184, 0.16);
      --shadow: 0 8px 24px rgba(0, 0, 0, 0.38);
    }

    * {
      box-sizing: border-box;
      -webkit-tap-highlight-color: transparent;
    }

    html, body {
      margin: 0;
      padding: 0;
      width: 100%;
      height: 100dvh;
      overflow: hidden;
      overscroll-behavior: none;
      background: var(--bg);
      color: var(--text);
      font-family: var(--font-sans);
      -webkit-text-size-adjust: 100%;
      user-select: none;
      -webkit-user-select: none;
    }

    @media (display-mode: standalone) {
      html, body {
        height: 100vh !important;
      }
    }

    #app {
      position: fixed;
      inset: 0;
      display: flex;
      flex-direction: column;
      overflow: hidden;
      overscroll-behavior: none;
      max-width: 520px;
      margin: 0 auto;
      background: var(--bg);
    }

    .serif { font-family: var(--font-serif); }
    .hidden { display: none !important; }
    .tap { touch-action: manipulation; cursor: pointer; transition: transform 0.1s ease, opacity 0.1s ease; }
    .tap:active { transform: scale(0.97); opacity: 0.85; }

    /* Header */
    .topbar {
      padding: max(12px, var(--sat)) 16px 10px;
      background: var(--bg);
      border-bottom: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      flex-shrink: 0;
    }

    .brand-title {
      font-family: var(--font-serif);
      font-size: 21px;
      font-weight: 700;
      letter-spacing: -0.02em;
      line-height: 1.1;
    }
    .brand-sub {
      font-size: 11px;
      color: var(--muted);
      font-weight: 700;
      letter-spacing: 0.04em;
      text-transform: uppercase;
      margin-top: 2px;
    }

    .icon-btn {
      min-height: 38px;
      min-width: 38px;
      padding: 0 11px;
      border-radius: 12px;
      border: 1px solid var(--border);
      background: var(--surface);
      color: var(--text);
      font-family: inherit;
      font-size: 13px;
      font-weight: 700;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 5px;
      touch-action: manipulation;
      cursor: pointer;
    }
    .icon-btn.accent {
      background: var(--accent-soft);
      border-color: transparent;
      color: var(--accent);
    }

    /* Main Scrollable Area */
    .main-view {
      flex: 1;
      min-height: 0;
      display: flex;
      flex-direction: column;
      overflow: hidden;
    }

    .scroll-area {
      flex: 1;
      min-height: 0;
      overflow-y: auto;
      -webkit-overflow-scrolling: touch;
      padding: 12px 16px 22px;
    }

    /* Segmented & Pills */
    .seg-wrap {
      display: grid;
      grid-template-columns: 1fr 1fr;
      background: var(--elev);
      border-radius: 14px;
      padding: 4px;
      gap: 4px;
    }
    .seg-wrap.three {
      grid-template-columns: 1fr 1fr 1fr;
    }
    .seg-btn {
      border: none;
      background: transparent;
      color: var(--muted);
      font-family: inherit;
      font-size: 13px;
      font-weight: 700;
      min-height: 38px;
      border-radius: 10px;
      touch-action: manipulation;
      cursor: pointer;
    }
    .seg-btn.active {
      background: var(--surface);
      color: var(--text);
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
    }

    .pill-row {
      display: flex;
      gap: 6px;
      overflow-x: auto;
      -webkit-overflow-scrolling: touch;
      scrollbar-width: none;
      padding: 2px 0;
      align-items: center;
    }
    .pill-row::-webkit-scrollbar { display: none; }

    .pill {
      flex-shrink: 0;
      border: 1px solid var(--border);
      background: var(--surface);
      color: var(--muted);
      font-family: inherit;
      font-size: 12px;
      font-weight: 700;
      padding: 7px 12px;
      border-radius: 999px;
      touch-action: manipulation;
      cursor: pointer;
    }
    .pill.active {
      background: var(--accent);
      border-color: var(--accent);
      color: #FFFFFF;
    }
    .streak-pill {
      flex-shrink: 0;
      background: var(--amber-soft);
      color: var(--amber);
      font-size: 12px;
      font-weight: 800;
      padding: 6px 10px;
      border-radius: 999px;
      margin-left: auto;
    }

    /* Cards */
    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 20px;
      padding: 16px;
      box-shadow: var(--shadow);
    }

    .deck-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 18px;
      padding: 13px 15px;
      margin-bottom: 10px;
      display: flex;
      flex-direction: column;
      gap: 9px;
      box-shadow: var(--shadow);
    }

    .deck-top {
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .deck-ico {
      width: 44px;
      height: 44px;
      border-radius: 14px;
      background: var(--elev);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 22px;
      flex-shrink: 0;
    }
    .deck-name {
      font-size: 15px;
      font-weight: 700;
      line-height: 1.25;
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .deck-sub {
      font-size: 12px;
      color: var(--muted);
      margin-top: 2px;
    }
    .egg-badge {
      font-size: 13px;
      padding: 2px 6px;
      border-radius: 999px;
      background: var(--elev);
    }
    .egg-badge.unlocked {
      background: var(--olive-soft);
    }

    .counters {
      display: flex;
      gap: 8px;
      font-size: 12px;
      font-weight: 800;
    }
    .cnt-new { color: var(--masc); }
    .cnt-lrn { color: var(--amber); }
    .cnt-due { color: var(--olive); }

    .pbar {
      width: 100%;
      height: 6px;
      border-radius: 999px;
      background: var(--elev);
      overflow: hidden;
    }
    .pbar-fill {
      height: 100%;
      background: var(--olive);
      border-radius: 999px;
      transition: width 0.25s ease;
    }

    /* Badges */
    .badge {
      display: inline-flex;
      align-items: center;
      padding: 3px 9px;
      border-radius: 999px;
      font-size: 11px;
      font-weight: 800;
      letter-spacing: 0.03em;
    }
    .badge-a1 { background: var(--olive-soft); color: var(--olive); }
    .badge-a2 { background: var(--amber-soft); color: var(--amber); }
    .badge-masc { background: var(--masc-soft); color: var(--masc); }
    .badge-fem { background: var(--fem-soft); color: var(--fem); }
    .badge-neut { background: var(--slate-soft); color: var(--slate); }

    /* Buttons */
    .btn {
      border: none;
      border-radius: 16px;
      font-family: inherit;
      font-weight: 700;
      font-size: 15px;
      min-height: 52px;
      padding: 0 16px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      touch-action: manipulation;
      cursor: pointer;
    }
    .btn-primary { background: var(--accent); color: #FFFFFF; width: 100%; }
    .btn-soft { background: var(--elev); color: var(--text); }
    .btn-outline { background: var(--surface); color: var(--text); border: 1px solid var(--border); }
    .btn-sm { min-height: 40px; padding: 0 12px; font-size: 13px; border-radius: 12px; }

    /* Study View */
    .study-prog {
      height: 4px;
      background: var(--elev);
      width: 100%;
      flex-shrink: 0;
    }
    .study-prog-fill {
      height: 100%;
      background: var(--accent);
      transition: width 0.25s ease;
    }

    .study-body {
      flex: 1;
      min-height: 0;
      overflow-y: auto;
      -webkit-overflow-scrolling: touch;
      padding: 14px 16px 16px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    .study-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 24px;
      padding: 22px 18px;
      box-shadow: var(--shadow);
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      gap: 10px;
    }

    .word-en {
      font-size: 28px;
      font-weight: 800;
      letter-spacing: -0.02em;
      line-height: 1.2;
      margin: 6px 0 2px;
    }
    .word-it {
      font-family: var(--font-serif);
      font-size: 32px;
      font-weight: 700;
      line-height: 1.15;
    }
    .word-it.c-m { color: var(--masc); }
    .word-it.c-f { color: var(--fem); }
    .word-it.c-n { color: var(--accent); }

    .phonetic {
      font-size: 15px;
      font-weight: 600;
      color: var(--muted);
      background: var(--elev);
      padding: 5px 12px;
      border-radius: 10px;
    }
    .grammar-note {
      font-size: 13px;
      color: var(--muted);
      font-weight: 600;
    }
    .audio-row {
      display: flex;
      gap: 8px;
      justify-content: center;
      margin-top: 4px;
      width: 100%;
    }
    .example-box {
      width: 100%;
      background: var(--elev);
      border-radius: 16px;
      padding: 13px 14px;
      text-align: left;
    }
    .ex-hi {
      color: var(--accent);
      background: var(--accent-soft);
      padding: 0 4px;
      border-radius: 5px;
      font-weight: 800;
    }
    .spotlight-box {
      width: 100%;
      background: var(--accent-soft);
      border: 1px solid rgba(200, 85, 61, 0.24);
      border-radius: 16px;
      padding: 13px 14px;
      text-align: left;
    }

    .study-footer {
      padding: 10px 16px max(12px, var(--sab));
      background: var(--bg);
      border-top: 1px solid var(--border);
      flex-shrink: 0;
    }

    .rate-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 8px;
    }
    .rate-btn {
      min-height: 54px;
      border: none;
      border-radius: 14px;
      color: #FFFFFF;
      font-family: inherit;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 2px;
      touch-action: manipulation;
      cursor: pointer;
    }
    .rate-btn strong { font-size: 14px; }
    .rate-btn span { font-size: 11px; opacity: 0.9; font-weight: 600; }
    .r-again { background: #C84B31; }
    .r-hard { background: #C5892A; }
    .r-good { background: #4A6B53; }
    .r-easy { background: #2563EB; }

    /* Scene Map */
    .map-shell {
      flex: 1;
      min-height: 0;
      display: flex;
      flex-direction: column;
      padding: 8px 16px 12px;
      gap: 8px;
      overflow: hidden;
    }
    .map-stage {
      flex: 1;
      min-height: 0;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 20px;
      overflow: auto;
      -webkit-overflow-scrolling: touch;
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .map-svg-wrap {
      width: 100%;
      height: 100%;
      min-height: 360px;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: transform 0.2s ease;
      transform-origin: center center;
    }
    .map-svg-wrap.zoomed {
      transform: scale(1.4);
      transform-origin: top left;
    }

    /* Bottom Navigation */
    #bottom-nav {
      background: var(--surface);
      border-top: 1px solid var(--border);
      padding: 6px 10px max(10px, var(--sab));
      flex-shrink: 0;
    }
    .nav-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 6px;
    }
    .nav-btn {
      background: none;
      border: none;
      color: var(--muted);
      font-family: inherit;
      min-height: 46px;
      border-radius: 12px;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 3px;
      font-size: 11px;
      font-weight: 700;
      touch-action: manipulation;
      cursor: pointer;
    }
    .nav-btn.active {
      color: var(--accent);
      background: var(--accent-soft);
    }

    /* Modals / Bottom Sheets */
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(15, 12, 10, 0.62);
      z-index: 50;
      display: flex;
      align-items: flex-end;
      justify-content: center;
    }
    .sheet {
      width: 100%;
      max-width: 520px;
      max-height: 88dvh;
      background: var(--surface);
      border-radius: 24px 24px 0 0;
      display: flex;
      flex-direction: column;
      overflow: hidden;
      padding-bottom: max(14px, var(--sab));
      box-shadow: 0 -10px 30px rgba(0, 0, 0, 0.28);
    }
    .sheet-head {
      padding: 14px 18px 10px;
      border-bottom: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-shrink: 0;
    }
    .sheet-body {
      padding: 14px 18px 18px;
      overflow-y: auto;
      -webkit-overflow-scrolling: touch;
      flex: 1;
      min-height: 0;
    }

    /* Inputs (16px to prevent iOS Safari auto-zoom) */
    input, select, textarea {
      width: 100%;
      min-height: 44px;
      padding: 10px 12px;
      border-radius: 12px;
      border: 1px solid var(--border);
      background: var(--elev);
      color: var(--text);
      font-family: inherit;
      font-size: 16px;
      outline: none;
    }
    input:focus, select:focus, textarea:focus {
      border-color: var(--accent);
    }

    /* Practice */
    .art-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 8px;
    }
    .accent-bar {
      display: grid;
      grid-template-columns: repeat(7, 1fr);
      gap: 6px;
      margin: 10px 0;
    }
    .acc-key {
      min-height: 44px;
      border-radius: 10px;
      border: 1px solid var(--border);
      background: var(--elev);
      color: var(--text);
      font-size: 18px;
      font-weight: 700;
      font-family: inherit;
      touch-action: manipulation;
      cursor: pointer;
    }
    .choice-btn {
      width: 100%;
      min-height: 52px;
      padding: 12px 14px;
      border-radius: 14px;
      border: 1px solid var(--border);
      background: var(--surface);
      color: var(--text);
      font-family: inherit;
      font-size: 15px;
      font-weight: 700;
      text-align: left;
      margin-bottom: 8px;
      touch-action: manipulation;
      cursor: pointer;
    }
    .choice-btn.ok { background: var(--olive-soft); border-color: var(--olive); color: var(--olive); }
    .choice-btn.bad { background: var(--accent-soft); border-color: var(--accent); color: var(--accent); }

    /* Easter Egg Vault Grid */
    .vault-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
      margin-top: 10px;
    }
    .vault-card {
      background: var(--elev);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 12px 10px;
      text-align: center;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 5px;
    }
    .vault-card.unlocked {
      background: var(--surface);
      border-color: var(--olive);
    }

    /* Full-Screen Easter Egg Celebration Overlay */
    #egg-overlay {
      position: fixed;
      inset: 0;
      z-index: 80;
      background: radial-gradient(circle at 50% 35%, #2D221E 0%, #140F0D 100%);
      color: #FAF7F2;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: space-between;
      padding: max(20px, var(--sat)) 20px max(22px, var(--sab));
      overflow: hidden;
    }
    .egg-particles {
      position: absolute;
      inset: 0;
      pointer-events: none;
      overflow: hidden;
    }
    .egg-particle {
      position: absolute;
      bottom: -30px;
      font-size: 24px;
      animation: floatUp linear infinite;
      opacity: 0;
    }
    .egg-stage {
      position: relative;
      z-index: 2;
      width: 100%;
      max-width: 340px;
      height: 270px;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .egg-caption-box {
      position: relative;
      z-index: 2;
      text-align: center;
      max-width: 360px;
    }
    .egg-actions {
      position: relative;
      z-index: 2;
      width: 100%;
      max-width: 360px;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
    }

    /* Easter Egg Custom Keyframes */
    @keyframes floatUp {
      0% { transform: translateY(0) rotate(0deg) scale(0.7); opacity: 0; }
      15% { opacity: 0.95; }
      85% { opacity: 0.9; }
      100% { transform: translateY(-92vh) rotate(360deg) scale(1.15); opacity: 0; }
    }
    @keyframes pancakeFlip {
      0%, 100% { transform: translateY(0) rotateX(0deg) scale(1); }
      45% { transform: translateY(-74px) rotateX(180deg) scale(1.06); }
      55% { transform: translateY(-74px) rotateX(180deg) scale(1.06); }
    }
    @keyframes baboonBounce {
      0%, 100% { transform: translateY(0) rotate(-4deg); }
      50% { transform: translateY(-22px) rotate(5deg); }
    }
    @keyframes lidLift {
      0%, 15% { transform: translateY(0) rotate(0deg); }
      45%, 85% { transform: translateY(-64px) rotate(-14deg); }
      100% { transform: translateY(0) rotate(0deg); }
    }
    @keyframes dumplingHop {
      0%, 100% { transform: translateY(0) scaleY(1); }
      40% { transform: translateY(-22px) scaleY(1.08); }
      60% { transform: translateY(0) scaleY(0.92); }
    }
    @keyframes bubblePop {
      0%, 100% { transform: scale(0.92) translateY(0); opacity: 0.85; }
      50% { transform: scale(1.05) translateY(-6px); opacity: 1; }
    }
    @keyframes vineSwing {
      0%, 100% { transform: rotate(-12deg); }
      50% { transform: rotate(12deg); }
    }
    @keyframes noseWobble {
      0%, 100% { transform: rotate(-10deg) scaleY(1); }
      30% { transform: rotate(14deg) scaleY(1.14); }
      60% { transform: rotate(-8deg) scaleY(0.94); }
    }
    @keyframes catBlink {
      0%, 42%, 48%, 100% { transform: scaleY(1); }
      45% { transform: scaleY(0.1); }
    }
    @keyframes tailWag {
      0%, 100% { transform: rotate(-10deg); }
      50% { transform: rotate(14deg); }
    }
    @keyframes brushScrub {
      0%, 100% { transform: translateX(-16px) rotate(-12deg); }
      50% { transform: translateX(18px) rotate(10deg); }
    }
    @keyframes sparklePulse {
      0%, 100% { transform: scale(0.6); opacity: 0.3; }
      50% { transform: scale(1.25); opacity: 1; }
    }
    @keyframes sniffWiggle {
      0%, 100% { transform: translateY(0) scale(1); }
      35% { transform: translateY(-5px) scale(1.08, 0.96); }
      70% { transform: translateY(2px) scale(0.98, 1.04); }
    }
    @keyframes steamDrift {
      0% { transform: translateY(6px); opacity: 0.2; }
      50% { transform: translateY(-10px); opacity: 0.9; }
      100% { transform: translateY(-24px); opacity: 0; }
    }

    .anim-pancake { animation: pancakeFlip 2.1s ease-in-out infinite; transform-origin: 150px 155px; }
    .anim-baboon { animation: baboonBounce 0.75s ease-in-out infinite; transform-origin: 150px 180px; }
    .anim-lid { animation: lidLift 2.6s ease-in-out infinite; transform-origin: 150px 120px; }
    .anim-dump1 { animation: dumplingHop 1.1s ease-in-out infinite; transform-origin: 110px 155px; }
    .anim-dump2 { animation: dumplingHop 1.1s ease-in-out 0.2s infinite; transform-origin: 150px 155px; }
    .anim-dump3 { animation: dumplingHop 1.1s ease-in-out 0.4s infinite; transform-origin: 190px 155px; }
    .anim-bubble1 { animation: bubblePop 2.2s ease-in-out infinite; transform-origin: 70px 60px; }
    .anim-bubble2 { animation: bubblePop 2.2s ease-in-out 0.6s infinite; transform-origin: 230px 55px; }
    .anim-vine { animation: vineSwing 2s ease-in-out infinite; transform-origin: 150px 15px; }
    .anim-nose { animation: noseWobble 0.85s ease-in-out infinite; transform-origin: 150px 135px; }
    .anim-blink { animation: catBlink 3s ease-in-out infinite; transform-origin: 150px 128px; }
    .anim-tail { animation: tailWag 1.4s ease-in-out infinite; transform-origin: 205px 185px; }
    .anim-brush { animation: brushScrub 0.9s ease-in-out infinite; transform-origin: 150px 135px; }
    .anim-sparkle { animation: sparklePulse 1.1s ease-in-out infinite; transform-origin: center; }
    .anim-sniff { animation: sniffWiggle 1.1s ease-in-out infinite; transform-origin: 150px 135px; }
    .anim-steam { animation: steamDrift 1.8s ease-out infinite; }

    /* Toast */
    #toast {
      position: fixed;
      left: 50%;
      bottom: calc(76px + var(--sab));
      transform: translateX(-50%);
      background: #231B17;
      color: #FAF7F2;
      padding: 10px 16px;
      border-radius: 999px;
      font-size: 13px;
      font-weight: 700;
      z-index: 95;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.28);
      pointer-events: none;
    }
  </style>
</head>
<body>
  <div id="app">
    <!-- Top Bar -->
    <header id="topbar" class="topbar">
      <div>
        <div class="brand-title">My Baby</div>
        <div class="brand-sub">Italiano Quotidiano</div>
      </div>
      <div style="display:flex;align-items:center;gap:6px;">
        <button id="btn-pronuncia" class="icon-btn accent tap" type="button">Pronuncia ?</button>
        <button id="btn-theme" class="icon-btn tap" type="button" aria-label="Toggle theme">☀️</button>
      </div>
    </header>

    <!-- Study Top Bar -->
    <header id="study-topbar" class="topbar hidden">
      <button id="btn-study-back" class="icon-btn tap" type="button">← Decks</button>
      <div style="text-align:center;min-width:0;flex:1;">
        <div id="study-deck-name" style="font-size:14px;font-weight:800;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">Deck</div>
        <div id="study-remaining" style="font-size:11px;color:var(--muted);font-weight:700;">0 left</div>
      </div>
      <button id="btn-study-pronuncia" class="icon-btn accent tap" type="button">Pronuncia ?</button>
    </header>

    <!-- Main View -->
    <main id="main-view" class="main-view"></main>

    <!-- Bottom Navigation -->
    <nav id="bottom-nav">
      <div class="nav-grid">
        <button class="nav-btn active tap" data-tab="decks" type="button">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="14" rx="3"/><path d="M7 20h10"/></svg>
          <span>Decks</span>
        </button>
        <button class="nav-btn tap" data-tab="practice" type="button">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/></svg>
          <span>Practice</span>
        </button>
        <button class="nav-btn tap" data-tab="browse" type="button">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
          <span>Browse</span>
        </button>
        <button class="nav-btn tap" data-tab="stats" type="button">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19h16"/><rect x="6" y="10" width="3" height="6" rx="1"/><rect x="11" y="6" width="3" height="10" rx="1"/><rect x="16" y="12" width="3" height="4" rx="1"/></svg>
          <span>Stats</span>
        </button>
      </div>
    </nav>
  </div>

  <div id="modal-root" class="hidden"></div>
  <div id="egg-overlay" class="hidden"></div>
  <div id="toast" class="hidden"></div>

  <script>
    (function () {
      "use strict";

      const STORAGE_KEY = "my_baby_italian_v1";

      const DECKS = [
        { id: 0, en: "Morning & Breakfast", it: "Mattina e Colazione", ico: "☕", egg: "scallion_pancakes" },
        { id: 1, en: "Commuting & Transport", it: "Trasporti e Strada", ico: "🚆", egg: "baboons" },
        { id: 2, en: "Work & Study", it: "Lavoro e Studio", ico: "💼", egg: null },
        { id: 3, en: "Restaurants & Cafés", it: "Ristorante e Bar", ico: "🍝", egg: "dumplings" },
        { id: 4, en: "Supermarket & Kitchen", it: "Supermercato e Cucina", ico: "🛒", egg: "taiwanese_mums" },
        { id: 5, en: "Sports & Fitness", it: "Sport e Palestra", ico: "🏋️", egg: "proboscis_monkeys" },
        { id: 6, en: "Evening & Bedtime", it: "Sera e Relax", ico: "🌙", egg: "cats" },
        { id: 7, en: "Home & Chores", it: "Casa e Faccende", ico: "🏠", egg: null },
        { id: 8, en: "Shopping & Errands", it: "Negozi e Commissioni", ico: "🛍️", egg: null },
        { id: 9, en: "Weather & Time", it: "Tempo e Stagioni", ico: "☀️", egg: null },
        { id: 10, en: "Health & Body", it: "Salute e Corpo", ico: "🩺", egg: "dentists_teeth" },
        { id: 11, en: "Social & Leisure", it: "Amici e Tempo Libero", ico: "🎉", egg: "big_asian_noses" }
      ];

      const EASTER_EGGS = {
        "scallion_pancakes": {
          key: "scallion_pancakes",
          deckId: 0,
          emoji: "🥞",
          name: "Scallion Pancakes",
          title: "Cong You Bing Unlocked!",
          caption: "Croccante come una frittella al cipollotto! Crispy flaky perfection!",
          particles: ["🥞", "🌿", "✨", "🔥", "💛"]
        },
        "baboons": {
          key: "baboons",
          deckId: 1,
          emoji: "🐒",
          name: "Baboon Squad",
          title: "Baboon Squad Approves!",
          caption: "I babbuini fanno il tifo per te! Coolest commuters in town!",
          particles: ["🍌", "🕶️", "⭐", "🐒", "🎉"]
        },
        "dumplings": {
          key: "dumplings",
          deckId: 3,
          emoji: "🥟",
          name: "Soup Dumplings",
          title: "Steaming Hot Victory!",
          caption: "Ravioli al vapore per festeggiare! Watch out for the hot broth!",
          particles: ["🥟", "🥢", "💨", "✨", "❤️"]
        },
        "taiwanese_mums": {
          key: "taiwanese_mums",
          deckId: 4,
          emoji: "🍈",
          name: "Taiwanese Mum",
          title: "Mamma Approves!",
          caption: "Hai già mangiato? Bevi acqua calda e mangia un po' di frutta!",
          particles: ["🍎", "🍈", "❤️", "✨", "🍊"]
        },
        "proboscis_monkeys": {
          key: "proboscis_monkeys",
          deckId: 5,
          emoji: "🐵",
          name: "Proboscis Monkeys",
          title: "Jungle Champion!",
          caption: "Le scimmie nasiche applaudono! Maximum bounce, maximum gains!",
          particles: ["🌴", "💪", "🍃", "⭐", "🐵"]
        },
        "cats": {
          key: "cats",
          deckId: 6,
          emoji: "🐱",
          name: "Cozy Cats",
          title: "Purr-fect Chapter!",
          caption: "I gatti fanno le fusa per te! Slow blinks and espresso nudges!",
          particles: ["🐾", "💖", "✨", "☕", "🐱"]
        },
        "dentists_teeth": {
          key: "dentists_teeth",
          deckId: 10,
          emoji: "🦷",
          name: "Gleaming Molar",
          title: "10/10 Enamel Shine!",
          caption: "Sorriso approvato dal dentista! Sparkling clean and cavity-free!",
          particles: ["🦷", "✨", "🪥", "💎", "⭐"]
        },
        "big_asian_noses": {
          key: "big_asian_noses",
          deckId: 11,
          emoji: "👃",
          name: "Legendary Nose",
          title: "Che Fiuto Leggendario!",
          caption: "A nose for Italian greatness! Sniffing out espresso, dumplings & roses!",
          particles: ["🌹", "☕", "🥟", "✨", "💖"]
        }
      };

      const PATTERNS = {
        "soft_c": { title: "Soft C (ce / ci)", rule: "C before E or I sounds like English CH in 'cheese'. Before A, O, U it stays hard like K.", ex: "cena (CHE-na), bici (BEE-chee), caffè (kaf-FÈ)" },
        "soft_g": { title: "Soft G (ge / gi)", rule: "G before E or I sounds like English J in 'jam'. Before A, O, U it stays hard like G in 'go'.", ex: "gelato (je-LA-to), giorno (JOR-no), gatto (GAT-to)" },
        "ch_gh": { title: "Hard CH / GH", rule: "Adding a silent H after C or G before E/I keeps the sound hard (K or G). Never pronounce the H!", ex: "chiave (KYA-ve), forchetta, colleghi, schiena" },
        "gn": { title: "The GN Sound", rule: "GN sounds like NY in 'canyon' (like Spanish ñ). Press the middle of your tongue to the roof of your mouth.", ex: "bagno (BA-nyo), montagna, sogno, spugna" },
        "gl": { title: "The GLI Sound", rule: "GLI before a vowel sounds like LLI in 'million'—soft, liquid, and smooth.", ex: "famiglia (fa-MEE-lya), biglietto, sveglia, tovagliolo" },
        "sc": { title: "Soft SC (sce / sci)", rule: "SC before E or I sounds like SH in 'shoe'. With H (sche/schi) or before A/O/U it sounds like SK.", ex: "pesce (PE-she), uscire, piscina, schiena" },
        "double": { title: "Double Consonants", rule: "Hold doubled consonants (tt, ll, pp, ff, rr) twice as long—they can completely change a word's meaning!", ex: "caffè, letto, doccia, palla (ball) vs pala (shovel)" },
        "zione": { title: "-zione = -tion", rule: "Nouns ending in -zione are ALWAYS feminine (la) and usually map straight to English -tion words.", ex: "la colazione, la stazione, la prenotazione" },
        "gender": { title: "Masculine -o / Feminine -a", rule: "Most -o nouns are masculine (il, pl. -i) and most -a nouns are feminine (la, pl. -e). Nouns in -e can be either!", ex: "il libro -> i libri, la casa -> le case" },
        "articles": { title: "il vs lo vs l'", rule: "Use l' before vowels (l'acqua, l'amico). Use lo before s+consonant, z, ps, gn (lo zaino, lo specchio). Use il for other masculine nouns.", ex: "il treno, lo spazzolino, l'ufficio, la borsa" },
        "reflexive": { title: "Reflexive Verbs (-si)", rule: "Verbs ending in -si mean doing something to yourself. Conjugate with mi, ti, si, ci, vi, si.", ex: "svegliarsi (mi sveglio), vestirsi (mi vesto), riposarsi" },
        "false_friend": { title: "False Friend Watch", rule: "Looks like an English word, but means something totally different in everyday Italian!", ex: "camera = bedroom (not camera), caldo = hot (not cold), libreria = bookstore" },
        "accent": { title: "Final Stress Accent", rule: "An accent mark on the final vowel (à, è, é, ì, ò, ù) forces the voice stress onto the very last syllable.", ex: "caffè, città, menù, più, perché" },
        "z_sound": { title: "Crisp Italian Z", rule: "Z sounds like TS (pizza, stazione) or DZ (zaino, pranzo)—never like English Z in 'zoo'.", ex: "colazione (TS), pranzo (DZ), zucchero (DZ)" },
        "fare_idiom": { title: "Everyday 'Fare' Idioms", rule: "Italian uses fare (to do/make) for daily routines where English says take, have, or go for.", ex: "fare la doccia, fare colazione, fare la spesa, fare una passeggiata" },
        "modal": { title: "Modal Verbs (Potere/Dovere/Volere)", rule: "Follow potere (can), dovere (must), or volere (want) directly with an infinitive verb—no 'to' needed!", ex: "Devo andare (I must go), Posso pagare? (Can I pay?)" },
        "invariable": { title: "Invariable Nouns", rule: "Accented nouns, foreign loanwords, and shortened words never change in the plural—only the article changes!", ex: "il caffè -> i caffè, il film -> i film, la foto -> le foto" },
        "irregular_pl": { title: "Tricky Gender-Flip Plurals", rule: "A handful of common masculine nouns turn feminine in the plural (ending in -a)!", ex: "l'uovo -> le uova, il braccio -> le braccia, il lenzuolo -> le lenzuola" }
      };

      // [id, deckId, level, en, it, pos, phon, form, exIt, exEn, pat, x, y]
      const BASE_WORDS = [
        // DECK 0: Morning & Breakfast
        [1,0,"A1","to wake up","svegliarsi","v","zve-LYAR-see","io mi sveglio, tu ti svegli","Di solito mi sveglio prima della sveglia, ma oggi faccio fatica.","I usually wake up before the alarm, but today it's a struggle.","reflexive",65,85],
        [2,0,"A1","alarm clock","la sveglia","f","la ZVE-lya","pl. le sveglie","Ho spento la sveglia due volte e ora sono in ritardo!","I turned off the alarm twice and now I'm late!","gl",145,75],
        [3,0,"A1","breakfast","la colazione","f","la ko-la-TSYÒ-ne","pl. le colazioni","Faccio sempre colazione al bar sotto casa prima di uscire.","I always have breakfast at the café downstairs before heading out.","zione",230,85],
        [4,0,"A1","coffee","il caffè","m","il kaf-FÈ","pl. i caffè","Senza un caffè caldo la mattina non riesco nemmeno a parlare.","Without a hot coffee in the morning I can't even talk.","accent",310,80],
        [5,0,"A1","milk","il latte","m","il LAT-te","uncountable","Mi scaldi un po' di latte per il cappuccino?","Could you warm up a bit of milk for the cappuccino?","double",70,175],
        [6,0,"A1","bread","il pane","m","il PA-ne","pl. i pani","Adoro l'odore del pane appena sfornato al mattino.","I love the smell of freshly baked bread in the morning.","gender",155,165],
        [7,0,"A1","butter","il burro","m","il BOOR-ro","uncountable","Spalmo un velo di burro sul pane tostato ancora caldo.","I spread a thin layer of butter on the still-warm toast.","double",240,175],
        [8,0,"A1","jam","la marmellata","f","la mar-mel-LA-ta","pl. le marmellate","Mia nonna prepara la marmellata di albicocche ogni estate.","My grandma makes apricot jam every summer.","double",315,170],
        [9,0,"A1","croissant","il cornetto","m","il kor-NET-to","pl. i cornetti","Buongiorno! Un cornetto al pistacchio e un caffè, grazie.","Good morning! A pistachio croissant and an espresso, thanks.","double",65,265],
        [10,0,"A1","cup / mug","la tazza","f","la TAT-tsa","pl. le tazze","Hai visto la mia tazza preferita? Quella verde a righe.","Have you seen my favorite mug? The green striped one.","z_sound",150,255],
        [11,0,"A1","shower","la doccia","f","la DOT-cha","pl. le docce","Faccio una doccia bollente così mi sveglio del tutto.","I'll take a piping hot shower so I wake up completely.","fare_idiom",235,265],
        [12,0,"A1","toothbrush","lo spazzolino","m","lo spat-tso-LEE-no","pl. gli spazzolini","Mi sono dimenticato lo spazzolino in valigia!","I left my toothbrush in the suitcase!","articles",310,260],
        [13,0,"A2","toothpaste","il dentifricio","m","il den-tee-FREE-cho","pl. i dentifrici","Il dentifricio è quasi finito, ricordiamoci di comprarlo.","The toothpaste is almost out, let's remember to buy some.","soft_c",70,355],
        [14,0,"A1","towel","l'asciugamano","m","la-shoo-ga-MA-no","pl. gli asciugamani","Appendo l'asciugamano sul termosifone così si asciuga subito.","I hang the towel on the radiator so it dries right away.","sc",155,345],
        [15,0,"A1","mirror","lo specchio","m","lo SPEK-kyo","pl. gli specchi","Lo specchio del bagno è tutto appannato dopo la doccia.","The bathroom mirror is all fogged up after the shower.","ch_gh",240,355],
        [16,0,"A1","to get dressed","vestirsi","v","ve-STEER-see","io mi vesto, tu ti vesti","Dammi cinque minuti, mi vesto al volo e scendo!","Give me five minutes, I'll get dressed in a flash and come down!","reflexive",315,350],
        [17,0,"A1","shirt","la camicia","f","la ka-MEE-cha","pl. le camicie","Oggi metto la camicia azzurra perché ho un colloquio.","Today I'm wearing my light-blue shirt because I have an interview.","soft_c",65,455],
        [18,0,"A1","shoes","le scarpe","pl","le SKAR-pe","sg. la scarpa","Metto le scarpe da ginnastica, oggi camminiamo tanto.","I'm putting on sneakers, we're walking a lot today.","gender",150,465],
        [19,0,"A2","fresh orange juice","la spremuta","f","la spre-MOO-ta","pl. le spremute","D'inverno una spremuta d'arancia fresca è una coccola.","In winter a fresh orange juice is a real treat.","gender",235,455],
        [20,0,"A1","keys","le chiavi","pl","le KYA-vee","sg. la chiave","Aspetta un attimo, non trovo più le chiavi di casa!","Wait a second, I can't find the house keys!","ch_gh",310,465],

        // DECK 1: Commuting & Transport
        [21,1,"A1","car","la macchina","f","la MAK-kee-na","pl. le macchine","Oggi piove forte, ti accompagno io in macchina.","It's raining hard today, I'll give you a ride by car.","ch_gh",65,85],
        [22,1,"A1","to drive","guidare","v","gwee-DA-re","io guido, tu guidi","In centro storico non mi piace guidare, preferisco camminare.","I don't like driving downtown, I'd rather walk.","modal",145,75],
        [23,1,"A1","bus","l'autobus","m","LOW-to-boos","pl. gli autobus","Corriamo! L'autobus sta già arrivando alla fermata!","Let's run! The bus is already pulling up to the stop!","invariable",230,85],
        [24,1,"A1","train","il treno","m","il TRE-no","pl. i treni","Il treno per Verona parte tra dieci minuti esatti.","The train to Verona leaves in exactly ten minutes.","gender",310,80],
        [25,1,"A1","station","la stazione","f","la sta-TSYÒ-ne","pl. le stazioni","Ci troviamo davanti alla stazione alle otto e mezza.","Let's meet in front of the station at eight-thirty.","zione",70,175],
        [26,1,"A1","ticket","il biglietto","m","il bee-LYET-to","pl. i biglietti","Ricordati di timbrare il biglietto prima di salire sul treno!","Remember to validate your ticket before boarding the train!","gl",155,165],
        [27,1,"A1","bus/tram stop","la fermata","f","la fer-MA-ta","pl. le fermate","Scusi, qual è la fermata giusta per andare in piazza?","Excuse me, which is the right stop to go to the square?","gender",240,175],
        [28,1,"A2","traffic","il traffico","m","il TRAF-fee-ko","uncountable","Alle sei di sera c'è sempre un traffico pazzesco in tangenziale.","At 6 PM there is always crazy traffic on the ring road.","double",315,170],
        [29,1,"A2","traffic light","il semaforo","m","il se-MA-fo-ro","pl. i semafori","Appena passa il semaforo, gira subito a destra.","Right after the traffic light, turn right immediately.","gender",65,265],
        [30,1,"A2","parking spot","il parcheggio","m","il par-KED-jo","pl. i parcheggi","Trovare parcheggio vicino al centro il sabato è un'impresa!","Finding parking near downtown on Saturday is a mission!","ch_gh",150,255],
        [31,1,"A1","bicycle","la bicicletta","f","la bee-chee-KLET-ta","pl. le biciclette","In primavera vado sempre al lavoro in bicicletta.","In spring I always bike to work.","soft_c",235,265],
        [32,1,"A1","street / road","la strada","f","la STRA-da","pl. le strade","Questa strada è chiusa per lavori, facciamo il giro lungo.","This road is closed for roadwork, let's take the long way around.","gender",310,260],
        [33,1,"A1","on foot","a piedi","phr","a PYE-dee","adverbial phrase","È vicinissimo, ci arriviamo a piedi in cinque minuti.","It's super close, we can get there on foot in five minutes.","gender",70,355],
        [34,1,"A2","delay","il ritardo","m","il ree-TAR-do","pl. i ritardi","Scusa il ritardo, il treno si è fermato per dieci minuti!","Sorry I'm late, the train stopped for ten minutes!","gender",155,345],
        [35,1,"A1","subway / metro","la metropolitana","f","la me-tro-po-lee-TA-na","short: la metro","Con la metropolitana eviti tutto il traffico dell'ora di punta.","With the subway you avoid all the rush-hour traffic.","gender",240,355],
        [36,1,"A2","gas / petrol","la benzina","f","la ben-DZEE-na","uncountable","Siamo quasi in riserva, fermiamoci a fare benzina.","We're almost on empty, let's stop to get gas.","z_sound",315,350],
        [37,1,"A2","platform","il binario","m","il bee-NA-ryo","pl. i binari","Controlla sul tabellone: il binario potrebbe essere cambiato.","Check the departures board: the platform might have changed.","gender",65,455],
        [38,1,"A1","to the right","a destra","phr","a DE-stra","direction","Dopo il ponte tieni la destra e vedi subito il bar.","After the bridge keep right and you'll spot the café right away.","gender",150,465],
        [39,1,"A1","to the left","a sinistra","phr","a see-NEE-stra","direction","La libreria è proprio lì a sinistra, accanto al fioraio.","The bookstore is right there on the left, next to the florist.","gender",235,455],
        [40,1,"A1","straight ahead","sempre dritto","phr","SEM-pre DRIT-to","direction","Vai sempre dritto per duecento metri, non puoi sbagliare.","Go straight ahead for two hundred meters, you can't miss it.","double",310,465],

        // DECK 2: Work & Study
        [41,2,"A1","work / job","il lavoro","m","il la-VÒ-ro","pl. i lavori","Finalmente ho finito il lavoro, ci vediamo per un aperitivo?","I finally finished work, shall we meet for aperitivo?","gender",65,85],
        [42,2,"A1","office","l'ufficio","m","loof-FEE-cho","pl. gli uffici","Vado in ufficio il martedì e il giovedì, gli altri giorni da casa.","I go into the office Tuesday and Thursday, other days from home.","articles",145,75],
        [43,2,"A1","colleague","il collega","m","il kol-LE-ga","f. la collega, pl. i colleghi","I miei colleghi sono simpaticissimi, pranziamo sempre insieme.","My colleagues are super friendly, we always have lunch together.","ch_gh",230,85],
        [44,2,"A1","boss","il capo","m","il KA-po","pl. i capi","Il capo ci ha offerto il caffè per festeggiare il contratto.","The boss treated us to coffee to celebrate the contract.","gender",310,80],
        [45,2,"A1","computer","il computer","m","il kom-PYOO-ter","pl. i computer","Il computer si è bloccato proprio prima di salvare il file!","The computer froze right before I saved the file!","invariable",70,175],
        [46,2,"A2","keyboard","la tastiera","f","la ta-STYE-ra","pl. le tastiere","Questa tastiera silenziosa è perfetta per scrivere la sera.","This quiet keyboard is perfect for typing in the evening.","gender",155,165],
        [47,2,"A2","screen","lo schermo","m","lo SKER-mo","pl. gli schermi","Dopo otto ore davanti allo schermo ho gli occhi stanchi.","After eight hours in front of the screen my eyes are tired.","articles",240,175],
        [48,2,"A1","desk","la scrivania","f","la skree-va-NEE-a","pl. le scrivanie","Metto una piantina sulla scrivania per dare un po' di colore.","I'll put a little plant on the desk to add some color.","gender",315,170],
        [49,2,"A2","meeting","la riunione","f","la ryoo-NYÒ-ne","pl. le riunioni","La riunione doveva durare mezz'ora ma è andata avanti un'ora!","The meeting was supposed to take half an hour but went on for an hour!","gender",65,265],
        [50,2,"A1","email","l'email","f","lee-MAYL","pl. le email","Ti ho appena mandato un'email con tutti i dettagli.","I just sent you an email with all the details.","invariable",150,255],
        [51,2,"A1","phone call","la chiamata","f","la kya-MA-ta","pl. le chiamate","Scusa, devo rispondere a questa chiamata di lavoro.","Sorry, I have to take this work call.","ch_gh",235,265],
        [52,2,"A2","project","il progetto","m","il pro-JET-to","pl. i progetti","Stiamo lavorando a un progetto nuovo davvero stimolante.","We're working on a really exciting new project.","soft_g",310,260],
        [53,2,"A2","break / pause","la pausa","f","la POW-za","pl. le pause","Facciamo una pausa caffè di dieci minuti? Ne ho proprio bisogno.","Shall we take a ten-minute coffee break? I really need one.","fare_idiom",70,355],
        [54,2,"A1","busy","occupato","adj","ok-koo-PA-to","f. occupata","Stamattina sono super occupato, ci sentiamo dopo pranzo!","This morning I'm super busy, let's catch up after lunch!","double",155,345],
        [55,2,"A1","tired","stanco","adj","STAN-ko","f. stanca","Sono stanco morto oggi, stasera divano e basta.","I'm dead tired today, tonight it's just the couch.","gender",240,355],
        [56,2,"A2","schedule / hours","l'orario","m","lo-RA-ryo","pl. gli orari","Per fortuna abbiamo un orario flessibile in azienda.","Luckily we have flexible hours at the company.","articles",315,350],
        [57,2,"A2","document","il documento","m","il do-koo-MEN-to","pl. i documenti","Devo firmare questo documento e rispedirlo entro stasera.","I have to sign this document and send it back by tonight.","modal",65,455],
        [58,2,"A1","pen","la penna","f","la PEN-na","pl. le penne","Mi presti una penna un secondo? La mia non scrive più.","Can you lend me a pen for a second? Mine stopped writing.","double",150,465],
        [59,2,"A2","notebook","il quaderno","m","il kwa-DER-no","pl. i quaderni","Segno sempre le parole nuove sul mio quaderno di italiano.","I always jot down new words in my Italian notebook.","gender",235,455],
        [60,2,"A2","salary","lo stipendio","m","lo stee-PEN-dyo","pl. gli stipendi","È arrivato lo stipendio! Stasera offro io la pizza.","Payday arrived! Tonight the pizza is on me.","articles",310,465],

        // DECK 3: Restaurants & Cafés
        [61,3,"A1","restaurant","il ristorante","m","il ree-sto-RAN-te","pl. i ristoranti","Conosco un ristorante piccolino dove fanno una pasta incredibile.","I know a tiny restaurant where they make incredible pasta.","gender",65,85],
        [62,3,"A1","menu","il menù","m","il me-NOO","pl. i menù","Possiamo dare un'occhiata al menù del giorno?","Could we take a look at today's menu?","accent",145,75],
        [63,3,"A1","waiter","il cameriere","m","il ka-me-RYE-re","f. la cameriera","Il cameriere ci ha consigliato un vino locale fantastico.","The waiter recommended a fantastic local wine to us.","gender",230,85],
        [64,3,"A1","table","il tavolo","m","il TA-vo-lo","pl. i tavoli","Buonasera, avreste un tavolo libero all'aperto per due?","Good evening, would you have a free outdoor table for two?","gender",310,80],
        [65,3,"A2","reservation","la prenotazione","f","la pre-no-ta-TSYÒ-ne","pl. le prenotazioni","Ho una prenotazione a nome Marco per le otto e mezza.","I have a reservation under Marco for eight-thirty.","zione",70,175],
        [66,3,"A1","to order","ordinare","v","or-dee-NA-re","io ordino, tu ordini","Siamo pronti per ordinare, prendiamo due primi e un contorno.","We're ready to order, we'll have two first courses and a side.","gender",155,165],
        [67,3,"A1","water","l'acqua","f","LAK-kwa","uncountable","Ci porta una bottiglia d'acqua naturale fresca, per favore?","Could you bring us a bottle of chilled still water, please?","articles",240,175],
        [68,3,"A2","sparkling","frizzante","adj","freet-TSAN-te","pl. frizzanti","Con la pizza bevo sempre acqua frizzante con una fetta di limone.","With pizza I always drink sparkling water with a slice of lemon.","z_sound",315,170],
        [69,3,"A1","wine","il vino","m","il VEE-no","pl. i vini","Questo vino rosso della Valpolicella è davvero morbido.","This red wine from Valpolicella is really smooth.","gender",65,265],
        [70,3,"A1","beer","la birra","f","la BEER-ra","pl. le birre","Dopo una giornata calda, una birra fresca ci sta benissimo!","After a hot day, a cold beer really hits the spot!","double",150,255],
        [71,3,"A2","appetizer","l'antipasto","m","lan-tee-PA-sto","pl. gli antipasti","Dividiamo un antipasto di bruschette al pomodoro?","Shall we share a tomato bruschetta appetizer?","articles",235,265],
        [72,3,"A1","first course","il primo","m","il PREE-mo","pl. i primi","Come primo scelgo i tortellini fatti in casa.","For the first course I'm choosing the homemade tortellini.","gender",310,260],
        [73,3,"A1","main course","il secondo","m","il se-KON-do","pl. i secondi","Sono già pieno, stasera salto il secondo e passo al dolce!","I'm already full, tonight I'm skipping the main and going to dessert!","sc",70,355],
        [74,3,"A2","side dish","il contorno","m","il kon-TOR-no","pl. i contorni","Prendo le verdure grigliate come contorno, grazie.","I'll have the grilled vegetables as a side dish, thanks.","gender",155,345],
        [75,3,"A1","dessert","il dolce","m","il DOL-che","pl. i dolci","C'è sempre spazio per un dolce, soprattutto se è tiramisù!","There's always room for dessert, especially if it's tiramisù!","soft_c",240,355],
        [76,3,"A1","the bill","il conto","m","il KON-to","pl. i conti","Scusi, quando può, ci porta il conto?","Excuse me, whenever you can, could you bring us the bill?","gender",315,350],
        [77,3,"A2","napkin","il tovagliolo","m","il to-va-LYÒ-lo","pl. i tovaglioli","Ops, mi è caduto il tovagliolo, me ne passa un altro?","Oops, I dropped my napkin, could you pass me another one?","gl",65,455],
        [78,3,"A1","lunch","il pranzo","m","il PRAN-dzo","pl. i pranzi","La domenica il pranzo in famiglia dura almeno tre ore!","On Sundays family lunch lasts at least three hours!","z_sound",150,465],
        [79,3,"A1","dinner","la cena","f","la CHE-na","pl. le cene","Stasera preparo io la cena, tu porta solo il vino!","Tonight I'm cooking dinner, you just bring the wine!","soft_c",235,455],
        [80,3,"A2","takeaway","da asporto","phr","da a-SPOR-to","phrase","Non ho voglia di cucinare, prendiamo due pizze da asporto.","I don't feel like cooking, let's grab two takeaway pizzas.","gender",310,465],

        // DECK 4: Supermarket & Kitchen
        [81,4,"A1","supermarket","il supermercato","m","il soo-per-mer-KA-to","pl. i supermercati","Passo al supermercato prima che chiuda, ti serve qualcosa?","I'm swinging by the supermarket before it closes, need anything?","gender",65,85],
        [82,4,"A1","grocery shopping","la spesa","f","la SPE-za","fare la spesa","Andare a fare la spesa quando hai fame è pericolosissimo!","Going grocery shopping when you're hungry is super dangerous!","fare_idiom",145,75],
        [83,4,"A2","shopping bag","la busta","f","la BOO-sta","pl. le buste","Ho portato le buste di tela da casa così non sprechiamo plastica.","I brought cloth bags from home so we don't waste plastic.","gender",230,85],
        [84,4,"A1","fruit","la frutta","f","la FROOT-ta","collective","D'estate compro sempre frutta di stagione al mercato rionale.","In summer I always buy seasonal fruit at the local market.","double",310,80],
        [85,4,"A1","vegetables","la verdura","f","la ver-DOO-ra","pl. le verdure","Ho comprato tanta verdura fresca per fare un bel minestrone.","I bought lots of fresh veggies to make a nice minestrone.","gender",70,175],
        [86,4,"A1","meat","la carne","f","la KAR-ne","uncountable","La carne dal macellaio di fiducia è tutta un'altra cosa.","Meat from the neighborhood butcher is on a whole different level.","gender",155,165],
        [87,4,"A1","fish","il pesce","m","il PE-she","pl. i pesci","Al mercato stamattina avevano del pesce freschissimo.","At the market this morning they had super fresh fish.","sc",240,175],
        [88,4,"A1","cheese","il formaggio","m","il for-MAD-jo","pl. i formaggi","Un po' di formaggio grattugiato sul risotto ci vuole sempre.","A bit of grated cheese on risotto is always a must.","soft_g",315,170],
        [89,4,"A1","egg","l'uovo","m","LWÒ-vo","pl. le uova (f.)","Per fare la carbonara servono uova freschissime e guanciale.","To make carbonara you need super fresh eggs and guanciale.","irregular_pl",65,265],
        [90,4,"A1","olive oil","l'olio d'oliva","m","LÒ-lyo do-LEE-va","uncountable","Un filo d'olio d'oliva a crudo trasforma qualsiasi piatto.","A drizzle of raw olive oil transforms any dish.","articles",150,255],
        [91,4,"A1","salt","il sale","m","il SA-le","uncountable","Assaggia il sugo: secondo te manca un pizzico di sale?","Taste the sauce: do you think it needs a pinch of salt?","gender",235,265],
        [92,4,"A1","sugar","lo zucchero","m","lo DZOOK-ke-ro","uncountable","Io il caffè lo bevo amaro, senza zucchero.","I drink my coffee bitter, without sugar.","z_sound",310,260],
        [93,4,"A1","bowl","la ciotola","f","la CHÒ-to-la","pl. le ciotole","Metti l'insalata nella ciotola grande così la condiamo bene.","Put the salad in the big bowl so we can dress it properly.","soft_c",70,355],
        [94,4,"A1","plate","il piatto","m","il PYAT-to","pl. i piatti","Questo piatto di pasta è così buono che faccio la scarpetta!","This plate of pasta is so good I'm mopping up the sauce with bread!","double",155,345],
        [95,4,"A1","knife","il coltello","m","il kol-TEL-lo","pl. i coltelli","Attento, quel coltello è appena stato affilato!","Careful, that knife was just sharpened!","double",240,355],
        [96,4,"A1","fork","la forchetta","f","la for-KET-ta","pl. le forchette","In Italia gli spaghetti si arrotolano solo con la forchetta.","In Italy spaghetti is twirled with just a fork.","ch_gh",315,350],
        [97,4,"A1","spoon","il cucchiaio","m","il kook-KYA-yo","pl. i cucchiai","Aggiungi due cucchiai di parmigiano e mescola subito.","Add two spoons of parmesan and stir right away.","ch_gh",65,455],
        [98,4,"A2","pot","la pentola","f","la PEN-to-la","pl. le pentole","L'acqua nella pentola bolle già, butto la pasta!","The water in the pot is already boiling, I'm dropping the pasta!","gender",150,465],
        [99,4,"A2","frying pan","la padella","f","la pa-DEL-la","pl. le padelle","Salta le zucchine in padella con uno spicchio d'aglio.","Sauté the zucchini in the pan with a clove of garlic.","double",235,455],
        [100,4,"A1","to cook","cucinare","v","koo-chee-NA-re","io cucino, tu cucini","Mi rilassa tantissimo cucinare mentre ascolto la radio.","Cooking while listening to the radio relaxes me so much.","soft_c",310,465],

        // DECK 5: Sports & Fitness
        [101,5,"A1","gym","la palestra","f","la pa-LE-stra","pl. le palestre","Vado in palestra presto così poi ho tutta la sera libera.","I go to the gym early so I have the whole evening free.","gender",65,85],
        [102,5,"A2","workout","l'allenamento","m","lal-le-na-MEN-to","pl. gli allenamenti","Che allenamento tostissimo oggi, ma mi sento pieno di energia!","What a tough workout today, yet I feel full of energy!","double",145,75],
        [103,5,"A1","to run","correre","v","KOR-re-re","io corro, tu corri","Quando corro lungo il fiume mi schiarisco subito le idee.","When I run along the river I clear my head right away.","double",230,85],
        [104,5,"A1","to swim","nuotare","v","nwo-TA-re","io nuoto, tu nuoti","Nuotare fa benissimo alla schiena dopo una giornata al computer.","Swimming is amazing for your back after a day at the computer.","gender",310,80],
        [105,5,"A1","swimming pool","la piscina","f","la pee-SHEE-na","pl. le piscine","La mattina presto la piscina è tranquilla e quasi vuota.","Early in the morning the pool is calm and almost empty.","sc",70,175],
        [106,5,"A2","climbing","l'arrampicata","f","lar-ram-pee-KA-ta","uncountable","L'arrampicata è come un puzzle: usi sia la testa che le braccia.","Climbing is like a puzzle: you use both your brain and your arms.","articles",155,165],
        [107,5,"A2","weights","i pesi","pl","ee PE-zee","sg. il peso","Oggi faccio pesi per le gambe, domani non riuscirò a fare le scale!","Today I'm doing leg weights, tomorrow I won't be able to climb stairs!","gender",240,175],
        [108,5,"A2","warm-up","il riscaldamento","m","il ree-skal-da-MEN-to","uncountable","Non saltare mai il riscaldamento se non vuoi farti male.","Never skip the warm-up if you don't want to get injured.","gender",315,170],
        [109,5,"A2","stretching","lo stretching","m","lo STRET-ching","uncountable","Dieci minuti di stretching alla fine fanno miracoli.","Ten minutes of stretching at the end works wonders.","articles",65,265],
        [110,5,"A1","water bottle","la borraccia","f","la bor-RAT-cha","pl. le borracce","Porto sempre la borraccia termica, tiene l'acqua gelata per ore.","I always bring my insulated bottle, it keeps water ice-cold for hours.","soft_c",150,255],
        [111,5,"A1","backpack","lo zaino","m","lo DZAI-no","pl. gli zaini","Ho già preparato lo zaino vicino alla porta per domani.","I already packed my backpack by the door for tomorrow.","articles",235,265],
        [112,5,"A2","locker room","lo spogliatoio","m","lo spo-lya-TÒ-yo","pl. gli spogliatoi","Ci vediamo fuori dallo spogliatoio tra dieci minuti!","See you outside the locker room in ten minutes!","gl",310,260],
        [113,5,"A1","t-shirt","la maglietta","f","la ma-LYET-ta","pl. le magliette","Ho portato una maglietta di ricambio perché sudo tantissimo.","I brought a spare t-shirt because I sweat a ton.","gl",70,355],
        [114,5,"A2","shorts","i pantaloncini","pl","ee pan-ta-lon-CHEE-nee","m. pl.","Con questo caldo si corre solo con i pantaloncini leggeri.","In this heat you can only run in lightweight shorts.","soft_c",155,345],
        [115,5,"A1","to rest","riposarsi","v","ree-po-ZAR-see","io mi riposo","Mi riposo due minuti, bevo un sorso d'acqua e riparto.","I'll rest two minutes, take a sip of water, and go again.","reflexive",240,355],
        [116,5,"A2","sweat","il sudore","m","il soo-DÒ-re","uncountable","Ho il sudore che mi scende negli occhi, passami l'asciugamano!","Sweat is dripping into my eyes, pass me the towel!","gender",315,350],
        [117,5,"A2","muscle","il muscolo","m","il MOO-sko-lo","pl. i muscoli","Sento i muscoli delle spalle un po' indolenziti, buon segno!","My shoulder muscles feel a bit sore—good sign!","gender",65,455],
        [118,5,"A1","soccer / football","il calcio","m","il KAL-cho","uncountable","Il giovedì sera giochiamo una partita di calcio a cinque tra amici.","On Thursday nights we play a five-a-side soccer game with friends.","soft_c",150,465],
        [119,5,"A2","mountain","la montagna","f","la mon-TA-nya","pl. le montagne","Domenica andiamo in montagna a respirare un po' d'aria fresca.","On Sunday we're heading to the mountains for some fresh air.","gn",235,455],
        [120,5,"A2","membership","l'abbonamento","m","lab-bo-na-MEN-to","pl. gli abbonamenti","Ho fatto l'abbonamento annuale così sono costretto ad andarci!","I got the annual membership so I'm forced to actually go!","double",310,465],

        // DECK 6: Evening & Bedtime
        [121,6,"A1","evening","la sera","f","la SE-ra","pl. le sere","La sera mi piace spegnere il telefono e staccare la spina.","In the evening I like turning off my phone and unplugging.","gender",65,85],
        [122,6,"A1","night","la notte","f","la NOT-te","pl. le notti","Stanotte ho dormito come un ghiro, non ho sentito nulla!","Last night I slept like a log, I didn't hear a thing!","double",145,75],
        [123,6,"A1","bed","il letto","m","il LET-to","pl. i letti","Non vedo l'ora di infilarmi nel letto con un buon libro.","I can't wait to crawl into bed with a good book.","double",230,85],
        [124,6,"A1","pillow","il cuscino","m","il koo-SHEE-no","pl. i cuscini","Appena appoggio la testa sul cuscino crollo dal sonno.","As soon as my head hits the pillow I'm out cold.","sc",310,80],
        [125,6,"A2","blanket","la coperta","f","la ko-PER-ta","pl. le coperte","Tira fuori la coperta pesante, stanotte fa freddino.","Pull out the heavy blanket, it's a bit chilly tonight.","gender",70,175],
        [126,6,"A2","bedsheet","il lenzuolo","m","il len-TSWÒ-lo","pl. le lenzuola (f.)","Non c'è niente di meglio delle lenzuola pulite appena cambiate.","There's nothing better than freshly changed clean sheets.","irregular_pl",155,165],
        [127,6,"A1","pajamas","il pigiama","m","il pee-JA-ma","pl. i pigiami","Appena entro in casa metto subito il pigiama comodo.","The second I walk through the door I put on my comfy pajamas.","soft_g",240,175],
        [128,6,"A1","to sleep","dormire","v","dor-MEE-re","io dormo, tu dormi","Se bevo un caffè dopo le cinque non riesco più a dormire.","If I drink coffee after five I can't sleep anymore.","modal",315,170],
        [129,6,"A2","to fall asleep","addormentarsi","v","ad-dor-men-TAR-see","io mi addormento","Mi sono addormentato a metà film, com'è andato a finire?","I fell asleep halfway through the movie, how did it end?","reflexive",65,265],
        [130,6,"A2","dream","il sogno","m","il SÒ-nyo","pl. i sogni","Stanotte ho fatto un sogno stranissimo che sembrava verissimo.","Last night I had the weirdest dream that felt totally real.","gn",150,255],
        [131,6,"A1","sofa / couch","il divano","m","il dee-VA-no","pl. i divani","Stasera niente programmi: solo divano, tisana e serie TV.","Tonight no plans: just couch, herbal tea, and a TV show.","gender",235,265],
        [132,6,"A1","television","la televisione","f","la te-le-vee-ZYÒ-ne","short: la TV","Accendi un attimo la televisione, vediamo le previsioni meteo.","Turn on the TV for a sec, let's check the weather forecast.","zione",310,260],
        [133,6,"A1","book","il libro","m","il LEE-bro","pl. i libri","Questo libro mi ha preso così tanto che non riesco a smettere.","This book hooked me so hard I can't put it down.","gender",70,355],
        [134,6,"A1","lamp","la lampada","f","la LAM-pa-da","pl. le lampade","Accendo la lampada calda sul comodino, crea una bella atmosfera.","I turn on the warm nightstand lamp, it creates a cozy vibe.","gender",155,345],
        [135,6,"A1","light","la luce","f","la LOO-che","pl. le luci","Amore, spegni tu la luce prima di venire a letto?","Babe, can you turn off the light before coming to bed?","soft_c",240,355],
        [136,6,"A1","phone","il telefono","m","il te-LE-fo-no","pl. i telefoni","Metto il telefono in modalità silenziosa così nessuno ci disturba.","I'm putting my phone on silent so nobody disturbs us.","gender",315,350],
        [137,6,"A2","charger","il caricabatterie","m","il ka-ree-ka-bat-te-REE-e","invariable","Ho il tre per cento di batteria, hai un caricabatterie?","I'm at three percent battery, do you have a charger?","invariable",65,455],
        [138,6,"A2","herbal tea","la tisana","f","la tee-ZA-na","pl. le tisane","Ti preparo una tisana alla camomilla e miele?","Shall I make you a chamomile and honey herbal tea?","gender",150,465],
        [139,6,"A2","quiet / silence","il silenzio","m","il see-LEN-tsyo","uncountable","Di notte in montagna c'è un silenzio che ti rigenera.","At night in the mountains there's a silence that recharges you.","z_sound",235,455],
        [140,6,"A1","bedroom","la camera","f","la KA-me-ra","pl. le camere","Apriamo un po' la finestra in camera prima di dormire.","Let's crack open the bedroom window before sleeping.","false_friend",310,465],

        // DECK 7: Home & Chores
        [141,7,"A1","house / home","la casa","f","la KA-za","pl. le case","Che bello tornare a casa dopo una giornata così intensa.","How nice to come home after such a hectic day.","gender",65,85],
        [142,7,"A1","kitchen","la cucina","f","la koo-CHEE-na","pl. le cucine","Alla fine alle feste finiscono sempre tutti in cucina!","At parties everyone always ends up hanging out in the kitchen!","soft_c",145,75],
        [143,7,"A1","bathroom","il bagno","m","il BA-nyo","pl. i bagni","Scusi, mi sa dire dov'è il bagno?","Excuse me, could you tell me where the restroom is?","gn",230,85],
        [144,7,"A1","living room","il soggiorno","m","il sod-JOR-no","pl. i soggiorni","Il soggiorno è luminosissimo, entra il sole tutto il pomeriggio.","The living room is super bright, sunlight pours in all afternoon.","soft_g",310,80],
        [145,7,"A1","window","la finestra","f","la fee-NE-stra","pl. le finestre","Chiudi la finestra che sta entrando un vento gelido!","Close the window, a freezing wind is blowing in!","gender",70,175],
        [146,7,"A1","door","la porta","f","la PÒR-ta","pl. le porte","Hai chiuso bene la porta a chiave prima di scendere?","Did you lock the door properly before coming downstairs?","gender",155,165],
        [147,7,"A1","chair","la sedia","f","la SE-dya","pl. le sedie","Avvicina una sedia, facciamo posto per tutti a tavola!","Pull up a chair, let's make room for everyone at the table!","gender",240,175],
        [148,7,"A1","fridge","il frigorifero","m","il free-go-REE-fe-ro","short: il frigo","Apro il frigorifero ogni dieci minuti sperando appaia qualcosa di buono.","I open the fridge every ten minutes hoping something tasty appears.","gender",315,170],
        [149,7,"A2","washing machine","la lavatrice","f","la la-va-TREE-che","pl. le lavatrici","La lavatrice ha finito, stendiamo i panni sul balcone?","The washing machine finished, shall we hang the laundry on the balcony?","soft_c",65,265],
        [150,7,"A1","to clean","pulire","v","poo-LEE-re","io pulisco, tu pulisci","Metto un po' di musica a palla così pulire casa è più divertente.","I blast some music so cleaning the house is actually fun.","gender",150,255],
        [151,7,"A1","to wash","lavare","v","la-VA-re","io lavo, tu lavi","Se tu cucini, poi lavo io tutte le pentole!","If you cook, I'll wash all the pots afterward!","gender",235,265],
        [152,7,"A2","trash / garbage","la spazzatura","f","la spat-tsa-TOO-ra","uncountable","Scendo un attimo a buttare la spazzatura, torno subito.","I'm popping downstairs to take out the trash, be right back.","z_sound",310,260],
        [153,7,"A2","soap","il sapone","m","il sa-PÒ-ne","pl. i saponi","Questo sapone alla lavanda lascia un profumo buonissimo.","This lavender soap leaves such a lovely scent.","gender",70,355],
        [154,7,"A2","sponge","la spugna","f","la SPOO-nya","pl. le spugne","Passa la spugna sul piano cottura così togliamo le macchie.","Wipe the stove with the sponge so we get the stains off.","gn",155,345],
        [155,7,"A2","broom","la scopa","f","la SKÒ-pa","pl. le scope","Ho fatto cadere le briciole, prendo subito la scopa.","I dropped crumbs everywhere, I'll grab the broom right away.","gender",240,355],
        [156,7,"A2","balcony","il balcone","m","il bal-KÒ-ne","pl. i balconi","Coltivo il basilico e il rosmarino sul balcone.","I grow basil and rosemary out on the balcony.","gender",315,350],
        [157,7,"A2","stairs","le scale","pl","le SKA-le","sg. la scala","Faccio sempre le scale a piedi, è un ottimo allenamento!","I always take the stairs on foot, it's a great workout!","gender",65,455],
        [158,7,"A2","elevator","l'ascensore","m","la-shen-SÒ-re","pl. gli ascensori","Con tutte queste buste pesanti prendiamo l'ascensore!","With all these heavy bags let's take the elevator!","sc",150,465],
        [159,7,"A2","rent","l'affitto","m","laf-FEET-to","pl. gli affitti","L'affitto in centro è caro, ma almeno non uso mai la macchina.","Rent downtown is pricey, but at least I never need a car.","double",235,455],
        [160,7,"A1","clean","pulito","adj","poo-LEE-to","f. pulita","Che soddisfazione vedere tutto pulito e in ordine!","How satisfying to see everything clean and tidy!","gender",310,465],

        // DECK 8: Shopping & Errands
        [161,8,"A1","shop / store","il negozio","m","il ne-GÒ-tsyo","pl. i negozi","In questa via ci sono tanti negozi artigianali bellissimi.","On this street there are so many lovely artisan shops.","z_sound",65,85],
        [162,8,"A1","price","il prezzo","m","il PRET-tso","pl. i prezzi","Mi piace molto, ma prima controlliamo il prezzo!","I really like it, but let's check the price first!","z_sound",145,75],
        [163,8,"A1","money","i soldi","pl","ee SÒL-dee","m. pl.","Non porto quasi mai molti soldi in tasca, pago sempre con il telefono.","I hardly ever carry much cash in my pocket, I always tap my phone.","gender",230,85],
        [164,8,"A1","card","la carta","f","la KAR-ta","pl. le carte","Posso pagare con la carta anche per un caffè?","Can I pay by card even for a single espresso?","modal",310,80],
        [165,8,"A2","cash","i contanti","pl","ee kon-TAN-tee","m. pl.","Al mercato del contadino meglio avere qualche euro in contanti.","At the farmers' market it's better to have a few euros in cash.","gender",70,175],
        [166,8,"A2","receipt","lo scontrino","m","lo skon-TREE-no","pl. gli scontrini","Tieni lo scontrino nel caso dovessimo cambiare taglia.","Keep the receipt in case we need to exchange the size.","articles",155,165],
        [167,8,"A1","to buy","comprare","v","kom-PRA-re","io compro, tu compri","Devo comprare un pensierino per il compleanno di Sara.","I need to buy a little gift for Sara's birthday.","gender",240,175],
        [168,8,"A1","to pay","pagare","v","pa-GA-re","io pago, tu paghi","No, oggi pago io! La prossima volta tocca a te.","No, today it's on me! Next time it's your turn.","gender",315,170],
        [169,8,"A2","checkout","la cassa","f","la KAS-sa","pl. le casse","Vado avanti alla cassa mentre tu prendi il pane.","I'll head to the checkout while you grab the bread.","double",65,265],
        [170,8,"A2","discount","lo sconto","m","lo SKÒN-to","pl. gli sconti","Con i saldi c'è il trenta per cento di sconto su tutto!","With the sales there's thirty percent off everything!","articles",150,255],
        [171,8,"A2","size","la taglia","f","la TA-lya","pl. le taglie","Scusi, avrebbe questo maglione di una taglia più grande?","Excuse me, would you have this sweater in one size larger?","gl",235,265],
        [172,8,"A1","jacket","la giacca","f","la JAK-ka","pl. le giacche","Porta una giacca leggera, la sera rinfresca sempre.","Bring a light jacket, it always cools down in the evening.","soft_g",310,260],
        [173,8,"A1","pants / trousers","i pantaloni","pl","ee pan-ta-LÒ-nee","m. pl.","Questi pantaloni di lino sono freschissimi d'estate.","These linen trousers are super breezy in summer.","gender",70,355],
        [174,8,"A1","pharmacy","la farmacia","f","la far-ma-CHEE-a","pl. le farmacie","La farmacia di turno è aperta anche la domenica.","The on-duty pharmacy is open on Sundays too.","soft_c",155,345],
        [175,8,"A1","bakery","il panificio","m","il pa-nee-FEE-cho","pl. i panifici","Quando passo davanti al panificio non resisto alla focaccia!","Whenever I walk past the bakery I can't resist the focaccia!","soft_c",240,355],
        [176,8,"A2","bookstore","la libreria","f","la lee-bre-REE-a","pl. le librerie","Entro in libreria per cinque minuti e ne esco dopo un'ora!","I pop into the bookstore for five minutes and come out an hour later!","false_friend",315,350],
        [177,8,"A1","post office","la posta","f","la PÒ-sta","pl. le poste","Ho prenotato il turno alla posta sull'app così non faccio fila.","I booked my post office ticket on the app so I skip the line.","gender",65,455],
        [178,8,"A1","bank","la banca","f","la BAN-ka","pl. le banche","Faccio quasi tutto online, vado in banca solo una volta l'anno.","I do almost everything online, I only visit the bank once a year.","ch_gh",150,465],
        [179,8,"A1","cheap","economico","adj","e-ko-NÒ-mee-ko","f. economica","Abbiamo trovato un posticino economico dove si mangia da dio.","We found a budget-friendly spot where the food is heavenly.","gender",235,455],
        [180,8,"A1","expensive","caro","adj","KA-ro","f. cara","Bellissimo quel cappotto, ma è un po' troppo caro per me.","That coat is gorgeous, but it's a bit too pricey for me.","gender",310,465],

        // DECK 9: Weather & Time
        [181,9,"A1","sun","il sole","m","il SÒ-le","uncountable","Che giornata splendida, c'è un sole che mette di buon umore!","What a gorgeous day, the sun puts you in such a good mood!","gender",65,85],
        [182,9,"A1","rain","la pioggia","f","la PYÒD-ja","pl. le piogge","Adoro il rumore della pioggia sui vetri quando sono al caldo.","I love the sound of rain on the windows when I'm cozy inside.","soft_g",145,75],
        [183,9,"A1","umbrella","l'ombrello","m","lom-BREL-lo","pl. gli ombrelli","Ogni volta che dimentico l'ombrello si mette a diluviare!","Every single time I forget my umbrella it starts pouring!","double",230,85],
        [184,9,"A1","wind","il vento","m","il VEN-to","pl. i venti","Tira un vento fortissimo oggi, tieni bene il cappello!","A super strong wind is blowing today, hold onto your hat!","gender",310,80],
        [185,9,"A1","cloud","la nuvola","f","la NOO-vo-la","pl. le nuvole","Non c'è nemmeno una nuvola in cielo, giornata perfetta!","There isn't a single cloud in the sky, perfect day!","gender",70,175],
        [186,9,"A1","hot / warm","caldo","adj","KAL-do","fa caldo","Oggi fa un caldo pazzesco, prendiamo un gelato?","It's insanely hot today, shall we grab a gelato?","false_friend",155,165],
        [187,9,"A1","cold","freddo","adj","FRED-do","fa freddo","Copriti bene con la sciarpa, fuori fa davvero freddo.","Bundle up with a scarf, it's genuinely cold outside.","double",240,175],
        [188,9,"A1","today","oggi","adv","ÒD-jee","adverb","Oggi non ho lezione, possiamo fare qualcosa di bello insieme!","Today I have no class, we can do something fun together!","soft_g",315,170],
        [189,9,"A1","tomorrow","domani","adv","do-MA-nee","adverb","Non pensarci più stasera, domani è un altro giorno.","Don't stress about it tonight, tomorrow is a new day.","gender",65,265],
        [190,9,"A1","yesterday","ieri","adv","YE-ree","adverb","Ieri sera abbiamo riso talmente tanto che mi faceva male la pancia!","Last night we laughed so hard my stomach hurt!","gender",150,255],
        [191,9,"A1","now","adesso","adv","a-DES-so","also: ora","Scusa, adesso non posso parlare, ti richiamo tra un quarto d'ora.","Sorry, I can't talk right now, I'll call you back in fifteen minutes.","double",235,265],
        [192,9,"A1","later","più tardi","phr","pyoo TAR-dee","adverbial phrase","Ti mando un messaggio più tardi appena so l'orario preciso.","I'll text you later as soon as I know the exact time.","accent",310,260],
        [193,9,"A1","early / soon","presto","adv","PRE-sto","adverb","Arrivo presto così prendo un bel posto vicino alla finestra.","I'll get there early so I can snag a nice window seat.","gender",70,355],
        [194,9,"A1","late","tardi","adv","TAR-dee","adverb","Si è fatto tardissimo, dobbiamo proprio scappare!","It got super late, we really have to run!","gender",155,345],
        [195,9,"A1","week","la settimana","f","la set-tee-MA-na","pl. le settimane","Questa settimana è volata, sembra ieri che era lunedì!","This week flew by, it feels like yesterday was Monday!","double",240,355],
        [196,9,"A1","month","il mese","m","il ME-ze","pl. i mesi","Il mese prossimo facciamo un bel weekend al mare.","Next month we're doing a lovely weekend by the sea.","gender",315,350],
        [197,9,"A1","year","l'anno","m","LAN-no","pl. gli anni","Quest'anno voglio parlare italiano con molta più sicurezza!","This year I want to speak Italian with way more confidence!","double",65,455],
        [198,9,"A1","hour / time","l'ora","f","LÒ-ra","pl. le ore","Che ora è? Mi sa che ho perso la cognizione del tempo.","What time is it? I think I completely lost track of time.","articles",150,465],
        [199,9,"A1","minute","il minuto","m","il mee-NOO-to","pl. i minuti","Cinque minuti e sono pronto, giuro!","Five minutes and I'm ready, I promise!","gender",235,455],
        [200,9,"A2","season","la stagione","f","la sta-JÒ-ne","pl. le stagioni","L'autunno è la mia stagione preferita per i colori dei boschi.","Autumn is my favorite season for the colors of the woods.","soft_g",310,465],

        // DECK 10: Health & Body
        [201,10,"A1","head","la testa","f","la TE-sta","pl. le teste","Ho un leggero mal di testa, forse ho bevuto poca acqua oggi.","I have a slight headache, maybe I didn't drink enough water today.","gender",65,85],
        [202,10,"A1","eye","l'occhio","m","LÒK-kyo","pl. gli occhi","Mi bruciano un po' gli occhi, meglio fare una pausa dallo schermo.","My eyes are stinging a bit, better take a break from the screen.","ch_gh",145,75],
        [203,10,"A1","mouth","la bocca","f","la BOK-ka","pl. le bocche","Mi viene l'acquolina in bocca solo a sentirne il profumo!","My mouth is watering just from smelling it!","double",230,85],
        [204,10,"A1","hand","la mano","f","la MA-no","pl. le mani","Ho le mani gelate, le scaldo attorno alla tazza di tè.","My hands are freezing, I'll warm them around the mug of tea.","gender",310,80],
        [205,10,"A1","arm","il braccio","m","il BRAT-cho","pl. le braccia (f.)","Dopo l'arrampicata non riesco nemmeno ad alzare le braccia!","After climbing I can't even lift my arms!","irregular_pl",70,175],
        [206,10,"A1","leg","la gamba","f","la GAM-ba","pl. le gambe","Ho camminato ventimila passi e ho le gambe a pezzi.","I walked twenty thousand steps and my legs are wrecked.","gender",155,165],
        [207,10,"A1","foot","il piede","m","il PYE-de","pl. i piedi","Queste scarpe nuove mi fanno venire male a un piede.","These new shoes are making one of my feet hurt.","gender",240,175],
        [208,10,"A2","back","la schiena","f","la SKYE-na","uncountable","Stare seduti tutto il giorno fa venire un bel mal di schiena.","Sitting all day really gives you a sore back.","ch_gh",315,170],
        [209,10,"A2","stomach","lo stomaco","m","lo STÒ-ma-ko","pl. gli stomaci","Ho mangiato troppo veloce e ora ho lo stomaco pesante.","I ate too fast and now my stomach feels heavy.","articles",65,265],
        [210,10,"A2","throat","la gola","f","la GÒ-la","uncountable","Un cucchiaino di miele con il limone calma subito la gola.","A teaspoon of honey with lemon soothes your throat right away.","gender",150,255],
        [211,10,"A1","doctor","il dottore","m","il dot-TÒ-re","f. la dottoressa","Il dottore mi ha detto di riposare e bere tanta acqua.","The doctor told me to rest and drink plenty of water.","double",235,265],
        [212,10,"A1","hospital","l'ospedale","m","lo-spe-DA-le","pl. gli ospedali","Per fortuna non era niente di grave e siamo usciti subito dall'ospedale.","Luckily it was nothing serious and we left the hospital right away.","articles",310,260],
        [213,10,"A1","medicine","la medicina","f","la me-dee-CHEE-na","pl. le medicine","Ricordati di prendere la medicina a stomaco pieno.","Remember to take the medicine on a full stomach.","soft_c",70,355],
        [214,10,"A2","fever","la febbre","f","la FEB-bre","uncountable","Mi sento fiacco, mi sa che mi sta salendo un po' di febbre.","I feel wiped out, I think I'm coming down with a bit of a fever.","double",155,345],
        [215,10,"A2","cold (illness)","il raffreddore","m","il raf-fred-DÒ-re","pl. i raffreddori","Con questo sbalzo di temperatura mi sono preso un raffreddore.","With this temperature swing I caught a cold.","double",240,355],
        [216,10,"A2","cough","la tosse","f","la TOS-se","uncountable","Questa tosse secca non mi lascia dormire bene.","This dry cough won't let me sleep properly.","double",315,350],
        [217,10,"A2","pain","il dolore","m","il do-LÒ-re","pl. i dolori","Con un po' di ghiaccio il dolore al ginocchio è diminuito subito.","With a bit of ice the knee pain eased up right away.","gender",65,455],
        [218,10,"A2","band-aid","il cerotto","m","il che-RÒT-to","pl. i cerotti","Mi sono tagliato con la carta, hai un cerotto in borsa?","I got a paper cut, do you have a band-aid in your bag?","soft_c",150,465],
        [219,10,"A1","well / healthy","bene","adv","BE-ne","adverb","Finalmente oggi mi sento di nuovo bene e pieno di forze!","Finally today I feel well again and full of energy!","gender",235,455],
        [220,10,"A1","sick / ill","malato","adj","ma-LA-to","f. malata","Quando sono malato voglio solo brodo caldo e coccole.","When I'm sick all I want is hot broth and cuddles.","gender",310,465],

        // DECK 11: Social & Leisure
        [221,11,"A1","friend","l'amico","m","la-MEE-ko","f. l'amica, pl. gli amici","Stasera esco a cena con un amico che non vedo da mesi.","Tonight I'm going to dinner with a friend I haven't seen in months.","articles",65,85],
        [222,11,"A1","family","la famiglia","f","la fa-MEE-lya","pl. le famiglie","A Natale ci ritroviamo tutta la famiglia intorno alla stessa tavola.","At Christmas the whole family gathers around the same table.","gl",145,75],
        [223,11,"A1","party","la festa","f","la FE-sta","pl. le feste","Abbiamo organizzato una festa a sorpresa in terrazzo!","We threw a surprise party out on the terrace!","gender",230,85],
        [224,11,"A1","music","la musica","f","la MOO-zee-ka","uncountable","Metti un po' di musica italiana mentre guidiamo verso il lago.","Put on some Italian music while we drive toward the lake.","gender",310,80],
        [225,11,"A1","movie / film","il film","m","il FEELM","pl. i film","Che film guardiamo stasera? Qualcosa di leggero e divertente!","What movie are we watching tonight? Something light and funny!","invariable",70,175],
        [226,11,"A1","cinema","il cinema","m","il CHEE-ne-ma","pl. i cinema","Al cinema prendo sempre i popcorn salati prima che inizi.","At the cinema I always grab salted popcorn before it starts.","soft_c",155,165],
        [227,11,"A1","park","il parco","m","il PAR-ko","pl. i parchi","Portiamo un telo al parco e facciamo un picnic al sole.","Let's bring a blanket to the park and have a picnic in the sun.","ch_gh",240,175],
        [228,11,"A2","walk / stroll","la passeggiata","f","la pas-sed-JA-ta","pl. le passeggiate","Dopo cena facciamo una passeggiata in centro per digerire!","After dinner let's take a stroll downtown to digest!","fare_idiom",315,170],
        [229,11,"A2","aperitivo","l'aperitivo","m","la-pe-ree-TEE-vo","pl. gli aperitivi","Il venerdì sera l'aperitivo in piazza è sacro!","On Friday evenings aperitivo in the square is sacred!","articles",65,265],
        [230,11,"A1","to go out","uscire","v","oo-SHEE-re","io esco, tu esci, lui esce","Che ne dici di uscire a bere qualcosa verso le nove?","What do you say to going out for a drink around nine?","sc",150,255],
        [231,11,"A1","to talk / speak","parlare","v","par-LA-re","io parlo, tu parli","Con te posso parlare per ore senza accorgermi del tempo.","With you I can talk for hours without noticing the time.","gender",235,265],
        [232,11,"A1","to laugh","ridere","v","REE-de-re","io rido, tu ridi","Mi fai sempre ridere anche nelle giornate più pesanti.","You always make me laugh even on the toughest days.","gender",310,260],
        [233,11,"A2","trip / travel","il viaggio","m","il VYAD-jo","pl. i viaggi","Stiamo già programmando il prossimo viaggio insieme!","We're already planning our next trip together!","soft_g",70,355],
        [234,11,"A1","sea / beach","il mare","m","il MA-re","pl. i mari","Appena arriva giugno ho una voglia matta di andare al mare.","As soon as June arrives I'm dying to go to the sea.","gender",155,345],
        [235,11,"A1","city","la città","f","la cheet-TA","pl. le città","Questa città di sera con le luci accese è una magia.","This city at night with all the lights on is pure magic.","accent",240,355],
        [236,11,"A1","museum","il museo","m","il moo-ZE-o","pl. i musei","La prima domenica del mese molti musei sono gratuiti.","On the first Sunday of the month many museums are free.","gender",315,350],
        [237,11,"A2","concert","il concerto","m","il kon-CHER-to","pl. i concerti","Ho ancora la voce rauca dal concerto di ieri sera!","My voice is still hoarse from last night's concert!","soft_c",65,455],
        [238,11,"A1","photo","la foto","f","la FÒ-to","pl. le foto","Facciamoci una foto qui con il tramonto dietro!","Let's snap a photo here with the sunset behind us!","invariable",150,465],
        [239,11,"A1","gift / present","il regalo","m","il re-GA-lo","pl. i regali","Non dovevi disturbarti, grazie mille per questo regalo bellissimo!","You shouldn't have, thank you so much for this gorgeous gift!","gender",235,455],
        [240,11,"A1","happy","felice","adj","fe-LEE-che","pl. felici","Sono davvero felice quando passiamo il weekend insieme.","I'm truly happy when we spend the weekend together.","soft_c",310,465]
      ];

      // App State
      let state = {
        theme: "light",
        tab: "decks",
        deckMode: "cards",
        levelFilter: "ALL",
        mapDeck: 0,
        mapZoom: false,
        mapFilter: "all",
        mapCue: "en",
        practiceMode: "articles",
        browseQuery: "",
        browseDeck: "ALL",
        progress: {},
        customWords: [],
        unlockedEggs: [],
        eggSound: true,
        vaultPreview: false,
        streak: 0,
        lastStudyDate: "",
        totalReviews: 0
      };

      let studySession = null;
      let practiceState = { card: null, answered: false, choices: [], feedback: "" };
      let itVoice = null;
      let audioCtx = null;

      function loadState() {
        try {
          const raw = window.localStorage.getItem(STORAGE_KEY);
          if (raw) {
            const p = JSON.parse(raw);
            if (p && typeof p === "object") {
              state = Object.assign(state, p);
              if (!state.progress || typeof state.progress !== "object") state.progress = {};
              if (!Array.isArray(state.customWords)) state.customWords = [];
              if (!Array.isArray(state.unlockedEggs)) state.unlockedEggs = [];
            }
          }
        } catch (e) {}
      }

      function saveState() {
        try {
          window.localStorage.setItem(STORAGE_KEY, JSON.stringify({
            theme: state.theme,
            levelFilter: state.levelFilter,
            progress: state.progress,
            customWords: state.customWords,
            unlockedEggs: state.unlockedEggs,
            eggSound: state.eggSound,
            streak: state.streak,
            lastStudyDate: state.lastStudyDate,
            totalReviews: state.totalReviews
          }));
        } catch (e) {}
      }

      function allWords() {
        return BASE_WORDS.concat(state.customWords || []);
      }

      function getWordById(id) {
        return allWords().find(function (w) { return w[0] === id; }) || null;
      }

      // Reliable iOS Audio & Web Audio Chime
      function unlockAudio() {
        try {
          const AC = window.AudioContext || window.webkitAudioContext;
          if (!AC) return null;
          if (!audioCtx) audioCtx = new AC();
          if (audioCtx.state === "suspended") audioCtx.resume();
          return audioCtx;
        } catch (e) {
          return null;
        }
      }

      function playCelebrationChime() {
        if (!state.eggSound) return;
        const ctx = unlockAudio();
        if (!ctx) return;
        try {
          const now = ctx.currentTime;
          const notes = [523.25, 659.25, 783.99, 1046.5];
          notes.forEach(function (freq, i) {
            const osc = ctx.createOscillator();
            const gain = ctx.createGain();
            osc.type = "triangle";
            osc.frequency.setValueAtTime(freq, now + i * 0.11);
            gain.gain.setValueAtTime(0.001, now + i * 0.11);
            gain.gain.exponentialRampToValueAtTime(0.16, now + i * 0.11 + 0.03);
            gain.gain.exponentialRampToValueAtTime(0.001, now + i * 0.11 + 0.34);
            osc.connect(gain);
            gain.connect(ctx.destination);
            osc.start(now + i * 0.11);
            osc.stop(now + i * 0.11 + 0.36);
          });
        } catch (e) {}
      }

      function pickItalianVoice() {
        if (!("speechSynthesis" in window)) return null;
        try {
          const list = window.speechSynthesis.getVoices() || [];
          const itList = list.filter(function (v) { return (v.lang || "").toLowerCase().indexOf("it") === 0; });
          itVoice = itList.find(function (v) { return /alice|federica|luca|enhanced|premium/i.test(v.name || ""); })
            || itList.find(function (v) { return v.lang === "it-IT" || v.lang === "it_IT"; })
            || itList[0]
            || null;
          return itVoice;
        } catch (e) {
          return null;
        }
      }

      function speakItalian(text, rate) {
        if (!text || !("speechSynthesis" in window)) return;
        unlockAudio();
        try {
          window.speechSynthesis.cancel();
          const voice = pickItalianVoice();
          const utt = new SpeechSynthesisUtterance(text);
          utt.lang = "it-IT";
          if (voice) utt.voice = voice;
          utt.rate = rate || 1.0;
          window.speechSynthesis.speak(utt);
        } catch (e) {}
      }

      function applyTheme() {
        const dark = state.theme === "dark";
        document.documentElement.classList.toggle("dark", dark);
        const meta = document.getElementById("theme-color-meta");
        if (meta) meta.setAttribute("content", dark ? "#181412" : "#FAF7F2");
        const btn = document.getElementById("btn-theme");
        if (btn) btn.textContent = dark ? "🌙" : "☀️";
      }

      let toastTimer = null;
      function showToast(msg) {
        const el = document.getElementById("toast");
        if (!el) return;
        el.textContent = msg;
        el.classList.remove("hidden");
        if (toastTimer) clearTimeout(toastTimer);
        toastTimer = setTimeout(function () { el.classList.add("hidden"); }, 2200);
      }

      function esc(str) {
        return String(str == null ? "" : str)
          .replace(/&/g, "&amp;")
          .replace(/</g, "&lt;")
          .replace(/>/g, "&gt;")
          .replace(/"/g, "&quot;");
      }

      function highlightExample(exIt, targetIt) {
        const safeEx = esc(exIt);
        const clean = (targetIt || "").replace(/^(il|lo|la|gli|le|i)\s+/i, "").replace(/^l'/i, "").trim();
        if (!clean || clean.length < 3) return safeEx;
        const stem = clean.length > 5 ? clean.slice(0, clean.length - 1) : clean;
        try {
          const re = new RegExp("(" + stem.replace(/[.*+?^${}()|[\]\\]/g, "\\$&") + "[a-zàèéìòù']*)", "i");
          return safeEx.replace(re, "<span class=\"ex-hi\">$1</span>");
        } catch (e) {
          return safeEx;
        }
      }

      // SM-2
      function getCardState(id) {
        return state.progress[id] || { reps: 0, interval: 0, ease: 2.5, due: 0 };
      }
      function getMasteryStatus(id) {
        const p = state.progress[id];
        if (!p || p.reps === 0) return "new";
        if (p.interval >= 6) return "mastered";
        return "learning";
      }
      function isDue(id) {
        const p = state.progress[id];
        if (!p) return false;
        return p.due <= Date.now();
      }
      function previewInterval(id, q) {
        const p = getCardState(id);
        if (q === 1) return "< 1m";
        if (q === 2) return p.reps === 0 ? "12h" : Math.max(1, Math.round(p.interval * 1.2)) + "d";
        if (q === 3) return p.reps === 0 ? "1d" : (p.reps === 1 ? "6d" : Math.round(p.interval * p.ease) + "d");
        return p.reps === 0 ? "4d" : Math.round(p.interval * p.ease * 1.3) + "d";
      }

      function rateCard(id, q) {
        const p = Object.assign({}, getCardState(id));
        const now = Date.now();
        const dayMs = 86400000;
        if (q === 1) {
          p.reps = 0; p.interval = 0; p.ease = Math.max(1.3, p.ease - 0.2); p.due = now + 60000;
        } else if (q === 2) {
          p.reps = Math.max(1, p.reps);
          p.interval = p.interval < 1 ? 0.5 : Math.max(1, Math.round(p.interval * 1.2));
          p.ease = Math.max(1.3, p.ease - 0.15);
          p.due = now + p.interval * dayMs;
        } else if (q === 3) {
          p.interval = p.reps === 0 ? 1 : (p.reps === 1 ? 6 : Math.round(p.interval * p.ease));
          p.reps += 1;
          p.due = now + p.interval * dayMs;
        } else {
          p.interval = p.reps === 0 ? 4 : Math.round(p.interval * p.ease * 1.3);
          p.reps += 1;
          p.ease = Math.min(3.0, p.ease + 0.15);
          p.due = now + p.interval * dayMs;
        }
        state.progress[id] = p;
        state.totalReviews = (state.totalReviews || 0) + 1;
        const today = new Date().toISOString().slice(0, 10);
        if (state.lastStudyDate !== today) {
          const yest = new Date(Date.now() - dayMs).toISOString().slice(0, 10);
          state.streak = state.lastStudyDate === yest ? (state.streak + 1) : 1;
          state.lastStudyDate = today;
        }
        saveState();
      }

      function parseArticle(italian) {
        const s = (italian || "").trim();
        const m = s.match(/^(il|lo|la|gli|le|i)\s+(.+)$/i);
        if (m) return { art: m[1].toLowerCase(), noun: m[2] };
        const m2 = s.match(/^(l')(.+)$/i);
        if (m2) return { art: "l'", noun: m2[2] };
        return null;
      }

      function getPosBadge(w) {
        const pos = w[5];
        const parsed = parseArticle(w[4]);
        if (pos === "m") return { label: parsed ? parsed.art + " · Masc" : "Masculine", cls: "badge-masc", color: "c-m" };
        if (pos === "f") return { label: parsed ? parsed.art + " · Fem" : "Feminine", cls: "badge-fem", color: "c-f" };
        if (pos === "pl") return { label: parsed ? parsed.art + " · Plural" : "Plural", cls: "badge-masc", color: "c-m" };
        if (pos === "v") return { label: "Verb", cls: "badge-neut", color: "c-n" };
        if (pos === "adj") return { label: "Adjective", cls: "badge-neut", color: "c-n" };
        if (pos === "adv") return { label: "Adverb", cls: "badge-neut", color: "c-n" };
        return { label: "Phrase", cls: "badge-neut", color: "c-n" };
      }

      // Main Router
      function render() {
        const main = document.getElementById("main-view");
        const topbar = document.getElementById("topbar");
        const studyTop = document.getElementById("study-topbar");
        const bottomNav = document.getElementById("bottom-nav");
        if (!main || !topbar || !studyTop || !bottomNav) return;

        if (studySession) {
          topbar.classList.add("hidden");
          studyTop.classList.remove("hidden");
          bottomNav.classList.add("hidden");
          renderStudy(main);
          return;
        }

        topbar.classList.remove("hidden");
        studyTop.classList.add("hidden");
        bottomNav.classList.remove("hidden");

        document.querySelectorAll(".nav-btn").forEach(function (b) {
          b.classList.toggle("active", b.getAttribute("data-tab") === state.tab);
        });

        if (state.tab === "decks") renderDecks(main);
        else if (state.tab === "practice") renderPractice(main);
        else if (state.tab === "browse") renderBrowse(main);
        else if (state.tab === "stats") renderStats(main);
      }

      // 1. DECKS TAB
      function renderDecks(container) {
        const words = allWords().filter(function (w) {
          return state.levelFilter === "ALL" || w[2] === state.levelFilter;
        });

        let html = "<div style=\"padding:10px 16px 6px;flex-shrink:0;display:flex;flex-direction:column;gap:8px;\">";
        html += "<div class=\"seg-wrap\">";
        html += "<button class=\"seg-btn tap " + (state.deckMode === "cards" ? "active" : "") + "\" data-dmode=\"cards\" type=\"button\">Cards</button>";
        html += "<button class=\"seg-btn tap " + (state.deckMode === "map" ? "active" : "") + "\" data-dmode=\"map\" type=\"button\">Scene Map</button>";
        html += "</div>";

        if (state.deckMode === "cards") {
          html += "<div class=\"pill-row\">";
          ["ALL", "A1", "A2"].forEach(function (lv) {
            html += "<button class=\"pill tap " + (state.levelFilter === lv ? "active" : "") + "\" data-lv=\"" + lv + "\" type=\"button\">" + (lv === "ALL" ? "All (" + allWords().length + ")" : lv) + "</button>";
          });
          html += "<span class=\"streak-pill\">🔥 " + state.streak + "d</span>";
          html += "</div></div>";

          html += "<div class=\"scroll-area\">";
          DECKS.forEach(function (d) {
            const dw = words.filter(function (w) { return w[1] === d.id; });
            let nNew = 0, nLrn = 0, nDue = 0, nMast = 0;
            dw.forEach(function (w) {
              const st = getMasteryStatus(w[0]);
              if (st === "new") nNew++;
              else if (st === "learning") nLrn++;
              else nMast++;
              if (isDue(w[0])) nDue++;
            });
            const pct = dw.length ? Math.round(((nLrn + nMast) / dw.length) * 100) : 0;
            let eggHTML = "";
            if (d.egg) {
              const unlocked = state.unlockedEggs.indexOf(d.egg) >= 0;
              const eggObj = EASTER_EGGS[d.egg];
              eggHTML = "<span class=\"egg-badge " + (unlocked ? "unlocked" : "") + "\" title=\"" + (unlocked ? esc(eggObj.name) : "Hidden Easter Egg") + "\">" + (unlocked ? eggObj.emoji : "🥚") + "</span>";
            }

            html += "<div class=\"deck-card tap\" data-start-deck=\"" + d.id + "\">";
            html += "<div class=\"deck-top\">";
            html += "<div class=\"deck-ico\">" + d.ico + "</div>";
            html += "<div style=\"flex:1;min-width:0;\">";
            html += "<div class=\"deck-name\"><span>" + esc(d.en) + "</span>" + eggHTML + "</div>";
            html += "<div class=\"deck-sub\">" + esc(d.it) + " · " + dw.length + " words</div>";
            html += "</div>";
            html += "<div class=\"counters\"><span class=\"cnt-new\">" + nNew + "</span><span class=\"cnt-lrn\">" + nLrn + "</span><span class=\"cnt-due\">" + nDue + "</span></div>";
            html += "</div>";
            html += "<div class=\"pbar\"><div class=\"pbar-fill\" style=\"width:" + pct + "%;\"></div></div>";
            html += "</div>";
          });
          html += "</div>";
          container.innerHTML = html;

          container.querySelectorAll("[data-lv]").forEach(function (b) {
            b.addEventListener("click", function () {
              state.levelFilter = b.getAttribute("data-lv");
              saveState();
              render();
            });
          });
          container.querySelectorAll("[data-start-deck]").forEach(function (c) {
            c.addEventListener("click", function () {
              startStudy(Number(c.getAttribute("data-start-deck")));
            });
          });
        } else {
          html += "</div>";
          html += buildSceneMapHTML();
          container.innerHTML = html;
          bindSceneMapEvents(container);
        }

        container.querySelectorAll("[data-dmode]").forEach(function (b) {
          b.addEventListener("click", function () {
            state.deckMode = b.getAttribute("data-dmode");
            render();
          });
        });
      }

      // Scene Map
      function getSceneBgSVG(deckId) {
        const palList = [
          ["#F7EFE4", "#E9D9C3"], ["#EEF2F5", "#DCE5EC"], ["#F2F0EC", "#E2DDD4"], ["#F9EFE8", "#EED9CA"],
          ["#EFF5EF", "#D9E8D9"], ["#F3EFEA", "#E3DAD0"], ["#ECEBF2", "#D9D6E6"], ["#F6F1EA", "#E6DCCE"],
          ["#F8F0EC", "#ECDAD2"], ["#EDF4F8", "#D5E6F0"], ["#EFF5F3", "#D8E8E3"], ["#F7F1E8", "#EADBC7"]
        ];
        const pal = palList[deckId] || palList[0];
        let s = "<rect width=\"380\" height=\"560\" fill=\"" + pal[0] + "\" rx=\"18\"/>";
        s += "<rect x=\"16\" y=\"16\" width=\"348\" height=\"528\" fill=\"none\" stroke=\"" + pal[1] + "\" stroke-width=\"2\" rx=\"14\"/>";
        if (deckId === 0 || deckId === 6 || deckId === 7) {
          s += "<rect x=\"28\" y=\"34\" width=\"150\" height=\"175\" rx=\"12\" fill=\"" + pal[1] + "\" opacity=\"0.55\"/>";
          s += "<rect x=\"196\" y=\"34\" width=\"156\" height=\"175\" rx=\"12\" fill=\"" + pal[1] + "\" opacity=\"0.4\"/>";
          s += "<rect x=\"28\" y=\"230\" width=\"324\" height=\"155\" rx=\"12\" fill=\"" + pal[1] + "\" opacity=\"0.35\"/>";
          s += "<rect x=\"28\" y=\"408\" width=\"324\" height=\"120\" rx=\"12\" fill=\"" + pal[1] + "\" opacity=\"0.45\"/>";
        } else if (deckId === 1) {
          s += "<path d=\"M190 24 L190 536\" stroke=\"" + pal[1] + "\" stroke-width=\"48\" stroke-linecap=\"round\"/>";
          s += "<path d=\"M190 34 L190 526\" stroke=\"#FFFFFF\" stroke-width=\"3\" stroke-dasharray=\"14 14\" opacity=\"0.85\"/>";
          s += "<rect x=\"28\" y=\"225\" width=\"324\" height=\"42\" rx=\"8\" fill=\"" + pal[1] + "\" opacity=\"0.7\"/>";
        } else if (deckId === 3 || deckId === 4 || deckId === 11) {
          s += "<circle cx=\"190\" cy=\"155\" r=\"72\" fill=\"" + pal[1] + "\" opacity=\"0.55\"/>";
          s += "<circle cx=\"190\" cy=\"390\" r=\"82\" fill=\"" + pal[1] + "\" opacity=\"0.45\"/>";
        } else {
          s += "<rect x=\"30\" y=\"38\" width=\"320\" height=\"142\" rx=\"14\" fill=\"" + pal[1] + "\" opacity=\"0.45\"/>";
          s += "<rect x=\"30\" y=\"205\" width=\"320\" height=\"148\" rx=\"14\" fill=\"" + pal[1] + "\" opacity=\"0.35\"/>";
          s += "<rect x=\"30\" y=\"378\" width=\"320\" height=\"145\" rx=\"14\" fill=\"" + pal[1] + "\" opacity=\"0.45\"/>";
        }
        return s;
      }

      function buildSceneMapHTML() {
        const deck = DECKS[state.mapDeck] || DECKS[0];
        const words = allWords().filter(function (w) {
          if (w[1] !== state.mapDeck) return false;
          if (state.mapFilter === "studied") return getMasteryStatus(w[0]) !== "new";
          if (state.mapFilter === "due") return isDue(w[0]) || getMasteryStatus(w[0]) === "new";
          return true;
        });

        let html = "<div class=\"map-shell\">";
        html += "<div class=\"pill-row\">";
        DECKS.forEach(function (d) {
          html += "<button class=\"pill tap " + (state.mapDeck === d.id ? "active" : "") + "\" data-mdeck=\"" + d.id + "\" type=\"button\">" + d.ico + " " + esc(d.en.split(" ")[0]) + "</button>";
        });
        html += "</div>";

        html += "<div style=\"display:flex;gap:6px;flex-wrap:wrap;align-items:center;\">";
        html += "<button class=\"pill tap " + (state.mapZoom ? "active" : "") + "\" id=\"btn-mzoom\" type=\"button\">" + (state.mapZoom ? "1.4x" : "1x") + "</button>";
        [["all", "All"], ["studied", "Studied"], ["due", "Due"]].forEach(function (f) {
          html += "<button class=\"pill tap " + (state.mapFilter === f[0] ? "active" : "") + "\" data-mfilter=\"" + f[0] + "\" type=\"button\">" + f[1] + "</button>";
        });
        html += "<button class=\"pill tap " + (state.mapCue === "blind" ? "active" : "") + "\" id=\"btn-mcue\" type=\"button\">" + (state.mapCue === "en" ? "EN Cue" : "Blind") + "</button>";
        html += "</div>";

        html += "<div class=\"map-stage\"><div id=\"map-svg-wrap\" class=\"map-svg-wrap " + (state.mapZoom ? "zoomed" : "") + "\">";
        html += "<svg viewBox=\"0 0 380 560\" style=\"width:100%;height:100%;max-height:100%;display:block;\" role=\"img\" aria-label=\"" + esc(deck.en) + "\">";
        html += getSceneBgSVG(state.mapDeck);
        html += "<text x=\"190\" y=\"34\" text-anchor=\"middle\" font-size=\"12\" font-weight=\"700\" fill=\"#6F6258\">" + esc(deck.it.toUpperCase()) + "</text>";

        words.forEach(function (w, idx) {
          const st = getMasteryStatus(w[0]);
          const fill = st === "mastered" ? "#4A6B53" : (st === "learning" ? "#C5892A" : "#64748B");
          const x = w[11] || (65 + (idx % 4) * 80);
          const y = w[12] || (85 + Math.floor(idx / 4) * 90);
          const label = state.mapCue === "en" ? (w[3].length > 13 ? w[3].slice(0, 12) + "…" : w[3]) : String(idx + 1);
          html += "<g class=\"tap\" data-pin-id=\"" + w[0] + "\" style=\"cursor:pointer;\">";
          html += "<circle cx=\"" + x + "\" cy=\"" + y + "\" r=\"13\" fill=\"" + fill + "\" stroke=\"#FFFFFF\" stroke-width=\"2.5\"/>";
          html += "<circle cx=\"" + x + "\" cy=\"" + y + "\" r=\"4\" fill=\"#FFFFFF\"/>";
          html += "<rect x=\"" + (x - 42) + "\" y=\"" + (y + 16) + "\" width=\"84\" height=\"18\" rx=\"9\" fill=\"#FFFFFF\" fill-opacity=\"0.94\" stroke=\"" + fill + "\" stroke-width=\"1\"/>";
          html += "<text x=\"" + x + "\" y=\"" + (y + 28.5) + "\" text-anchor=\"middle\" font-size=\"9.5\" font-weight=\"700\" fill=\"#231B17\">" + esc(label) + "</text>";
          html += "</g>";
        });

        html += "</svg></div></div></div>";
        return html;
      }

      function bindSceneMapEvents(container) {
        container.querySelectorAll("[data-mdeck]").forEach(function (b) {
          b.addEventListener("click", function () { state.mapDeck = Number(b.getAttribute("data-mdeck")); render(); });
        });
        container.querySelectorAll("[data-mfilter]").forEach(function (b) {
          b.addEventListener("click", function () { state.mapFilter = b.getAttribute("data-mfilter"); render(); });
        });
        const zBtn = document.getElementById("btn-mzoom");
        if (zBtn) zBtn.addEventListener("click", function () { state.mapZoom = !state.mapZoom; render(); });
        const cBtn = document.getElementById("btn-mcue");
        if (cBtn) cBtn.addEventListener("click", function () { state.mapCue = state.mapCue === "en" ? "blind" : "en"; render(); });
        container.querySelectorAll("[data-pin-id]").forEach(function (g) {
          g.addEventListener("click", function () { openPinSheet(Number(g.getAttribute("data-pin-id"))); });
        });
      }

      function openPinSheet(wordId) {
        const w = getWordById(wordId);
        if (!w) return;
        let revealed = false;

        function drawSheet() {
          const pb = getPosBadge(w);
          const pat = PATTERNS[w[10]] || PATTERNS.gender;
          let body = "<div style=\"text-align:center;display:flex;flex-direction:column;align-items:center;gap:10px;\">";
          body += "<div style=\"display:flex;gap:6px;\"><span class=\"badge " + (w[2] === "A1" ? "badge-a1" : "badge-a2") + "\">" + w[2] + "</span><span class=\"badge " + pb.cls + "\">" + esc(pb.label) + "</span></div>";
          body += "<div class=\"word-en\">" + esc(w[3]) + "</div>";

          if (!revealed) {
            body += "<div class=\"grammar-note\">" + esc(w[7]) + "</div>";
            body += "<button id=\"pin-reveal\" class=\"btn btn-primary tap\" style=\"margin-top:8px;\" type=\"button\">Reveal Italian</button>";
          } else {
            body += "<div class=\"word-it " + pb.color + "\">" + esc(w[4]) + "</div>";
            body += "<div class=\"phonetic\">" + esc(w[6]) + "</div>";
            body += "<div class=\"grammar-note\">" + esc(w[7]) + "</div>";
            body += "<div class=\"audio-row\">";
            body += "<button id=\"pin-play\" class=\"btn btn-outline btn-sm tap\" type=\"button\">🔊 Normal</button>";
            body += "<button id=\"pin-slow\" class=\"btn btn-outline btn-sm tap\" type=\"button\">🐢 Slow</button>";
            body += "</div>";
            body += "<div class=\"example-box\">";
            body += "<div style=\"display:flex;justify-content:space-between;align-items:center;margin-bottom:4px;\"><span style=\"font-size:11px;font-weight:800;color:var(--muted);text-transform:uppercase;\">Example</span><button id=\"pin-ex-play\" class=\"icon-btn tap\" style=\"min-height:28px;padding:0 8px;font-size:12px;\" type=\"button\">🔊</button></div>";
            body += "<div style=\"font-size:14px;font-weight:700;line-height:1.35;\">" + highlightExample(w[8], w[4]) + "</div>";
            body += "<div style=\"font-size:13px;color:var(--muted);margin-top:3px;\">" + esc(w[9]) + "</div></div>";
            body += "<div class=\"spotlight-box\"><div style=\"font-size:11px;font-weight:800;color:var(--accent);text-transform:uppercase;\">Pattern · " + esc(pat.title) + "</div><div style=\"font-size:13px;margin-top:4px;line-height:1.4;\">" + esc(pat.rule) + "</div></div>";
            body += "<div class=\"rate-grid\" style=\"width:100%;margin-top:4px;\">";
            [[1, "Again", "r-again"], [2, "Hard", "r-hard"], [3, "Good", "r-good"], [4, "Easy", "r-easy"]].forEach(function (r) {
              body += "<button class=\"rate-btn tap " + r[2] + "\" data-prate=\"" + r[0] + "\" type=\"button\"><strong>" + r[1] + "</strong><span>" + previewInterval(w[0], r[0]) + "</span></button>";
            });
            body += "</div>";
          }
          body += "</div>";

          openModal("Memory Pin", body);
          const revBtn = document.getElementById("pin-reveal");
          if (revBtn) revBtn.addEventListener("click", function () { revealed = true; drawSheet(); speakItalian(w[4], 1.0); });
          const pBtn = document.getElementById("pin-play");
          if (pBtn) pBtn.addEventListener("click", function () { speakItalian(w[4], 1.0); });
          const sBtn = document.getElementById("pin-slow");
          if (sBtn) sBtn.addEventListener("click", function () { speakItalian(w[4], 0.72); });
          const exBtn = document.getElementById("pin-ex-play");
          if (exBtn) exBtn.addEventListener("click", function () { speakItalian(w[8], 1.0); });
          document.querySelectorAll("[data-prate]").forEach(function (b) {
            b.addEventListener("click", function () {
              rateCard(w[0], Number(b.getAttribute("data-prate")));
              closeModal();
              render();
              showToast("Pin mastery updated");
            });
          });
        }
        drawSheet();
      }

      // 2. ANKI STUDY VIEW (Bite-sized rounds of up to 10 cards)
      function startStudy(deckId) {
        const dw = allWords().filter(function (w) {
          return w[1] === deckId && (state.levelFilter === "ALL" || w[2] === state.levelFilter);
        });
        const due = dw.filter(function (w) { return isDue(w[0]); });
        const fresh = dw.filter(function (w) { return getMasteryStatus(w[0]) === "new"; });
        let pool = due.concat(fresh).map(function (w) { return w[0]; });
        if (pool.length === 0) pool = dw.map(function (w) { return w[0]; });
        const queue = pool.slice(0, 10);
        if (queue.length === 0) {
          showToast("No cards match this filter");
          return;
        }
        studySession = { deckId: deckId, queue: queue, total: queue.length, done: 0, revealed: false, currentId: queue[0], completedTriggered: false };
        render();
      }

      function renderStudy(container) {
        const deck = DECKS[studySession.deckId] || DECKS[0];
        const nameEl = document.getElementById("study-deck-name");
        const remEl = document.getElementById("study-remaining");
        if (nameEl) nameEl.textContent = deck.ico + " " + deck.en;
        if (remEl) remEl.textContent = studySession.queue.length + " left";

        const w = getWordById(studySession.currentId);
        if (!w) {
          if (!studySession.completedTriggered) {
            studySession.completedTriggered = true;
            if (deck.egg) {
              if (state.unlockedEggs.indexOf(deck.egg) < 0) {
                state.unlockedEggs.push(deck.egg);
                saveState();
              }
              setTimeout(function () { launchEasterEgg(deck.egg); }, 180);
            }
          }
          container.innerHTML = "<div class=\"study-body\" style=\"justify-content:center;align-items:center;text-align:center;\"><div class=\"card\" style=\"width:100%;padding:28px 20px;\"><div style=\"font-size:46px;\">🎉</div><h2 class=\"serif\" style=\"margin:10px 0 6px;\">Bravissimo!</h2><p style=\"color:var(--muted);margin:0 0 18px;\">Round complete for " + esc(deck.en) + ".</p><button id=\"btn-done-study\" class=\"btn btn-primary tap\" type=\"button\">Back to Decks</button></div></div>";
          const dBtn = document.getElementById("btn-done-study");
          if (dBtn) dBtn.addEventListener("click", function () { studySession = null; render(); });
          return;
        }

        const pct = Math.min(100, Math.round((studySession.done / Math.max(1, studySession.total)) * 100));
        const pb = getPosBadge(w);
        const pat = PATTERNS[w[10]] || PATTERNS.gender;

        let html = "<div class=\"study-prog\"><div class=\"study-prog-fill\" style=\"width:" + pct + "%;\"></div></div>";
        html += "<div class=\"study-body\">";
        html += "<div class=\"study-card\">";
        html += "<div style=\"display:flex;gap:6px;\"><span class=\"badge " + (w[2] === "A1" ? "badge-a1" : "badge-a2") + "\">" + w[2] + "</span><span class=\"badge " + pb.cls + "\">" + esc(pb.label) + "</span></div>";
        html += "<div class=\"word-en\">" + esc(w[3]) + "</div>";

        if (!studySession.revealed) {
          html += "<div class=\"grammar-note\" style=\"margin-top:2px;\">" + esc(deck.it) + "</div>";
          html += "</div></div>";
          html += "<div class=\"study-footer\"><button id=\"btn-reveal\" class=\"btn btn-primary tap\" type=\"button\">Reveal Answer</button></div>";
        } else {
          html += "<div style=\"width:48px;height:2px;background:var(--border);margin:2px 0;\"></div>";
          html += "<div class=\"word-it " + pb.color + "\">" + esc(w[4]) + "</div>";
          html += "<div class=\"phonetic\">" + esc(w[6]) + "</div>";
          html += "<div class=\"grammar-note\">" + esc(w[7]) + "</div>";
          html += "<div class=\"audio-row\">";
          html += "<button id=\"btn-speak-norm\" class=\"btn btn-outline btn-sm tap\" type=\"button\">🔊 Normal</button>";
          html += "<button id=\"btn-speak-slow\" class=\"btn btn-outline btn-sm tap\" type=\"button\">🐢 Slow</button>";
          html += "</div></div>";

          html += "<div class=\"example-box\">";
          html += "<div style=\"display:flex;justify-content:space-between;align-items:center;margin-bottom:6px;\">";
          html += "<span style=\"font-size:11px;font-weight:800;color:var(--muted);text-transform:uppercase;\">Everyday Italian</span>";
          html += "<div style=\"display:flex;gap:6px;\"><button id=\"btn-ex-play\" class=\"icon-btn tap\" style=\"min-height:30px;padding:0 8px;font-size:12px;\" type=\"button\">🔊</button><button id=\"btn-ex-slow\" class=\"icon-btn tap\" style=\"min-height:30px;padding:0 8px;font-size:12px;\" type=\"button\">🐢</button></div>";
          html += "</div>";
          html += "<div style=\"font-size:15px;font-weight:700;line-height:1.38;\">" + highlightExample(w[8], w[4]) + "</div>";
          html += "<div style=\"font-size:13px;color:var(--muted);margin-top:4px;\">" + esc(w[9]) + "</div>";
          html += "</div>";

          html += "<div class=\"spotlight-box\">";
          html += "<div style=\"font-size:11px;font-weight:800;color:var(--accent);text-transform:uppercase;\">Pattern & Root · " + esc(pat.title) + "</div>";
          html += "<div style=\"font-size:13px;margin-top:4px;line-height:1.4;\">" + esc(pat.rule) + "</div>";
          html += "<div style=\"font-size:12px;color:var(--muted);margin-top:4px;\"><strong>Examples:</strong> " + esc(pat.ex) + "</div>";
          html += "</div></div>";

          html += "<div class=\"study-footer\"><div class=\"rate-grid\">";
          [[1, "Again", "r-again"], [2, "Hard", "r-hard"], [3, "Good", "r-good"], [4, "Easy", "r-easy"]].forEach(function (r) {
            html += "<button class=\"rate-btn tap " + r[2] + "\" data-rate=\"" + r[0] + "\" type=\"button\"><strong>" + r[1] + "</strong><span>" + previewInterval(w[0], r[0]) + "</span></button>";
          });
          html += "</div></div>";
        }

        container.innerHTML = html;

        const revBtn = document.getElementById("btn-reveal");
        if (revBtn) revBtn.addEventListener("click", function () {
          studySession.revealed = true;
          render();
          speakItalian(w[4], 1.0);
        });
        const sn = document.getElementById("btn-speak-norm");
        if (sn) sn.addEventListener("click", function () { speakItalian(w[4], 1.0); });
        const ss = document.getElementById("btn-speak-slow");
        if (ss) ss.addEventListener("click", function () { speakItalian(w[4], 0.72); });
        const ep = document.getElementById("btn-ex-play");
        if (ep) ep.addEventListener("click", function () { speakItalian(w[8], 1.0); });
        const es = document.getElementById("btn-ex-slow");
        if (es) es.addEventListener("click", function () { speakItalian(w[8], 0.72); });

        container.querySelectorAll("[data-rate]").forEach(function (b) {
          b.addEventListener("click", function () {
            const q = Number(b.getAttribute("data-rate"));
            rateCard(w[0], q);
            studySession.queue.shift();
            if (q === 1) {
              studySession.queue.splice(Math.min(2, studySession.queue.length), 0, w[0]);
            } else {
              studySession.done += 1;
            }
            studySession.revealed = false;
            studySession.currentId = studySession.queue[0] || null;
            render();
          });
        });
      }

      // 3. PRONUNCIA ? MODAL
      function openPronunciaModal() {
        let pTab = studySession && studySession.currentId ? "card" : "rules";

        function draw() {
          let html = "<div class=\"seg-wrap three\" style=\"margin-bottom:14px;\">";
          [["card", "This Card"], ["rules", "Sound Rules"], ["grammar", "Articles & Verbs"]].forEach(function (t) {
            html += "<button class=\"seg-btn tap " + (pTab === t[0] ? "active" : "") + "\" data-ptab=\"" + t[0] + "\" type=\"button\">" + t[1] + "</button>";
          });
          html += "</div>";

          if (pTab === "card") {
            const w = studySession && studySession.currentId ? getWordById(studySession.currentId) : null;
            if (!w) {
              html += "<div class=\"card\" style=\"text-align:center;color:var(--muted);\">Open any flashcard to see a live pronunciation breakdown.</div>";
            } else {
              const s = w[4].toLowerCase();
              const hits = [];
              if (/c[ei]/.test(s)) hits.push(["c + e/i -> CH", "Pronounce like English 'cheese'."]);
              if (/g[ei]/.test(s)) hits.push(["g + e/i -> J", "Pronounce like English 'jam'."]);
              if (/ch[ei]|gh[ei]/.test(s)) hits.push(["ch / gh -> Hard K / G", "Silent H keeps C or G hard."]);
              if (/gn/.test(s)) hits.push(["gn -> NY", "Like 'canyon' (bagno, montagna)."]);
              if (/gli/.test(s)) hits.push(["gli -> LLI", "Like 'million' (famiglia, sveglia)."]);
              if (/sc[ei]/.test(s)) hits.push(["sc + e/i -> SH", "Like 'shoe' (pesce, uscire)."]);
              if (/z/.test(s)) hits.push(["z -> TS or DZ", "Crisp, never like English 'zoo'."]);
              if (/([bcdfglmnpqrstvz])\1/.test(s)) hits.push(["Double Consonant", "Hold the doubled sound twice as long."]);
              if (/[àèéìòù]/.test(s)) hits.push(["Accent Mark", "Stress lands on the accented vowel."]);
              if (hits.length === 0) hits.push(["Pure Italian Vowels", "A (ah), E (eh), I (ee), O (oh), U (oo) are short and crisp."]);

              html += "<div class=\"card\" style=\"text-align:center;margin-bottom:12px;\">";
              html += "<div class=\"word-it c-n\" style=\"font-size:26px;\">" + esc(w[4]) + "</div>";
              html += "<div class=\"phonetic\" style=\"display:inline-block;margin:8px 0;\">" + esc(w[6]) + "</div>";
              html += "<div><button id=\"p-hear-card\" class=\"btn btn-outline btn-sm tap\" type=\"button\">🔊 Hear Word</button></div>";
              html += "</div>";
              hits.forEach(function (h) {
                html += "<div class=\"example-box\" style=\"margin-bottom:8px;\"><div style=\"font-weight:800;color:var(--accent);font-size:13px;\">" + esc(h[0]) + "</div><div style=\"font-size:13px;margin-top:2px;\">" + esc(h[1]) + "</div></div>";
              });
            }
          } else if (pTab === "rules") {
            const sounds = [
              ["ce / ci", "CH (cheese)", "cena, cinema"],
              ["che / chi", "K (key)", "chiave, forchetta"],
              ["ge / gi", "J (jam)", "gelato, giacca"],
              ["ghe / ghi", "Hard G (go)", "spaghetti, colleghi"],
              ["gn", "NY (canyon)", "bagno, montagna"],
              ["gli", "LLI (million)", "famiglia, biglietto"],
              ["sce / sci", "SH (shoe)", "pesce, piscina"],
              ["z / zz", "TS / DZ", "pizza, zaino"],
              ["a e i o u", "ah eh ee oh oo", "casa, bene, vino"]
            ];
            sounds.forEach(function (r) {
              html += "<div class=\"deck-card tap\" data-pspeak=\"" + esc(r[2].split(",")[0]) + "\" style=\"padding:12px 14px;\">";
              html += "<div style=\"display:flex;justify-content:space-between;align-items:center;\">";
              html += "<div><strong style=\"color:var(--accent);font-size:16px;\">" + esc(r[0]) + "</strong> <span style=\"font-weight:700;font-size:13px;\">→ " + esc(r[1]) + "</span><div style=\"font-size:12px;color:var(--muted);margin-top:2px;\">e.g. " + esc(r[2]) + "</div></div>";
              html += "<span style=\"font-size:18px;\">🔊</span></div></div>";
            });
          } else {
            html += "<div class=\"example-box\" style=\"margin-bottom:10px;\">";
            html += "<div style=\"font-weight:800;color:var(--accent);margin-bottom:6px;\">Definite Articles (The)</div>";
            html += "<div style=\"font-size:13px;line-height:1.55;\"><strong>il / i</strong>: Masc. standard (il treno, i treni)<br><strong>lo / gli</strong>: Masc. before s+cons, z, ps, gn (lo zaino)<br><strong>l' / gli</strong>: Masc. before vowel (l'amico)<br><strong>la / le</strong>: Fem. standard (la casa, le case)<br><strong>l' / le</strong>: Fem. before vowel (l'acqua)</div>";
            html += "</div>";
            html += "<div class=\"example-box\">";
            html += "<div style=\"font-weight:800;color:var(--accent);margin-bottom:6px;\">Present Tense Endings</div>";
            html += "<div style=\"font-size:13px;line-height:1.55;\"><strong>-ARE</strong> (parlare): -o, -i, -a, -iamo, -ate, -ano<br><strong>-ERE</strong> (prendere): -o, -i, -e, -iamo, -ete, -ono<br><strong>-IRE</strong> (dormire): -o, -i, -e, -iamo, -ite, -ono</div>";
            html += "</div>";
          }

          openModal("Pronuncia & Grammar", html);
          document.querySelectorAll("[data-ptab]").forEach(function (b) {
            b.addEventListener("click", function () { pTab = b.getAttribute("data-ptab"); draw(); });
          });
          const hc = document.getElementById("p-hear-card");
          if (hc && studySession && studySession.currentId) {
            const cw = getWordById(studySession.currentId);
            if (cw) hc.addEventListener("click", function () { speakItalian(cw[4], 0.95); });
          }
          document.querySelectorAll("[data-pspeak]").forEach(function (el) {
            el.addEventListener("click", function () { speakItalian(el.getAttribute("data-pspeak"), 0.9); });
          });
        }
        draw();
      }

      // 4. PRACTICE TAB
      function pickPracticeCard() {
        const pool = allWords();
        if (state.practiceMode === "articles") {
          const nouns = pool.filter(function (w) {
            const p = parseArticle(w[4]);
            return p && ["il", "lo", "l'", "la", "i", "gli", "le"].indexOf(p.art) >= 0;
          });
          practiceState.card = nouns[Math.floor(Math.random() * nouns.length)] || pool[0];
        } else {
          practiceState.card = pool[Math.floor(Math.random() * pool.length)];
        }
        practiceState.answered = false;
        practiceState.feedback = "";
        if (state.practiceMode === "listening" && practiceState.card) {
          const opts = [practiceState.card];
          while (opts.length < 4 && opts.length < pool.length) {
            const r = pool[Math.floor(Math.random() * pool.length)];
            if (!opts.some(function (x) { return x[0] === r[0]; })) opts.push(r);
          }
          opts.sort(function () { return Math.random() - 0.5; });
          practiceState.choices = opts;
        }
      }

      function renderPractice(container) {
        if (!practiceState.card) pickPracticeCard();
        const w = practiceState.card;

        let html = "<div class=\"scroll-area\">";
        html += "<div class=\"seg-wrap three\" style=\"margin-bottom:14px;\">";
        [["articles", "Articles"], ["spell", "Spell Builder"], ["listening", "Listening"]].forEach(function (m) {
          html += "<button class=\"seg-btn tap " + (state.practiceMode === m[0] ? "active" : "") + "\" data-pmode=\"" + m[0] + "\" type=\"button\">" + m[1] + "</button>";
        });
        html += "</div>";

        if (state.practiceMode === "articles") {
          const parsed = parseArticle(w[4]) || { art: "il", noun: w[4] };
          html += "<div class=\"card\" style=\"text-align:center;\">";
          html += "<div style=\"font-size:12px;font-weight:700;color:var(--muted);text-transform:uppercase;\">Choose the definite article</div>";
          html += "<div class=\"word-it c-n\" style=\"margin:14px 0 4px;\">___ " + esc(parsed.noun) + "</div>";
          html += "<div style=\"font-size:16px;font-weight:700;color:var(--muted);margin-bottom:16px;\">" + esc(w[3]) + "</div>";
          html += "<div class=\"art-grid\">";
          ["il", "lo", "l'", "la", "i", "gli", "le"].forEach(function (a) {
            html += "<button class=\"btn btn-outline tap\" data-art=\"" + a + "\" type=\"button\">" + a + "</button>";
          });
          html += "</div>";
          if (practiceState.feedback) {
            html += "<div class=\"example-box\" style=\"margin-top:14px;text-align:center;font-weight:700;\">" + esc(practiceState.feedback) + "</div>";
            html += "<button id=\"btn-pnext\" class=\"btn btn-primary tap\" style=\"margin-top:12px;\" type=\"button\">Next Word →</button>";
          }
          html += "</div>";
        } else if (state.practiceMode === "spell") {
          html += "<div class=\"card\" style=\"text-align:center;\">";
          html += "<div style=\"font-size:12px;font-weight:700;color:var(--muted);text-transform:uppercase;\">Type in Italian</div>";
          html += "<div class=\"word-en\" style=\"margin:10px 0 4px;\">" + esc(w[3]) + "</div>";
          html += "<div style=\"font-size:13px;color:var(--muted);margin-bottom:12px;\">" + esc(w[7]) + "</div>";
          html += "<input id=\"spell-in\" type=\"text\" autocomplete=\"off\" autocorrect=\"off\" autocapitalize=\"none\" placeholder=\"Type Italian word...\" />";
          html += "<div class=\"accent-bar\">";
          ["à", "è", "é", "ì", "ò", "ù", "'"].forEach(function (ch) {
            html += "<button class=\"acc-key tap\" data-acc=\"" + ch + "\" type=\"button\">" + ch + "</button>";
          });
          html += "</div>";
          html += "<div style=\"display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-top:6px;\">";
          html += "<button id=\"btn-sp-hint\" class=\"btn btn-soft tap\" type=\"button\">Hint</button>";
          html += "<button id=\"btn-sp-check\" class=\"btn btn-primary tap\" type=\"button\">Check ✓</button>";
          html += "</div>";
          if (practiceState.feedback) {
            html += "<div class=\"example-box\" style=\"margin-top:12px;text-align:center;font-weight:700;\">" + esc(practiceState.feedback) + "</div>";
            html += "<button id=\"btn-pnext\" class=\"btn btn-primary tap\" style=\"margin-top:10px;\" type=\"button\">Next Word →</button>";
          }
          html += "</div>";
        } else {
          html += "<div class=\"card\" style=\"text-align:center;\">";
          html += "<div style=\"font-size:12px;font-weight:700;color:var(--muted);text-transform:uppercase;\">Listen & Pick Meaning</div>";
          html += "<div class=\"audio-row\" style=\"margin:16px 0;\">";
          html += "<button id=\"btn-l-play\" class=\"btn btn-primary tap\" style=\"width:auto;flex:1;\" type=\"button\">🔊 Play Audio</button>";
          html += "<button id=\"btn-l-slow\" class=\"btn btn-outline tap\" type=\"button\">🐢 Slow</button>";
          html += "</div>";
          practiceState.choices.forEach(function (c) {
            let cls = "";
            if (practiceState.answered && c[0] === w[0]) cls = "ok";
            html += "<button class=\"choice-btn tap " + cls + "\" data-lchoice=\"" + c[0] + "\" type=\"button\">" + esc(c[3]) + "</button>";
          });
          if (practiceState.answered) {
            html += "<div class=\"example-box\" style=\"margin-top:8px;text-align:center;\"><strong>" + esc(w[4]) + "</strong> · " + esc(w[6]) + "</div>";
            html += "<button id=\"btn-pnext\" class=\"btn btn-primary tap\" style=\"margin-top:10px;\" type=\"button\">Next Word →</button>";
          }
          html += "</div>";
        }
        html += "</div>";
        container.innerHTML = html;

        container.querySelectorAll("[data-pmode]").forEach(function (b) {
          b.addEventListener("click", function () {
            state.practiceMode = b.getAttribute("data-pmode");
            pickPracticeCard();
            render();
            if (state.practiceMode === "listening" && practiceState.card) speakItalian(practiceState.card[4], 1.0);
          });
        });

        container.querySelectorAll("[data-art]").forEach(function (b) {
          b.addEventListener("click", function () {
            const parsed = parseArticle(w[4]);
            const ok = parsed && parsed.art === b.getAttribute("data-art");
            practiceState.answered = true;
            practiceState.feedback = ok ? ("✓ Bravo! " + w[4]) : ("✗ It is: " + w[4]);
            speakItalian(w[4], 1.0);
            render();
          });
        });

        container.querySelectorAll("[data-acc]").forEach(function (b) {
          b.addEventListener("click", function () {
            const inp = document.getElementById("spell-in");
            if (inp) { inp.value += b.getAttribute("data-acc"); inp.focus(); }
          });
        });

        const spHint = document.getElementById("btn-sp-hint");
        if (spHint) spHint.addEventListener("click", function () {
          const inp = document.getElementById("spell-in");
          if (inp) { inp.value = w[4].slice(0, Math.min(3, w[4].length)); inp.focus(); }
        });

        const spCheck = document.getElementById("btn-sp-check");
        if (spCheck) spCheck.addEventListener("click", function () {
          const inp = document.getElementById("spell-in");
          const val = (inp ? inp.value : "").trim().toLowerCase();
          const ok = val === w[4].trim().toLowerCase();
          practiceState.answered = true;
          practiceState.feedback = ok ? ("✓ Perfetto! " + w[4]) : ("Answer: " + w[4] + " (" + w[6] + ")");
          speakItalian(w[4], 1.0);
          render();
        });

        const lp = document.getElementById("btn-l-play");
        if (lp) lp.addEventListener("click", function () { speakItalian(w[4], 1.0); });
        const ls = document.getElementById("btn-l-slow");
        if (ls) ls.addEventListener("click", function () { speakItalian(w[4], 0.72); });

        container.querySelectorAll("[data-lchoice]").forEach(function (b) {
          b.addEventListener("click", function () {
            if (practiceState.answered) return;
            practiceState.answered = true;
            if (Number(b.getAttribute("data-lchoice")) !== w[0]) b.classList.add("bad");
            speakItalian(w[4], 1.0);
            render();
          });
        });

        const nxt = document.getElementById("btn-pnext");
        if (nxt) nxt.addEventListener("click", function () {
          pickPracticeCard();
          render();
          if (state.practiceMode === "listening" && practiceState.card) speakItalian(practiceState.card[4], 1.0);
        });
      }

      // 5. BROWSE TAB
      function renderBrowse(container) {
        const q = (state.browseQuery || "").trim().toLowerCase();
        const filtered = allWords().filter(function (w) {
          const matchDeck = state.browseDeck === "ALL" || String(w[1]) === String(state.browseDeck);
          const matchQ = !q || w[3].toLowerCase().indexOf(q) >= 0 || w[4].toLowerCase().indexOf(q) >= 0 || w[8].toLowerCase().indexOf(q) >= 0;
          return matchDeck && matchQ;
        });

        let html = "<div style=\"padding:10px 16px 8px;flex-shrink:0;display:flex;flex-direction:column;gap:8px;border-bottom:1px solid var(--border);\">";
        html += "<div style=\"display:flex;gap:8px;\">";
        html += "<input id=\"browse-q\" type=\"search\" value=\"" + esc(state.browseQuery) + "\" placeholder=\"Search Italian, English, examples...\" />";
        html += "<button id=\"btn-add-card\" class=\"btn btn-primary btn-sm tap\" style=\"width:auto;white-space:nowrap;\" type=\"button\">+ Add</button>";
        html += "</div>";
        html += "<select id=\"browse-deck\"><option value=\"ALL\">All 12 Chapters (" + filtered.length + ")</option>";
        DECKS.forEach(function (d) {
          html += "<option value=\"" + d.id + "\" " + (String(state.browseDeck) === String(d.id) ? "selected" : "") + ">" + d.ico + " " + esc(d.en) + "</option>";
        });
        html += "</select></div>";

        html += "<div class=\"scroll-area\">";
        filtered.slice(0, 120).forEach(function (w) {
          html += "<div class=\"deck-card tap\" data-bspeak=\"" + esc(w[4]) + "\" style=\"padding:12px 14px;gap:4px;\">";
          html += "<div style=\"display:flex;justify-content:space-between;align-items:center;gap:8px;\">";
          html += "<div><strong class=\"serif\" style=\"font-size:17px;color:var(--accent);\">" + esc(w[4]) + "</strong> <span style=\"font-size:12px;color:var(--muted);\">" + esc(w[6]) + "</span></div>";
          html += "<span style=\"font-size:16px;\">🔊</span></div>";
          html += "<div style=\"font-size:14px;font-weight:700;\">" + esc(w[3]) + "</div>";
          html += "<div style=\"font-size:12px;color:var(--muted);\">" + esc(w[8]) + "</div>";
          html += "</div>";
        });
        if (filtered.length > 120) {
          html += "<div style=\"text-align:center;color:var(--muted);font-size:12px;padding:10px;\">Showing first 120 of " + filtered.length + " words.</div>";
        }
        html += "</div>";
        container.innerHTML = html;

        const bq = document.getElementById("browse-q");
        if (bq) bq.addEventListener("input", function () { state.browseQuery = bq.value; render(); });
        const bd = document.getElementById("browse-deck");
        if (bd) bd.addEventListener("change", function () { state.browseDeck = bd.value; render(); });
        const addBtn = document.getElementById("btn-add-card");
        if (addBtn) addBtn.addEventListener("click", openAddCardModal);
        container.querySelectorAll("[data-bspeak]").forEach(function (el) {
          el.addEventListener("click", function () { speakItalian(el.getAttribute("data-bspeak"), 1.0); });
        });
      }

      function openAddCardModal() {
        let html = "<form id=\"add-card-form\" style=\"display:flex;flex-direction:column;gap:10px;\">";
        html += "<select id=\"ac-deck\">";
        DECKS.forEach(function (d) { html += "<option value=\"" + d.id + "\">" + d.ico + " " + esc(d.en) + "</option>"; });
        html += "</select>";
        html += "<input id=\"ac-en\" type=\"text\" required placeholder=\"English word (e.g. ice cream)\" />";
        html += "<input id=\"ac-it\" type=\"text\" required placeholder=\"Italian with article (e.g. il gelato)\" />";
        html += "<input id=\"ac-ph\" type=\"text\" placeholder=\"Phonetic stress (e.g. il je-LA-to)\" />";
        html += "<input id=\"ac-ex\" type=\"text\" placeholder=\"Conversational Italian example\" />";
        html += "<input id=\"ac-exen\" type=\"text\" placeholder=\"English translation\" />";
        html += "<button class=\"btn btn-primary tap\" type=\"submit\">Save Card</button>";
        html += "</form>";
        openModal("Add Personal Card", html);

        const form = document.getElementById("add-card-form");
        if (form) form.addEventListener("submit", function (e) {
          e.preventDefault();
          const en = document.getElementById("ac-en").value.trim();
          const it = document.getElementById("ac-it").value.trim();
          if (!en || !it) return;
          const id = 1000 + (Date.now() % 100000);
          const deckId = Number(document.getElementById("ac-deck").value);
          const ph = document.getElementById("ac-ph").value.trim() || it;
          const ex = document.getElementById("ac-ex").value.trim() || ("Mi piace tantissimo " + it + ".");
          const exen = document.getElementById("ac-exen").value.trim() || ("I really like " + en + ".");
          state.customWords.push([id, deckId, "A1", en, it, "m", ph, "custom card", ex, exen, "gender", 190, 280]);
          saveState();
          closeModal();
          render();
          showToast("Card saved!");
        });
      }

      // 6. STATS TAB + EASTER EGG VAULT
      function renderStats(container) {
        const words = allWords();
        let nNew = 0, nLrn = 0, nMast = 0;
        words.forEach(function (w) {
          const st = getMasteryStatus(w[0]);
          if (st === "new") nNew++;
          else if (st === "learning") nLrn++;
          else nMast++;
        });
        const total = words.length || 1;
        const pMast = Math.round((nMast / total) * 100);
        const pLrn = Math.round((nLrn / total) * 100);
        const eggKeys = Object.keys(EASTER_EGGS);

        let html = "<div class=\"scroll-area\" style=\"display:flex;flex-direction:column;gap:12px;\">";
        html += "<div style=\"display:grid;grid-template-columns:1fr 1fr;gap:10px;\">";
        html += "<div class=\"card\" style=\"text-align:center;\"><div style=\"font-size:28px;font-weight:800;color:var(--accent);\">🔥 " + state.streak + "</div><div style=\"font-size:12px;color:var(--muted);font-weight:700;\">Day Streak</div></div>";
        html += "<div class=\"card\" style=\"text-align:center;\"><div style=\"font-size:28px;font-weight:800;color:var(--olive);\">" + state.totalReviews + "</div><div style=\"font-size:12px;color:var(--muted);font-weight:700;\">Total Reviews</div></div>";
        html += "</div>";

        html += "<div class=\"card\">";
        html += "<div style=\"font-size:14px;font-weight:800;margin-bottom:8px;\">Mastery (" + words.length + " words)</div>";
        html += "<div style=\"display:flex;height:12px;border-radius:999px;overflow:hidden;background:var(--elev);margin-bottom:10px;\">";
        html += "<div style=\"width:" + pMast + "%;background:var(--olive);\"></div>";
        html += "<div style=\"width:" + pLrn + "%;background:var(--amber);\"></div>";
        html += "</div>";
        html += "<div style=\"display:flex;justify-content:space-between;font-size:12px;font-weight:700;\">";
        html += "<span style=\"color:var(--olive);\">Mastered: " + nMast + "</span>";
        html += "<span style=\"color:var(--amber);\">Learning: " + nLrn + "</span>";
        html += "<span style=\"color:var(--muted);\">New: " + nNew + "</span>";
        html += "</div></div>";

        // Easter Egg Vault
        html += "<div class=\"card\">";
        html += "<div style=\"display:flex;justify-content:space-between;align-items:center;gap:8px;\">";
        html += "<div style=\"font-size:14px;font-weight:800;\">🥚 Easter Egg Vault (" + state.unlockedEggs.length + " / 8)</div>";
        html += "<button id=\"btn-vault-preview\" class=\"pill tap " + (state.vaultPreview ? "active" : "") + "\" type=\"button\">" + (state.vaultPreview ? "Preview: ON" : "Preview Mode") + "</button>";
        html += "</div>";
        html += "<div class=\"vault-grid\">";
        eggKeys.forEach(function (k) {
          const eg = EASTER_EGGS[k];
          const deck = DECKS[eg.deckId];
          const unlocked = state.unlockedEggs.indexOf(k) >= 0;
          const playable = unlocked || state.vaultPreview;
          html += "<div class=\"vault-card " + (unlocked ? "unlocked" : "") + (playable ? " tap" : "") + "\" " + (playable ? "data-play-egg=\"" + k + "\"" : "") + ">";
          html += "<div style=\"font-size:28px;\">" + (playable ? eg.emoji : "🥚") + "</div>";
          html += "<div style=\"font-size:13px;font-weight:800;line-height:1.2;\">" + (playable ? esc(eg.name) : "Mystery Egg") + "</div>";
          html += "<div style=\"font-size:11px;color:var(--muted);\">" + (unlocked ? "Tap to replay" : (state.vaultPreview ? "Tap to preview" : "Finish " + esc(deck.en.split(" ")[0]))) + "</div>";
          html += "</div>";
        });
        html += "</div></div>";

        // Backup
        html += "<div class=\"card\" style=\"display:flex;flex-direction:column;gap:8px;\">";
        html += "<div style=\"font-size:14px;font-weight:800;\">Backup & Data</div>";
        html += "<button id=\"btn-export\" class=\"btn btn-outline tap\" type=\"button\">Export JSON Backup</button>";
        html += "<button id=\"btn-import\" class=\"btn btn-outline tap\" type=\"button\">Import JSON Backup</button>";
        html += "<button id=\"btn-reset\" class=\"btn btn-soft tap\" style=\"color:var(--accent);\" type=\"button\">Reset All Progress</button>";
        html += "</div></div>";

        container.innerHTML = html;

        const pvBtn = document.getElementById("btn-vault-preview");
        if (pvBtn) pvBtn.addEventListener("click", function () {
          state.vaultPreview = !state.vaultPreview;
          render();
        });

        container.querySelectorAll("[data-play-egg]").forEach(function (el) {
          el.addEventListener("click", function () {
            launchEasterEgg(el.getAttribute("data-play-egg"));
          });
        });

        const exp = document.getElementById("btn-export");
        if (exp) exp.addEventListener("click", function () {
          const data = JSON.stringify({
            progress: state.progress,
            customWords: state.customWords,
            unlockedEggs: state.unlockedEggs,
            streak: state.streak,
            lastStudyDate: state.lastStudyDate,
            totalReviews: state.totalReviews
          }, null, 2);
          openModal("Export JSON Backup", "<textarea id=\"exp-ta\" rows=\"8\" readonly>" + esc(data) + "</textarea><button id=\"btn-copy-exp\" class=\"btn btn-primary tap\" style=\"margin-top:10px;\" type=\"button\">Copy JSON</button>");
          const cp = document.getElementById("btn-copy-exp");
          if (cp) cp.addEventListener("click", function () {
            const ta = document.getElementById("exp-ta");
            if (ta) {
              ta.select();
              try { document.execCommand("copy"); showToast("Backup copied!"); } catch (e) { showToast("Select & copy manually"); }
            }
          });
        });

        const imp = document.getElementById("btn-import");
        if (imp) imp.addEventListener("click", function () {
          openModal("Import JSON Backup", "<textarea id=\"imp-ta\" rows=\"8\" placeholder=\"Paste your JSON backup here...\"></textarea><button id=\"btn-do-imp\" class=\"btn btn-primary tap\" style=\"margin-top:10px;\" type=\"button\">Restore Progress</button>");
          const doImp = document.getElementById("btn-do-imp");
          if (doImp) doImp.addEventListener("click", function () {
            try {
              const obj = JSON.parse(document.getElementById("imp-ta").value);
              if (obj && typeof obj === "object") {
                if (obj.progress) state.progress = obj.progress;
                if (Array.isArray(obj.customWords)) state.customWords = obj.customWords;
                if (Array.isArray(obj.unlockedEggs)) state.unlockedEggs = obj.unlockedEggs;
                if (typeof obj.streak === "number") state.streak = obj.streak;
                if (typeof obj.totalReviews === "number") state.totalReviews = obj.totalReviews;
                saveState();
                closeModal();
                render();
                showToast("Progress restored!");
              }
            } catch (e) {
              showToast("Invalid JSON");
            }
          });
        });

        const rst = document.getElementById("btn-reset");
        if (rst) rst.addEventListener("click", function () {
          openModal("Reset Progress?", "<p style=\"margin:0 0 14px;color:var(--muted);font-size:14px;\">This clears all progress, unlocked Easter eggs, and custom cards from this device.</p><div style=\"display:grid;grid-template-columns:1fr 1fr;gap:8px;\"><button id=\"rst-no\" class=\"btn btn-soft tap\" type=\"button\">Cancel</button><button id=\"rst-yes\" class=\"btn btn-primary tap\" type=\"button\">Yes, Reset</button></div>");
          const no = document.getElementById("rst-no");
          if (no) no.addEventListener("click", closeModal);
          const yes = document.getElementById("rst-yes");
          if (yes) yes.addEventListener("click", function () {
            state.progress = {};
            state.customWords = [];
            state.unlockedEggs = [];
            state.streak = 0;
            state.totalReviews = 0;
            state.lastStudyDate = "";
            saveState();
            closeModal();
            render();
            showToast("Progress reset");
          });
        });
      }

      // 7. 8 CUSTOM ANIMATED EASTER EGG SVGs
      function getEasterEggSVG(key) {
        if (key === "scallion_pancakes") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<g class=\"anim-steam\"><path d=\"M110 80 Q105 60 115 45\" stroke=\"#FAF7F2\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/><path d=\"M150 75 Q145 55 155 40\" stroke=\"#FAF7F2\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/><path d=\"M190 80 Q185 60 195 45\" stroke=\"#FAF7F2\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/></g>"
            + "<rect x=\"210\" y=\"192\" width=\"75\" height=\"14\" rx=\"7\" fill=\"#4A403A\"/>"
            + "<ellipse cx=\"145\" cy=\"202\" rx=\"92\" ry=\"24\" fill=\"#2B2522\" stroke=\"#5A4F48\" stroke-width=\"4\"/>"
            + "<ellipse cx=\"145\" cy=\"198\" rx=\"80\" ry=\"16\" fill=\"#3B332E\"/>"
            + "<g class=\"anim-pancake\">"
            + "<ellipse cx=\"145\" cy=\"155\" rx=\"66\" ry=\"28\" fill=\"#E5A94C\" stroke=\"#B56E22\" stroke-width=\"4\"/>"
            + "<ellipse cx=\"145\" cy=\"152\" rx=\"56\" ry=\"20\" fill=\"#F3C66F\"/>"
            + "<path d=\"M105 152 Q145 138 185 152\" stroke=\"#C87A28\" stroke-width=\"3\" fill=\"none\"/>"
            + "<circle cx=\"120\" cy=\"148\" r=\"5\" fill=\"#3D8B55\"/><circle cx=\"148\" cy=\"156\" r=\"5\" fill=\"#2F7A46\"/><circle cx=\"170\" cy=\"146\" r=\"5\" fill=\"#3D8B55\"/><circle cx=\"134\" cy=\"160\" r=\"4\" fill=\"#52A86B\"/><circle cx=\"160\" cy=\"158\" r=\"4\" fill=\"#2F7A46\"/>"
            + "</g>"
            + "<circle class=\"anim-sparkle\" cx=\"78\" cy=\"92\" r=\"6\" fill=\"#FFD166\"/>"
            + "<circle class=\"anim-sparkle\" cx=\"218\" cy=\"88\" r=\"5\" fill=\"#FFD166\"/>"
            + "</svg>";
        }
        if (key === "baboons") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<g class=\"anim-baboon\">"
            + "<ellipse cx=\"150\" cy=\"185\" rx=\"52\" ry=\"42\" fill=\"#8B5E3C\"/>"
            + "<ellipse cx=\"135\" cy=\"198\" rx=\"18\" ry=\"14\" fill=\"#E87A90\"/>"
            + "<ellipse cx=\"165\" cy=\"198\" rx=\"18\" ry=\"14\" fill=\"#E87A90\"/>"
            + "<circle cx=\"104\" cy=\"110\" r=\"16\" fill=\"#8B5E3C\"/><circle cx=\"196\" cy=\"110\" r=\"16\" fill=\"#8B5E3C\"/>"
            + "<circle cx=\"150\" cy=\"112\" r=\"48\" fill=\"#A47148\"/>"
            + "<ellipse cx=\"150\" cy=\"132\" rx=\"32\" ry=\"22\" fill=\"#E6B89C\"/>"
            + "<rect x=\"110\" y=\"96\" width=\"34\" height=\"18\" rx=\"6\" fill=\"#181412\"/>"
            + "<rect x=\"156\" y=\"96\" width=\"34\" height=\"18\" rx=\"6\" fill=\"#181412\"/>"
            + "<line x1=\"144\" y1=\"104\" x2=\"156\" y2=\"104\" stroke=\"#181412\" stroke-width=\"4\"/>"
            + "<path d=\"M134 140 Q150 152 166 140\" stroke=\"#231B17\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<path d=\"M98 165 Q68 135 80 112\" stroke=\"#8B5E3C\" stroke-width=\"14\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<path d=\"M202 165 Q232 135 220 112\" stroke=\"#8B5E3C\" stroke-width=\"14\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "</g></svg>";
        }
        if (key === "dumplings") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<g class=\"anim-steam\"><path d=\"M115 70 Q110 50 120 35\" stroke=\"#FAF7F2\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/><path d=\"M150 65 Q145 45 155 30\" stroke=\"#FAF7F2\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/><path d=\"M185 70 Q180 50 190 35\" stroke=\"#FAF7F2\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/></g>"
            + "<rect x=\"62\" y=\"158\" width=\"176\" height=\"58\" rx=\"14\" fill=\"#C9975B\" stroke=\"#9B6D37\" stroke-width=\"4\"/>"
            + "<line x1=\"64\" y1=\"182\" x2=\"236\" y2=\"182\" stroke=\"#9B6D37\" stroke-width=\"3\"/>"
            + "<g class=\"anim-dump1\"><path d=\"M86 164 Q110 126 134 164 Z\" fill=\"#FFF8EE\" stroke=\"#E2D2BC\" stroke-width=\"3\"/><circle cx=\"103\" cy=\"152\" r=\"2.5\" fill=\"#231B17\"/><circle cx=\"117\" cy=\"152\" r=\"2.5\" fill=\"#231B17\"/><path d=\"M106 157 Q110 161 114 157\" stroke=\"#C8553D\" stroke-width=\"2\" fill=\"none\"/></g>"
            + "<g class=\"anim-dump2\"><path d=\"M126 164 Q150 122 174 164 Z\" fill=\"#FFF8EE\" stroke=\"#E2D2BC\" stroke-width=\"3\"/><circle cx=\"143\" cy=\"151\" r=\"2.5\" fill=\"#231B17\"/><circle cx=\"157\" cy=\"151\" r=\"2.5\" fill=\"#231B17\"/><path d=\"M146 156 Q150 160 154 156\" stroke=\"#C8553D\" stroke-width=\"2\" fill=\"none\"/></g>"
            + "<g class=\"anim-dump3\"><path d=\"M166 164 Q190 126 214 164 Z\" fill=\"#FFF8EE\" stroke=\"#E2D2BC\" stroke-width=\"3\"/><circle cx=\"183\" cy=\"152\" r=\"2.5\" fill=\"#231B17\"/><circle cx=\"197\" cy=\"152\" r=\"2.5\" fill=\"#231B17\"/><path d=\"M186 157 Q190 161 194 157\" stroke=\"#C8553D\" stroke-width=\"2\" fill=\"none\"/></g>"
            + "<g class=\"anim-lid\"><path d=\"M58 156 Q150 102 242 156 Z\" fill=\"#D8AA6E\" stroke=\"#9B6D37\" stroke-width=\"4\"/><rect x=\"134\" y=\"114\" width=\"32\" height=\"10\" rx=\"5\" fill=\"#9B6D37\"/></g>"
            + "</svg>";
        }
        if (key === "taiwanese_mums") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<g class=\"anim-bubble1\"><rect x=\"14\" y=\"22\" width=\"126\" height=\"34\" rx=\"14\" fill=\"#FAF7F2\"/><text x=\"77\" y=\"43\" text-anchor=\"middle\" font-size=\"11\" font-weight=\"800\" fill=\"#C8553D\">Hai già mangiato?</text></g>"
            + "<g class=\"anim-bubble2\"><rect x=\"158\" y=\"18\" width=\"128\" height=\"34\" rx=\"14\" fill=\"#FAF7F2\"/><text x=\"222\" y=\"39\" text-anchor=\"middle\" font-size=\"11\" font-weight=\"800\" fill=\"#4A6B53\">Mangia la frutta!</text></g>"
            + "<circle cx=\"150\" cy=\"115\" r=\"38\" fill=\"#F5CBA7\"/>"
            + "<path d=\"M110 105 Q150 62 190 105 Z\" fill=\"#2C221E\"/>"
            + "<path d=\"M100 102 Q150 82 200 102 L192 114 Q150 98 108 114 Z\" fill=\"#E07A5F\" opacity=\"0.92\"/>"
            + "<circle cx=\"138\" cy=\"118\" r=\"3.5\" fill=\"#231B17\"/><circle cx=\"162\" cy=\"118\" r=\"3.5\" fill=\"#231B17\"/>"
            + "<path d=\"M138 132 Q150 142 162 132\" stroke=\"#C8553D\" stroke-width=\"3.5\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<path d=\"M104 220 Q108 158 150 158 Q192 158 196 220 Z\" fill=\"#4A6B53\"/>"
            + "<ellipse cx=\"150\" cy=\"202\" rx=\"66\" ry=\"18\" fill=\"#FAF7F2\" stroke=\"#EAE2D7\" stroke-width=\"3\"/>"
            + "<circle cx=\"124\" cy=\"194\" r=\"11\" fill=\"#6AB04C\"/><circle cx=\"150\" cy=\"192\" r=\"12\" fill=\"#EB4D4B\"/><circle cx=\"174\" cy=\"195\" r=\"11\" fill=\"#F9CA24\"/>"
            + "</svg>";
        }
        if (key === "proboscis_monkeys") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<g class=\"anim-vine\">"
            + "<path d=\"M150 0 Q144 45 150 84\" stroke=\"#5EA67D\" stroke-width=\"7\" fill=\"none\"/>"
            + "<circle cx=\"150\" cy=\"125\" r=\"46\" fill=\"#D98A4E\"/>"
            + "<ellipse cx=\"150\" cy=\"130\" rx=\"34\" ry=\"32\" fill=\"#F5C79E\"/>"
            + "<circle cx=\"136\" cy=\"118\" r=\"4\" fill=\"#231B17\"/><circle cx=\"164\" cy=\"118\" r=\"4\" fill=\"#231B17\"/>"
            + "<g class=\"anim-nose\"><path d=\"M140 124 Q150 120 160 124 Q168 168 150 176 Q132 168 140 124 Z\" fill=\"#F0A882\" stroke=\"#C97B55\" stroke-width=\"3\"/></g>"
            + "<path d=\"M106 146 Q80 125 94 100\" stroke=\"#D98A4E\" stroke-width=\"13\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<path d=\"M194 146 Q220 125 206 100\" stroke=\"#D98A4E\" stroke-width=\"13\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "</g></svg>";
        }
        if (key === "cats") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<path class=\"anim-tail\" d=\"M195 190 Q245 170 238 122\" stroke=\"#E08E45\" stroke-width=\"14\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<ellipse cx=\"145\" cy=\"185\" rx=\"62\" ry=\"42\" fill=\"#F2A65A\"/>"
            + "<polygon points=\"106,105 118,64 142,92\" fill=\"#F2A65A\"/>"
            + "<polygon points=\"184,105 172,64 148,92\" fill=\"#F2A65A\"/>"
            + "<circle cx=\"145\" cy=\"125\" r=\"44\" fill=\"#F2A65A\"/>"
            + "<g class=\"anim-blink\"><ellipse cx=\"130\" cy=\"124\" rx=\"6\" ry=\"7\" fill=\"#231B17\"/><ellipse cx=\"160\" cy=\"124\" rx=\"6\" ry=\"7\" fill=\"#231B17\"/></g>"
            + "<polygon points=\"141,134 149,134 145,139\" fill=\"#E07A5F\"/>"
            + "<path d=\"M134 142 Q145 150 156 142\" stroke=\"#231B17\" stroke-width=\"3\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<text x=\"74\" y=\"76\" font-size=\"16\" font-weight=\"800\" fill=\"#FAF7F2\" opacity=\"0.9\">prrr~</text>"
            + "<rect x=\"212\" y=\"196\" width=\"34\" height=\"26\" rx=\"6\" fill=\"#FAF7F2\"/>"
            + "<path d=\"M246 202 Q256 208 246 216\" stroke=\"#FAF7F2\" stroke-width=\"4\" fill=\"none\"/>"
            + "</svg>";
        }
        if (key === "dentists_teeth") {
          return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
            + "<polygon points=\"128,74 138,52 150,68 162,52 172,74\" fill=\"#FFD166\" stroke=\"#D49B2A\" stroke-width=\"3\"/>"
            + "<path d=\"M105 110 C105 74 140 74 150 86 C160 74 195 74 195 110 C195 148 184 205 166 205 C156 205 155 174 150 174 C145 174 144 205 134 205 C116 205 105 148 105 110 Z\" fill=\"#FFFFFF\" stroke=\"#CFE9F2\" stroke-width=\"5\"/>"
            + "<circle cx=\"134\" cy=\"124\" r=\"5\" fill=\"#231B17\"/><circle cx=\"166\" cy=\"124\" r=\"5\" fill=\"#231B17\"/>"
            + "<path d=\"M136 140 Q150 152 164 140\" stroke=\"#2563EB\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
            + "<g class=\"anim-brush\"><rect x=\"155\" y=\"148\" width=\"96\" height=\"12\" rx=\"6\" fill=\"#38BDF8\"/><rect x=\"144\" y=\"138\" width=\"24\" height=\"12\" rx=\"4\" fill=\"#E0F2FE\"/></g>"
            + "<circle class=\"anim-sparkle\" cx=\"86\" cy=\"96\" r=\"7\" fill=\"#7DD3FC\"/>"
            + "<circle class=\"anim-sparkle\" cx=\"216\" cy=\"90\" r=\"8\" fill=\"#FFD166\"/>"
            + "</svg>";
        }
        // big_asian_noses
        return "<svg viewBox=\"0 0 300 260\" width=\"300\" height=\"260\">"
          + "<path class=\"anim-steam\" d=\"M46 168 Q75 150 105 156\" stroke=\"#FFD166\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
          + "<path class=\"anim-steam\" d=\"M254 168 Q225 150 195 156\" stroke=\"#FFD166\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
          + "<circle cx=\"150\" cy=\"132\" r=\"62\" fill=\"#F5CBA7\"/>"
          + "<path d=\"M88 122 Q150 48 212 122 Q185 88 150 92 Q115 88 88 122 Z\" fill=\"#1E1916\"/>"
          + "<path d=\"M118 118 Q128 110 138 118\" stroke=\"#231B17\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
          + "<path d=\"M162 118 Q172 110 182 118\" stroke=\"#231B17\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
          + "<g class=\"anim-sniff\"><path d=\"M144 114 Q150 108 156 114 Q174 148 150 156 Q126 148 144 114 Z\" fill=\"#E8A87C\" stroke=\"#C67D52\" stroke-width=\"3\"/></g>"
          + "<path d=\"M128 168 Q150 182 172 168\" stroke=\"#C8553D\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>"
          + "<circle cx=\"108\" cy=\"144\" r=\"8\" fill=\"#F07B67\" opacity=\"0.45\"/><circle cx=\"192\" cy=\"144\" r=\"8\" fill=\"#F07B67\" opacity=\"0.45\"/>"
          + "</svg>";
      }

      function launchEasterEgg(key) {
        const egg = EASTER_EGGS[key];
        const overlay = document.getElementById("egg-overlay");
        if (!egg || !overlay) return;

        playCelebrationChime();

        let pHTML = "<div class=\"egg-particles\">";
        for (let i = 0; i < 16; i++) {
          const sym = egg.particles[i % egg.particles.length];
          const left = (i * 6.3 + 3) % 94;
          const dur = (3.0 + (i % 4) * 0.7).toFixed(1);
          const delay = ((i % 5) * 0.45).toFixed(2);
          pHTML += "<span class=\"egg-particle\" style=\"left:" + left + "%;animation-duration:" + dur + "s;animation-delay:" + delay + "s;\">" + sym + "</span>";
        }
        pHTML += "</div>";

        let html = pHTML;
        html += "<div style=\"position:relative;z-index:2;width:100%;max-width:360px;display:flex;justify-content:space-between;align-items:center;\">";
        html += "<span class=\"badge\" style=\"background:rgba(255,255,255,0.14);color:#FAF7F2;\">🥚 Easter Egg Unlocked</span>";
        html += "<button id=\"egg-sound-btn\" class=\"icon-btn tap\" style=\"background:rgba(255,255,255,0.14);border-color:transparent;color:#FAF7F2;\" type=\"button\">" + (state.eggSound ? "🔊 Sound On" : "🔇 Muted") + "</button>";
        html += "</div>";

        html += "<div class=\"egg-stage\">" + getEasterEggSVG(key) + "</div>";
        html += "<div class=\"egg-caption-box\">";
        html += "<h2 class=\"serif\" style=\"margin:0 0 8px;font-size:26px;color:#FFD166;\">" + esc(egg.title) + "</h2>";
        html += "<p style=\"margin:0;font-size:15px;line-height:1.45;color:#F7F1E8;\">" + esc(egg.caption) + "</p>";
        html += "</div>";

        html += "<div class=\"egg-actions\">";
        html += "<button id=\"egg-replay\" class=\"btn btn-soft tap\" style=\"background:rgba(255,255,255,0.14);color:#FAF7F2;\" type=\"button\">↻ Replay</button>";
        html += "<button id=\"egg-close\" class=\"btn btn-primary tap\" type=\"button\">Continue ✓</button>";
        html += "</div>";

        overlay.innerHTML = html;
        overlay.classList.remove("hidden");

        const sBtn = document.getElementById("egg-sound-btn");
        if (sBtn) sBtn.addEventListener("click", function () {
          state.eggSound = !state.eggSound;
          saveState();
          sBtn.textContent = state.eggSound ? "🔊 Sound On" : "🔇 Muted";
          if (state.eggSound) playCelebrationChime();
        });
        const rBtn = document.getElementById("egg-replay");
        if (rBtn) rBtn.addEventListener("click", function () { launchEasterEgg(key); });
        const cBtn = document.getElementById("egg-close");
        if (cBtn) cBtn.addEventListener("click", function () { overlay.classList.add("hidden"); overlay.innerHTML = ""; });
      }

      // Modals
      function openModal(title, bodyHTML) {
        const root = document.getElementById("modal-root");
        if (!root) return;
        root.className = "modal-backdrop";
        root.innerHTML = "<div class=\"sheet\"><div class=\"sheet-head\"><strong class=\"serif\" style=\"font-size:18px;\">" + esc(title) + "</strong><button id=\"modal-close\" class=\"icon-btn tap\" type=\"button\">✕</button></div><div class=\"sheet-body\">" + bodyHTML + "</div></div>";
        const cl = document.getElementById("modal-close");
        if (cl) cl.addEventListener("click", closeModal);
        root.onclick = function (e) { if (e.target === root) closeModal(); };
      }

      function closeModal() {
        const root = document.getElementById("modal-root");
        if (!root) return;
        root.className = "hidden";
        root.innerHTML = "";
      }

      // Boot & Viewport Listeners
      function refitViewport() {
        const wrap = document.getElementById("map-svg-wrap");
        if (wrap) {
          wrap.style.minHeight = "360px";
        }
      }

      document.addEventListener("DOMContentLoaded", function () {
        loadState();
        applyTheme();
        pickItalianVoice();
        if ("speechSynthesis" in window) {
          window.speechSynthesis.onvoiceschanged = pickItalianVoice;
        }

        window.addEventListener("resize", refitViewport);
        if (window.visualViewport) {
          window.visualViewport.addEventListener("resize", refitViewport);
        }

        const themeBtn = document.getElementById("btn-theme");
        if (themeBtn) themeBtn.addEventListener("click", function () {
          state.theme = state.theme === "dark" ? "light" : "dark";
          applyTheme();
          saveState();
        });

        const pBtn = document.getElementById("btn-pronuncia");
        if (pBtn) pBtn.addEventListener("click", openPronunciaModal);
        const spBtn = document.getElementById("btn-study-pronuncia");
        if (spBtn) spBtn.addEventListener("click", openPronunciaModal);

        const backBtn = document.getElementById("btn-study-back");
        if (backBtn) backBtn.addEventListener("click", function () {
          studySession = null;
          render();
        });

        document.querySelectorAll(".nav-btn").forEach(function (b) {
          b.addEventListener("click", function () {
            state.tab = b.getAttribute("data-tab");
            studySession = null;
            render();
          });
        });

        render();
      });
    })();
  </script>
</body>
</html>
