# Duel Master — Skill Files

Reusable, project-specific guides for the people (and AI agents) who work on Duel Master.
Each folder has one `SKILL.md` with rules, checklists and code pointers into this repo.

| Skill | Use it when you… |
| --- | --- |
| [game-design/SKILL.md](game-design/SKILL.md) | design or review UI for the duel, lobby, cards or any game screen |
| [responsive-ui/SKILL.md](responsive-ui/SKILL.md) | build or fix layouts for phone portrait/landscape, tablet, laptop, desktop, TV |
| [web-audio-music/SKILL.md](web-audio-music/SKILL.md) | change the soundtrack/SFX engine or add a new mood |
| [frontend-ux/SKILL.md](frontend-ux/SKILL.md) | write or refactor frontend JS (API calls, routing, state, accessibility) |

## Tools in this folder

- **Device Lab** — `public/tools/device-lab.html` (open `http://localhost:3000/tools/device-lab.html`).
  A responsive simulator: pick a device preset (phones portrait/landscape, tablets, laptops, desktop, 1080p/4K TV),
  rotate it, and load the app inside an iframe. Use it to check a screen without resizing the real window.

## Conventions used in the project

- Design tokens live in `public/css/variables.css` (colors, spacing, radii, z-index ladder, rem scale ladder).
- Page-specific CSS lives in `public/css/pages.css`; component primitives in `components.css`;
  late overrides in `ui-v3.css` and `polish.css`.
- All UI text goes through `t('key')` / `data-i18n` and exists in `lang-en.js`, `lang-fa.js`, `lang-ar.js`.
- RTL (fa/ar) must be checked for every new layout. Use logical properties (`inset-inline-start`, `margin-inline`).
- API calls go through `public/js/api.js` → WebSocket RPC first, HTTP `/api/*` fallback second.
- Cards are HTML/CSS (`public/js/card-face.js` + `public/css/card.css`); duel effects are CSS
  (`public/js/duel-effects.js` + `public/css/duel-effects.css`). There is no WebGL, Canvas or SVG renderer.
- Social state lives in `public/js/social.js` (`SocialStore`) and is rendered by `public/js/chat.js`
  (`SocialView`) inside the Lobby → Social tab. The backend is shared by API/RPC through
  `src/social/service.js`; real-time events go through `src/social/runtime.js` and the WebSocket handler.
