# island-design-skills

All design-related skills for Island, in one repo. Skills live in `skills/<name>/SKILL.md`.

Groups: Island (island-brand, island-design-agent, better-design-workflow, inspiration-planning), UI/UX (better-design, frontend-design, apple-design, ui-ux-pro-max, refero-design, pick-ui-library, prototype, learn-taste, break-ui, mobile-native, emil-design-eng, ask-emil, ask-sonner), motion (animate*, animation-*, choreograph, gestures, improve/remove/review-animations, find-animation-opportunities, gsap-*), 3D and shaders (shaders, shader-glsl, particle-system, threejs-animation).

island-brand, island-design-agent and better-design-workflow come from skill-builder (the editable originals). The rest were copied from Documents/ChatGPT/ai-client/skills, camillas-at-the-mill, island-workspace and island-inspiration-planner. Island Web UI's brand MCP and planning skills are in island-monorepo/plugins/island-web-ui.

Install: `./install.sh` links the skills into the local Claude, Codex, OpenCode, Devin and shared `.agents` skill directories. It preserves existing entries. Keep this checkout in place and update it to update linked skills; pre-existing copies must be checked separately. This does not configure a hosted Devin environment. Island brand and design-agent workflows also require access to their original documentation, artwork and runner.

The [Island Web UI plugin](https://github.com/island-web-design/island-monorepo/tree/main/plugins/island-web-ui) supplies the planning entry point and read-only brand MCP. The `design-thinker`, `skill-creator`, `website-cloning`, and `seo-auditor` skills originate from the Replit skill bundle and are maintained here; install them with the other skills above.
