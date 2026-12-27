# Critique rubric (seed for skills/swiftui-polish/rubric.md)

Every finding has:
- **Severity:** Fix (breaks a rule or looks broken), Improve (clear taste win), Consider (optional). The loop stops when no Fix findings are left.
- **Tag:** Rule (backed by Apple's HIG or WCAG, checkable) or Taste (opinion, can be switched off in config).

| Area | Rule checks | Taste checks | How it's seen |
| --- | --- | --- | --- |
| Type | Dynamic Type text styles, no fixed point sizes; nothing clipped at the largest accessibility size | One clear title per screen; weight for hierarchy instead of size jumps | lint + text-size shots |
| Color | Semantic colors that survive dark mode; body text contrast at least 4.5:1 | Accent used sparingly; no gradient on every card | light/dark shots + lint |
| Layout | Content inside safe areas; no overlap or truncation | One spacing scale; aligned edges; standard margins | shots + accessibility frames if XcodeBuildMCP |
| Touch | Tap targets at least 44 x 44 points; icon-only buttons have accessibility labels | Standard controls before custom ones | frames + lint |
| Navigation | Titles, toolbars and tab bars where iOS puts them | Sheets vs pushes chosen like system apps | shots + code |
| Icons | SF Symbols at consistent weight and scale | No emoji standing in for icons | shots |
| Platform feel | Lists and settings use List and Form styles | Swipe actions and context menus where expected; Liquid Glass and materials where iOS 26 expects them | code + shots |
| AI-slop tells | none | Web-style hero headers, centered everything, big rounded cards with heavy shadows, purple gradients, custom fonts fighting SF | shots |

Rules for the critic:
- Measure with code and accessibility frames; use screenshots for overall feel, clipping and dark-mode breakage. Don't claim pixel measurements from a screenshot.
- Never change brand colors or custom fonts listed in the never-touch list; suggest instead.
- Cite the HIG or WCAG page for every Rule finding, in our own words.
