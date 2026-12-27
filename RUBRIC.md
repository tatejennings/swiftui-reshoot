# Critique rubric (seed for skills/swiftui-reshoot/rubric.md)

Every finding has a severity and a tag.

**Severity**
- **Fix:** breaks a Rule, looks broken, or is an AI-slop tell that dominates the first impression of the screen.
- **Improve:** a clear win that isn't broken.
- **Consider:** optional. Reported, never applied.

**Tag**
- **Rule:** backed by a specific HIG or WCAG page, and checkable.
- **Opinion:** design judgment. Can be switched off in config.

Each round applies every Fix finding, plus Improve findings that are small and stay inside the screen's own view files. The loop stops when no Fix findings are left or after 3 rounds.

| Area | Rule checks | Opinion checks | How it's seen |
| --- | --- | --- | --- |
| Type | Text scales with Dynamic Type; nothing clipped at the largest accessibility size | One clear title per screen; weight for hierarchy instead of size jumps | lint + text-size shots |
| Color | Text readable in light and dark; contrast at least 4.5:1 up to 17 pt, 3:1 for 18 pt and up, or bold from 14 pt | Accent used sparingly; no gradient on every card; semantic colors before raw values | light/dark shots + code |
| Layout | Content inside safe areas; no overlap; no essential text cut off | One spacing scale; aligned edges; standard margins | shots + accessibility frames if XcodeBuildMCP |
| Touch | Controls at least 28 x 28 pt (Apple's minimum); icon-only buttons have accessibility labels | Controls at 44 x 44 pt (Apple's default size); standard controls before custom ones | frames or code + lint |
| Navigation | Titles, toolbars and tab bars where the HIG puts them | Sheets vs pushes chosen like system apps | shots + code |
| Icons | Icons consistent in size and weight | SF Symbols first; no emoji standing in for icons | shots |
| Platform feel | none | Settings and plain lists use `Form` and `List`; swipe actions and context menus where expected; Liquid Glass and materials used the way iOS 26 and later do | code + shots |
| AI-slop tells | none | Web-style hero headers, centered everything, big rounded cards with heavy shadows, purple gradients, custom fonts fighting SF | shots |

Rules for the critic:
- Measure with code and accessibility frames; use screenshots for overall feel, clipping and dark-mode breakage. Don't claim pixel measurements from a screenshot.
- A lint hit is a candidate, not a finding. Confirm it in the code: a fixed font size inside `@ScaledMetric`, or a small icon inside a larger tap area, is fine.
- If the app locks itself to light or dark, say so once as a Consider and skip the other appearance.
- Never change brand colors or custom fonts listed in the never-touch list; suggest instead. A never-touch item doesn't keep the loop running.
- A screenshot shows only the visible part of a scrolling screen. The report must say what wasn't seen.
- Cite the HIG or WCAG page for every Rule finding, in our own words. A check with no page to cite is an Opinion.
