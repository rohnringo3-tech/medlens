# MedLens

**Photograph any medicine. Understand it in seconds.**

MedLens turns a phone camera into a plain-language pharmacist's assistant: snap a medicine box, bottle, or blister sheet and get what it is, how it's taken, its warnings, danger signs that need a doctor — and, most importantly, whether it clashes with the medicines you already take.

Built solo by a 14-year-old student for the UnivaBio hackathon ("AI for Human Health").

## Why it matters

Medicine labels are written for professionals, printed in tiny fonts, and often not in the reader's first language. People guess — and guessing with medicine is dangerous. MedLens reads the label for you, explains it simply in 7 languages (English, Swahili, French, Spanish, Portuguese, Arabic, Hindi), and quietly watches for the mistakes that hurt people: dangerous drug combinations and accidental double-dosing of the same ingredient sold under two brand names.

## What it does

- **Scan** — live in-app camera (or photo picker) → Gemini vision reads the label → structured plain-language card.
- **Ground** — the medicine name is cross-checked against openFDA's official label database; on a match, the card shows a MATCHED badge, excerpts from the real FDA label, and a link to the full label. AI text is clearly separated from official text.
- **Protect** — every scan is checked against your saved medicines using a built-in interaction table (works fully offline) plus an AI second opinion. Clashes appear as AVOID/CAUTION cards in plain words. Duplicate active ingredients across brands are flagged as overdose risks.
- **Guard rails** — prescription-only medicines never get invented doses (the app refuses and tells you to follow your doctor); loose pills force a low-confidence warning; uncertain reads are labeled, never bluffed; every card carries a "not medical advice" disclaimer with poison-control guidance.
- **Remember** — saved medicines get a dose note and daily reminders (Morning / Midday / Evening / Night, each with its own time).
- **Install** — it's a PWA: add to home screen, works offline after first load.

## Try it

**Live: https://medlens.rohnringo3.workers.dev** — no account, no key, no setup. Point your camera at any medicine, or press "Try a sample — Advil" and follow the blue button to watch MedLens catch the real ibuprofen-aspirin interaction between two scans.

Running it yourself instead? Paste a free Gemini API key (aistudio.google.com) into Settings for live scanning, or use the samples keyless.

## Run locally

```bash
node server.js
# open http://localhost:7860
```

No build step, no dependencies. One HTML file, one tiny static server.

## Architecture

| Layer | Choice | Why |
| --- | --- | --- |
| UI | Single-file vanilla JS PWA | zero dependencies, instant load, easy to audit |
| Vision + language | Gemini 2.5 Flash (JSON mode) | reads labels in any language, structured output |
| Ground truth | openFDA drug label API | official US label database, citable source |
| Safety net | Built-in interaction table + AI cross-check | core safety works offline and keyless |
| Hosting | Static + optional Cloudflare Worker proxy (`deploy/worker.js`) | server-held API key, rate-limited, so visitors scan with zero setup |

Privacy: photos are sent only to the AI for analysis and never stored; your medicine list and key live in your browser's localStorage only.

## Disclaimer

MedLens explains labels — it is **not medical advice**, and AI can make mistakes. Always confirm the name on the card matches your package, and follow your doctor or pharmacist.
