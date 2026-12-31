---
name: responsive-ui
description: Responsive layout rules for Duel Master across phones (portrait and landscape), tablets, laptops, desktops and TVs. Use when building or fixing any layout, breakpoint, spacing or typography.
---

# Responsive UI Skill

## 1. The five-screen ladder

| Class | Range | Behavior |
| --- | --- | --- |
| Phone portrait | < 640px | single column, bottom nav, stacked panels, full-bleed cards, modals become bottom sheets |
| Phone landscape | short viewport (`max-height: 480px`) | compressed vertical rhythm, 4-column quick actions, centred modals, slimmer header |
| Tablet | 640–1023px | bottom nav, 2-column content blocks, larger card grids |
| Laptop / desktop | 1024–1919px | top nav, sidebars beside main content, multi-column grids |
| TV / large screen | ≥ 1920px (2560, 3840) | rem scale ladder grows type and controls, wider container (1800–2400px), 3px focus rings |

## 2. How sizing works here

- **Primary tool: the root font-size ladder** in `variables.css` (16 → 16.5 → 17 → 18 → 20 → 24 → 30px).
  Because components use `rem`, the whole UI scales for TV without rewriting every rule.
- **Container width:** `--container-max` (1440px, TV 1800px). Do not hard-code px widths on page shells.
- **Fluid type:** use `clamp()` for display text (see `.profile-username`, `.auth-brand-title`).
- **Grids:** `repeat(auto-fill, minmax(min(…), 1fr))` so columns appear/disappear by available space, not per device.
- **Safe areas:** use `env(safe-area-inset-*)` for header top, bottom nav, modals and landscape notches.

## 3. Breakpoint rules

Use the existing ranges consistently — do not invent new ones:

```css
@media (max-width: 639px) { /* phones */ }
@media (min-width: 640px) and (max-width: 1023px) { /* tablets */ }
@media (min-width: 1024px) { /* desktop nav appears */ }
@media (min-width: 1920px) { /* TV */ }
@media (max-height: 480px) and (orientation: landscape) { /* landscape phones */ }
@media (hover: none) and (pointer: coarse) { /* touch: bigger targets, no hover-only UI */ }
@media (prefers-reduced-motion: reduce) { /* remove motion */ }
```

## 4. Non-negotiable responsive rules

1. **No horizontal scroll.** `document.documentElement.scrollWidth <= window.innerWidth` at 320, 360, 390, 414,
   768, 1024, 1440, 1920, 2560 and 3840px.
2. **Inputs are ≥ 16px CSS font-size on phones** so iOS Safari does not zoom on focus.
3. **Touch targets ≥ 44×44px.** Use `.btn`, `.sys-btn` and the coarse-pointer media query.
4. **Never hide navigation without a replacement.** Below 1024px the bottom bar replaces the top nav.
5. **Dropdowns must not overflow.** On phones anchor dropdowns to the viewport (`position: fixed; left/right: 0.5rem`)
   as done for `.notif-dropdown`, `.lang-dropdown`, `.user-dropdown`.
6. **Text wraps.** Buttons/labels use `overflow-wrap: anywhere`; translated fa/ar labels are longer than English.
7. **Long names truncate with ellipsis**, never push a flex row wider (`min-width: 0` on flex children).
8. **Modals:** desktop = centered dialog (max 88dvh), phone = bottom sheet (`align-items: flex-end`),
   short landscape = centered again.
9. **Duel focus mode:** header/bottom bars collapse into `.duel-fab`; the board must fit the viewport in portrait and landscape.
10. **RTL:** use `inset-inline-*`, `margin-inline-*`, `padding-inline-*`. Test fa and ar at 390px and 1440px.
11. **Social workspace:** desktop/tablet (≥ 820px) shows a two-pane layout (friends + requests list beside the
    conversation). Below 820px the list is one pane and an open conversation is a fixed full-screen layer
    (`body.social-chat-open` hides the header, bottom nav and footer) with a back button. Use
    `--social-vh` (from `visualViewport`) and `env(safe-area-inset-*)` so the composer stays above the
    mobile keyboard and notch. Escape or the back button returns to the list.
12. **Lobby tabs:** Play and Social share one row; buttons stay ≥ 44px high and wrap cleanly at 320px.
13. **Card component:** `.cf` is fluid (`container-type: inline-size`); do not hard-code card widths in
    new grids. It must keep the 59/86 ratio from 50px thumbnails up to the 280px modal preview.

## 5. Testing tool

Open `/tools/device-lab.html` for the built-in simulator: phones (portrait + landscape), tablets, laptops,
desktop, 1080p and 4K TV presets, rotate button, and a live overflow indicator. It embeds the app in an iframe.

Manual check (browser console):

```js
document.documentElement.scrollWidth > window.innerWidth   // must be false
```

## 6. Files that carry the responsive system

| File | Role |
| --- | --- |
| `public/css/variables.css` | tokens, rem scale ladder, container max |
| `public/css/layout.css` | shell, header, nav, grids, utilities, safe areas |
| `public/css/responsive.css` | breakpoint ladder for grids/pages/touch/landscape/TV |
| `public/css/ui-v3.css` | header/tablet nav fixes, bottom nav, duel focus mode |
| `public/css/polish.css` | auth shell, profile, cards, form controls + late responsive fixes |
| `public/tools/device-lab.html` | device simulator |
