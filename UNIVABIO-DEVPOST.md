# MedLens — UnivaBio 2026 Devpost kit (paste-ready)

> Deadline: Oct 7. Needs: this form + the demo video link + repo link.
> Live app: https://medlens.rohnringo3.workers.dev
> Repo: https://github.com/rohnringo3-tech/medlens (public)
> Video: PASTE-YOUTUBE-LINK-HERE (unlisted is fine)

**Project name:** MedLens

**Tagline (short):**
Photograph any medicine. Understand it in seconds — in plain language, checked against the official drug database.

## Inspiration

In my house, medicines live in a drawer: half-used sheets, boxes with tiny writing nobody reads, and no pharmacist nearby at 10pm. My family kept asking me what things were for. I realized the label is the problem — it speaks doctor, not human. So I built the translator.

## What it does

Take a photo of a medicine box, bottle or sheet:

1. AI reads the label and turns it into a plain-language safety card: what it is, how to take it, warnings, and when to see a doctor.
2. The name is checked against openFDA, the official US drug label database, so the card is grounded in real data, not just AI memory.
3. Every medicine you save gets checked against the new one by a built-in drug-clash table — including the trap where two brand names are secretly the same drug (Panadol and Tylenol are both paracetamol; taking both is a double dose).
4. Dose reminders, so the medicine actually gets taken.

It is a web app. No install, no account, works on any phone browser, and visitors can scan for free — the AI key lives on the server, never in the page.

## How I built it

Single-file web app (zero frameworks) served by a Cloudflare Worker. The Worker proxies Gemini with a server-held key and a prompt guard so the endpoint cannot be abused as a free AI relay. openFDA is queried directly for label grounding. The drug-clash checker is deterministic code — a hand-built table of dangerous pairs and same-ingredient synonyms — because safety decisions should come from auditable code, not from an AI's mood.

## Challenges I ran into

Making the AI honest. An AI will happily invent a dosage if you let it, and in a medicine app a confident wrong answer is dangerous. The fix was structure: the AI only fills a fixed card format, the app marks uncertain reads with a "double-check the label" warning, and anything safety-critical (clash detection, reminders) is plain code I can test.

## Accomplishments I'm proud of

It works on the cheapest phone with a browser. The same-drug-twice trap — the mistake real families actually make — is caught deterministically. And my own family uses it.

## What I learned

AI is a great reader and a terrible authority. Let it read and explain; never let it decide.

## What's next

A bigger clash table, more languages, and pill-level counting — which I have already built into the next-generation engine (MedLens Vision, my OpenCV AI Competition entry) and will fold back into MedLens.

## Built with

javascript, cloudflare-workers, gemini, openfda, pwa

## Team

Rohn Ringo, 14, Dar es Salaam, Tanzania — solo.
