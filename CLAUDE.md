# SwiftUI Polish

An agent skill (open Agent Skills format, packaged as a Claude Code plugin) that runs a SwiftUI screen in the iOS simulator, critiques its design against Apple's HIG and accessibility rules, fixes the code, and produces a before/after image.

## Ground rules

- The GitHub repo is public. No plugin or directory publishing and no posts until Tate says so in the session.
- Ask before installing anything with Homebrew, npm or pip. Xcode's tools (`xcodebuild`, `xcrun simctl`, `swift`) are fine.
- Commit locally at the end of each milestone, after Tate reviews it.
- No code, apps, screenshots or names from work or private projects anywhere in this repo. Demo images come only from `examples/SloppyHabits`.
- No Apple logos or images, and never imply Apple endorsement. Cite the HIG by section name and link, in our own words.

## Tech choices

- Scripts: POSIX shell (`bash`, `set -euo pipefail`) plus small Swift scripts run with `swift file.swift`. No Node or Python needed at runtime.
- The skill must work with only Xcode installed. XcodeBuildMCP is optional: use its accessibility frames for tap-target and spacing checks when it's there.
- Demo app: SwiftUI, iOS 18+ deployment target, no third-party packages.

## Layout

```
swiftui-polish/
  README.md
  LICENSE                          MIT
  CLAUDE.md
  AGENTS.md                        points Codex and others at the skill
  .claude-plugin/
    plugin.json
    marketplace.json
  skills/swiftui-polish/
    SKILL.md                       the loop, when to use it, stop rules
    rubric.md                      critique rubric with HIG and WCAG links
    references/
      slop-tells.md                native AI-slop patterns with fixes
      swiftui-fixes.md             before/after SwiftUI snippets
    scripts/
      capture.sh                   build, install, launch, open screen, screenshot
      matrix.sh                    light/dark x 3 text sizes on the live screen
      lint.sh                      code scan for fixed fonts, raw colors, tiny frames
      compose.swift                stitch before/after into one PNG
  examples/SloppyHabits/           deliberately AI-styled demo app
  docs/images/                     README images and GIF
  .github/workflows/check.yml      SKILL.md and lint checks (no simulator)
```

## Key commands

```
# build for a simulator
xcodebuild -scheme <Scheme> -destination 'platform=iOS Simulator,name=<Device>' -derivedDataPath .swiftui-polish/build build

# simulator control
xcrun simctl boot <Device>
xcrun simctl install booted <path/to/App.app>
xcrun simctl launch booted <bundle.id> [launch args]
xcrun simctl openurl booted <scheme://screen>
xcrun simctl status_bar booted override --time 9:41 --batteryState charged --batteryLevel 100
xcrun simctl ui booted appearance light|dark
xcrun simctl ui booted content_size large|accessibility-extra-extra-extra-large
xcrun simctl io booted screenshot --type=png <file.png>
```

Check `xcrun simctl help ui` on the installed Xcode before relying on flag names; update this file if they differ.

## Working files the skill writes in a user's project

- `.swiftui-polish/screens.json`: how to reach each screen (deep link, launch args, or "manual").
- `.swiftui-polish/runs/<timestamp>/round-N/*.png`, `report.md`, `before-after.png`.
- `.swiftui-polish/config.json`: matrix size, never-touch list, max rounds (default 3).

## Style

- Findings: severity (Fix, Improve, Consider), tag (Rule or Taste), area, file:line, one-line why, one-line fix.
- Edits to user code: smallest diff that fixes the finding; reuse their color and font tokens; never rename or restructure views.
