# Public README outline

1. **Top:** name, tagline "Shoot the screen, fix the code, reshoot.", one GIF of a sloppy screen turning native in about 20 seconds.
2. **Install:** the shortest working install for each agent.
   - Claude Code: `/plugin marketplace add tatejennings/swiftui-reshoot` then `/plugin install swiftui-reshoot@swiftui-reshoot`
   - Other agents: `npx skills add tatejennings/swiftui-reshoot --skill swiftui-reshoot`
3. **Use:** "Open your app in the simulator and say: check this screen."
4. **Before/after:** three pairs from SloppyHabits: light, dark, largest text size.
5. **What it checks:** 6 to 8 bullets linking to rubric.md.
6. **How it works:** the 6-step loop in one short list.
7. **Try it:** clone, open `examples/SloppyHabits`, run the skill.
8. **Requirements:** macOS, Xcode, an iOS simulator. XcodeBuildMCP optional.
9. **Safety and privacy:** the scripts make no network calls; screenshots are saved in your project and go only to the AI agent you're already using; it edits code but never commits.
10. **Limits:** iPhone only, and it checks the visible part of a scrolling screen.
11. **Works with:** only agents actually tested.
12. **Badges:** MIT, works-with.
13. **Notes:** "Follows Apple's Human Interface Guidelines. Not affiliated with Apple."

Rules: every image comes from SloppyHabits, with no private details in images or their metadata.
