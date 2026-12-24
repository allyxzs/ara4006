# Contributing to ARA 4006 — Organizer · Wedding

Thank you for helping couples plan calmer weddings! ARA 4006 is a Crystal-first, local-first, trilingual (EN/PT-BR/ES) celebrations agent. Contributions in any of the three languages are welcome.

## Principles

1. **Crystal is primary.** Planning rules belong in `src/ara4006.cr` with specs in `spec/ara4006_spec.cr`; the web page mirrors the Crystal vocabulary.
2. **Local-first, always.** No accounts, no tracking, no network calls with user data. Wedding details (names, addresses, budgets) must never leave the device unless the user explicitly exports them.
3. **Trilingual by default (i18n).** Every user-facing string ships in English, Portuguese (Brazil) and Spanish. A feature is not done until all three languages read naturally — not machine-translated word salad.
4. **Calm over clever.** This tool is used in stressful weeks. Prefer clear checklists, generous buffers and forgiving defaults.

## Development

```bash
# Crystal specs (primary implementation)
crystal spec

# Crystal demo
crystal run src/demo.cr

# Web checks (Node 20+)
node tests/run.mjs
```

Open `index.html` directly in a browser for the web app; no build step and no dependencies.

## Making changes

- Keep commits small and descriptive (e.g. `Add seating-chart export`, `Fix budget rounding in Crystal core`).
- Add or update Crystal specs for every rule change, and web checks for every UI behaviour change.
- Update `README.md`, `README.pt-BR.md` and `README.es.md` together when behaviour changes.
- Update `CHANGELOG.md` under an `Unreleased` heading.
- Never commit real wedding data, guest lists, photos or secrets — use the fictional scenarios in `examples/scenarios.md`.

## Translations (i18n)

- Portuguese is Brazilian Portuguese (PT-BR); Spanish is neutral international Spanish (ES).
- Keep wedding vocabulary consistent across `index.html`, the READMEs and `docs/guide.md`.
- If you are fluent in only one language, mark the other two strings with a `TODO(i18n)` note in your pull request description so a reviewer can help.

## Pull requests

Describe what changed, why, and how you tested it (`crystal spec` and `node tests/run.mjs` output). CI runs both suites plus the Pages deploy on every push to `main`.

---

## Contribuindo (PT-BR)

Obrigado por ajudar casais a planejar casamentos mais tranquilos! Crystal é a implementação principal, tudo é local-first e trilíngue (EN/PT-BR/ES). Rode `crystal spec` e `node tests/run.mjs` antes de abrir um pull request, atualize os três READMEs juntos e nunca envie dados reais de casamento.

## Contribuir (ES)

¡Gracias por ayudar a las parejas a planificar bodas más tranquilas! Crystal es la implementación principal, todo es local-first y trilingüe (EN/PT-BR/ES). Ejecuta `crystal spec` y `node tests/run.mjs` antes de abrir un pull request, actualiza los tres README juntos y nunca subas datos reales de una boda.
