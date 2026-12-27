# LARP Wallet

Paper-trading crypto app with a play-money social casino (SweatHouse), including three slots. The whole app is one file: `index.html` (plain HTML, CSS, JS, no build step).

## Running it
- From this folder: `powershell -ExecutionPolicy Bypass -File tools/serve.ps1`, then open http://localhost:8080.

## Source
- Copied 2026-12-27 from the Claude artifact https://claude.ai/artifact/8fHg2QrHzU79stT8AT8Mzk, version 1798396965-30eb.
- `Desktop\Crypto Casino App` holds an older copy (2026-12-19, no slots).
- None of these copies sync. Publish to the artifact only when asked, after checking its live version hasn't moved on.
- The artifact uses the `db`, `user`, `sample`, `tts` and `dictation` capabilities through `window.claude`. Outside Claude these are missing.

## Product rules (from the spec)
- Must not pass for a real wallet: own name, no Phantom logo, permanent "Paper money" label.
- No fake contract addresses for user-launched coins.
- No real money in or out. Chips convert only to paper cash. Pro is a demo with no billing.
- Changed odds are always shown on the affected table.
- Cheated rounds are tagged TEST and left out of stats.
- Simulated prices must be labeled as simulated.
- API keys never go in the browser.

## Code map
Sections in `index.html` are marked `/* ---------- name ---------- */`; search for those. The blackjack, baccarat and slots engines (`bj*`, `bac*`, `sl*`) are pure rules, separate from the UI. If you change rules or payouts, re-simulate the RTP.

State is saved in localStorage under `larpwallet.profiles.v1`.

## Live prices
- Claude artifacts block connections to outside sites, so the artifact always runs on simulated prices. Live prices need a local copy or real web hosting.
- Pump.fun data: PumpPortal for new launches only, DexScreener for prices, and a labeled simulated trade tape that never moves the price.

## Live prices and charts (changed 2026-12-27)
- Every line chart goes through `paint()`. While a price view is open, `frame()` redraws it each animation frame. Second-by-second charts trail the feed by `LAG` (1.2s) so the line can glide between real samples; the price text and order fills are not delayed.
- Price text uses `rollText()` (only changed digits move). Lists use `setHTML()`, which edits cards in place. Don't go back to `innerHTML` for these: it made them blink and could lose taps.
- Trades for the major coins come from Coinbase's `matches` channel. Its `side` is the resting order's side, so `sell` there means someone bought.
- Full-screen view (`showFull`) must stay above the sheet (z-index 20), and the Pro chart above that.
