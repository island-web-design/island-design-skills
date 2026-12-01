---
name: better-design-workflow
description: Apply Jordan's mandatory Better Design principles and rendered review checks when building or changing UI, UX, frontend interactions, visual components or sales deliverables. Backend-only code, configuration and skill maintenance do not require this workflow.
---

# Better Design workflow

Use the connected Better Design MCP tools. Discover their current tool names and schema instead of assuming old signatures. Do not present an interface as complete if principles or rendered review were skipped. If tools are unavailable, report the missing check and restore access before calling the work complete.

## Before implementation

1. Establish the product's design system. For UI builds call find-design-system first for discovery, while preserving the product's existing theme/components as the authority. For a live site use extract-from-url; preserve its brand colour, font and radius. If there is no existing design system, or extraction reports a flat brand, select an appropriate system and call get-design-system-kit. Discovery does not authorize replacing an established product design or approved Figma components.
2. Call get-ui-principle before styling and get-ux-principle before behavior. Load only task-relevant additional guidance: get-widget-guide for calculators/article widgets, get-react-native-guide for React Native/Expo, get-three-js-guide for Three.js/React Three Fiber, get-shopify-guide for Shopify, and get-sales-principle for sales work.
3. For a custom design system, call create-design-system and poll get-design-system-status. Use its React install command in coding hosts; use get-design-system-kit with target html and the generated projectId in inline canvases. For catalog systems use target react in coding hosts, html in inline canvases, or shopify for Shopify stores. Preserve existing approved components where applicable.

## Build and review

Product screens belong inside their app shell with realistic, appropriately scoped sample data and app-scale titles. Marketing copy sits beside the product photo; preserve the site's header/footer links. Use the client's identity; load island-brand only for Island deliverables.

After implementation call get-review-rules, check-comprehension and inspect-spacing. Spacing evidence must come from rendered DOM, or the simulator accessibility tree for native apps. Fix every critical and serious finding, then recheck the affected output. Review sales assets with get-sales-principle and the applicable comprehension/review checks; DOM spacing applies when there is a rendered interface.

For dashboards, deploy the exact review source to a public HTTPS preview and obtain VALID from finalize-dashboard-review after Better Design captures 390, 1440 and 1728 widths. The preview must contain synthetic or explicitly approved public data. Keep private production apps private: isolate the review preview, remove private connector bindings/secrets and use explicit sample mode. Never publish financial records, client records or credentials to satisfy a review gate. If a safe preview cannot be made, leave the final dashboard review incomplete and explain the blocker.

## Scope

This workflow applies to interface or sales changes within development work, not every task in a repository that happens to contain a frontend. A pure API, test, build-tool or configuration change can finish with its appropriate technical checks. Do not call visual principles to review a TOML file.
