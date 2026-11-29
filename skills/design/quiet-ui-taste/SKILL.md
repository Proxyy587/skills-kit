---
name: quiet-ui-taste
description: Design UI that feels calm and premium, not AI-generated. Tonal surfaces without borders, one neutral primary button, one motion per interaction kind, short lowercase copy. Use when building or restyling components, pages or settings screens, or when the user says "cleaner", "less slop", "more premium" or "quieter".
---

# Quiet UI taste

A feel to apply, in addition to any project design doc. If the project's own design rules conflict with this, the project wins.

## 1. Separate by tone, not by lines
- Build a dark ladder in small steps: ground, raised (about +6–8% ink), hover (about +12%).
- Use a tone change **or** a border, never both. Menus and popovers get no border and no shadow.
- Shadows only for things that truly float, and mostly in light themes.
- Text has three levels only: primary, secondary (~66%), tertiary (~54%). Never add a fourth.

## 2. One primary action
- Primary button: a neutral pill that inverts the surface (light fill, dark text on dark UI). Hover darkens slightly.
- Secondary: a faint tonal pill.
- Disabled: lower fill and text contrast. Don't fade the whole control.
- Accent colour marks state only (on, focus, selected), never decoration. Status colours mean status.

## 3. Shape
- Small radius ladder, e.g. 6 / 8 / 12 / 14 / 16. Pick from it, don't invent values.
- Buttons and chips are capsules. Inner radius = outer radius minus the inset.

## 4. Motion: one per kind
- Durations from a short set: 50 / 100 / 150 / 200 / 300 ms.
- One default ease: quick ease-out, `cubic-bezier(0.22, 1, 0.36, 1)`.
- One dialog motion, one popover motion, one press (scale ~0.97, tiny overshoot on release), one content swap. Every surface reuses them.
- No idle loops, no layout-property animation, and honour reduced motion by keeping only fades.

## 5. Words
- Lowercase brand, sentence-case everything else, very few words. A label names a thing; it doesn't explain it.
- Calm and concrete: "sorted 63 emails", not "Your assistant is hard at work!".
- At most one playful moment (a mascot, an illustration). The rest stays plain.

## 6. Check yourself
Screenshot every surface in light and dark, at normal and smallest size. List what's wrong, fix it, and compare before and after. Reject anything that is a gradient blob, a glow, stacked cards-in-cards or emoji used as icons.
