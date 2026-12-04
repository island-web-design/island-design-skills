# island-design-skills

All design-related skills for Island, in one repo. Skills live in `skills/<name>/SKILL.md`.

Groups: Island (island-brand, island-design-agent, better-design-workflow, inspiration-planning), UI/UX (better-design, frontend-design, apple-design, ui-ux-pro-max, refero-design, pick-ui-library, prototype, learn-taste, break-ui, mobile-native, emil-design-eng, ask-emil, ask-sonner), motion (animate*, animation-*, choreograph, gestures, improve/remove/review-animations, find-animation-opportunities, gsap-*), 3D and shaders (shaders, shader-glsl, particle-system, threejs-animation).

The custom Island Brand, Island Design Agent and Better Design Workflow skills have one editable source: the private `island-web-design/skill-builder` repository. They are not duplicated here. Check out `skill-builder` alongside this repository, or set `ISLAND_SKILL_BUILDER` to its location. The installer links directly to those originals, so edits are shared immediately on this Mac. Updating either GitHub repository still requires committing and pushing its changes; cloning on another machine requires both repositories. The AgencyAnalytics custom skill remains in skill-builder.

The other design skills live in this repository. `./install.sh` adds missing links for Claude, Codex, OpenCode and shared `.agents` folders; it leaves existing entries untouched. The Better Design skill and tools are optional and should be used when Jordan explicitly requests them. Some skills require original brand documentation, artwork, tools or services.

The [Island Web UI plugin](https://github.com/island-web-design/island-monorepo/tree/main/plugins/island-web-ui) supplies the planning entry point and read-only brand MCP. The `design-thinker`, `skill-creator`, `website-cloning`, and `seo-auditor` skills originate from the Replit skill bundle and are maintained here; install them with the other skills above.
