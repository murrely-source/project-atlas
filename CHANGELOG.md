# Changelog

## 2026-12-29 — Hide contact form after a successful send

- Fixed the contact form fields, security verification and **Send Message** button staying visible beside the thank-you message after a successful send. The form's grid layout was overriding its `hidden` state; one style rule now lets it hide.
- Updated the public `site.css` resource version so browsers load the fix, and added a responsive-test check for the rule. Wording, scripts and form behavior are unchanged.

## 2026-12-23 — Reword Solaris Horizons description sentence

- Reworded the Solaris Horizons description sentence in the product section in plain language, replacing internal terms that first-time visitors may not know. The meaning is unchanged.
- Other copy, the contact form, styles, images, scripts, data and resource versions are unchanged.

## 2026-12-23 — Fix contact form submission

- Fixed **Send Message** doing nothing once Cloudflare Turnstile had loaded. Validation now checks only the visible form fields, not the hidden input Turnstile adds, and a field without an error element no longer stops the submit handler.
- Updated the public `site.js` resource version so browsers load the fix, and added smoke-test checks for both changes. The endpoint, Turnstile setup, wording and styles are unchanged.

## 2026-12-22 — Refine Solaris Horizons audience sentence

- Reworded the Solaris Horizons audience sentence under **Who approved that use of AI?** for clarity: Solaris Horizons is being built to give midsize businesses that already use AI, including those in insurance and legal services, one place to review each use and record the decision. The audience still matches the approved business plan, and the closing sentence about smaller companies is unchanged.
- Updated the matching smoke-test copy expectation. Other copy, the contact form, styles, images, scripts and data are unchanged.

## 2026-12-22 — Update Solaris Horizons audience sentence

- Replaced the Solaris Horizons audience sentence under **Who approved that use of AI?** so it describes midsize businesses that already use AI, across industries including insurance and legal services, and notes that smaller companies facing the same decisions may be a fit, matching the approved business plan.
- Updated the matching smoke-test copy expectation. Other copy, the contact form, styles, images, scripts and data are unchanged.

## 2026-12-15 — Add Solaris Horizons accountability question and refresh Solutions introduction

- Added the Founder-approved **Who approved that use of AI?** subheading and paragraph directly after the Solaris Horizons **In Development** line.
- Replaced the Solutions introductory paragraph with the Founder-approved wording that names Solaris Horizons as the first platform, in development.
- Updated smoke-test copy expectations and added checks for the new Solaris Horizons copy and its placement. Other sections, images, and the simulated-data disclosure are unchanged.

## 2026-12-01 — Refresh the public Solaris Horizons product section

- Updated public product naming, including Ask Grian, and added the approved customer-value and proof-of-concept copy while retaining the in-development designation.
- Replaced the displayed Governance concept with the approved simulated Monitoring design, preserving the accessible enlargement interaction and the existing product-section URL.

## 2026-11-18 — Temporarily hide public LENS login

- Removed the public-site **LENS Login** control from the LENS product explanation under Founder direction so visitors without access are not invited into the private application.
- Replaced the public LENS concept preview with the exact Founder-supplied Governance overview screenshot, preserving the existing responsive preview, enlarged view, accessibility labels, and concept/sample-data disclosure.
- Preserved the surrounding LENS copy, concept preview, capabilities, layout, navigation, branding, and private LENS application without changing authentication or access.

## 2026-11-09 — LENS login button label

- Renamed the public-site LENS entry button from **Founder sign-in** to **LENS Login** while preserving its existing `https://lens.solarislucerna.ai/` destination and presentation.

## 2026-11-09 — LENS founder sign-in entry point

- Added a focused **Founder sign-in** button beside the LENS product explanation, linking to the approved `lens.solarislucerna.ai` application domain.
- Reused the existing primary-button treatment and preserved the public site's development-stage copy, navigation, preview, responsive behavior, and accessibility conventions.
- Added automated and manual acceptance coverage for button placement, target, navigation separation, and the protected founder-login boundary.

## 2026-11-08 — Equal Planned Capabilities row-divider gaps

- Matched the rendered gap above and below the Planned Capabilities horizontal row divider while preserving the existing row spacing.
- Left all capability wording, responsive layouts, and other visual styling unchanged.

## 2026-11-08 — Planned Capabilities divider spacing

- Inset the Planned Capabilities vertical dividers so they stop consistently short of the horizontal row divider.
- Preserved the existing desktop, tablet, and mobile grid layouts, capability wording, and visual style.

## 2026-11-08 — Balanced Planned Capabilities grid

- Rebalanced the six Planned Capabilities into two aligned rows of three on desktop.
- Preserved the existing two-column tablet and single-column mobile behavior, with consistent row and column separators at each breakpoint.
- Changed no capability wording, imagery, color, typography, navigation, or unrelated website behavior.

## 2026-11-08 — Approved LENS capability and accessibility copy

- Replaced the six planned-capability descriptions with the approved public wording, including the planned Tasks workspace.
- Updated the Governance concept-preview button and dialog accessible names and shortened the approved contact confirmation.
- Preserved the existing development and sample-data disclosures, layout, styling, imagery, navigation, and product behavior.

## 2026-11-07 — LENS section horizontal presentation

- Moved the approved LENS introduction above the supporting content and converted Planned Capabilities into a compact full-width horizontal presentation.
- Placed the existing concept preview and Current Status beneath the capability strip while preserving all approved copy, imagery, semantics, and interactions.
- Added progressive tablet and mobile wrapping so the five capability descriptions remain readable without horizontal overflow.

## 2026-11-07 — Approved public LENS copy refresh

- Updated the existing LENS introduction, planned-capability descriptions, concept-preview disclosure, and current-status copy with the Founder-approved public wording.
- Preserved the existing page structure, Governance Overview concept image, navigation, styling, accessibility behavior, and public-site deployment boundary.
- Added no LENS application, specification, product functionality, or release-status change.

## 2026-11-07 — LENS Governance overview website mockup

- Replaced the LENS promotional preview with the exact Founder-supplied Governance overview concept mockup while preserving the existing responsive layout, enlarged view, and prototype disclosure.
- Updated the intrinsic dimensions and concise alternative text without representing the mockup, its sample data, or its depicted controls as released product functionality.

## 2026-10-22 — Revised LENS navigation website mockup

- Replaced the illustrative LENS promotional image with the exact owner-approved revised-navigation mockup while preserving the existing page layout, enlarged view, and prototype disclosure.
- Updated concise alternative text to identify the revised Governance navigation without representing the mockup's example content as live product data.

## 2026-10-18 — Approved LENS website mockup

- Replaced the existing LENS promotional image with the exact owner-approved illustrative Intelligence mockup while preserving its existing preview and enlarged-view presentation.
- Updated intrinsic dimensions and concise alternative text without changing surrounding copy, layout, styling, or website behavior.

## 2026-09-04 — LENS prototype enlarged view

- Made the existing LENS Intelligence prototype preview operable by pointer and keyboard to open an enlarged modal view.
- Added native dialog semantics, a visible close control, backdrop dismissal, Escape handling, scroll containment, and focus return.
- Preserved the approved prototype image, disclosure, LENS section structure, and surrounding public-site content.

## 2026-09-04 — LENS Intelligence prototype preview

- Added the approved dark-edition LENS Intelligence prototype screenshot to the existing LENS section after Planned Capabilities and before Current Status.
- Added the approved in-development introduction, meaningful alternative text, and illustrative-prototype disclosure.
- Preserved the existing site structure, visual identity, navigation, and unrelated content while using the established responsive image and spacing conventions.

## 2026-08-16 — Narrative-first Hero

- Removed the **Explore Our Solutions** and **Discover LENS** Hero calls to action so visitors continue through the page narrative.
- Removed the now-empty Hero action wrapper without changing the Hero copy or its established visual treatment.
- Preserved navigation, responsive rules, and all other website sections.

## 2026-08-16 — AI technology company positioning

- Repositioned public metadata, Hero, LENS, About, and Contact copy around Solaris Lucerna as an AI technology company.
- Identified LENS as Solaris Lucerna's first product and platform while preserving its in-development status and human-first limitations.
- Removed public consultancy and advisory framing without changing the website layout, navigation, styling, or established responsible-AI philosophy.

## 2026-08-16 — Public Resources removal

- Removed the placeholder Resources section from the Solaris Lucerna public website without adding a replacement surface.
- Removed the shared Resources navigation entry used by both desktop and mobile navigation.
- Removed Resources-only styling and updated regression coverage for the approved five-link navigation and uninterrupted section flow.

## 2026-08-16 — Solutions narrative presentation

- Removed the obsolete generated numbered-card presentation from Solutions and rendered the approved copy as a continuous semantic narrative.
- Reused the established Solaris Lucerna content width, typography, spacing scale, dividers, color tokens, and restrained gold emphasis without changing any other section.
- Versioned the existing public stylesheet and interaction script so cached card styling or rendering code cannot reappear after deployment.

## 2026-08-16 — Solutions product-first copy alignment

- Replaced the Solutions section's advisory-oriented language with the approved product-first Solaris Lucerna positioning.
- Preserved the existing five-card structure, visual design, responsive behavior, navigation, and dedicated LENS section while introducing no future products or unsupported capabilities.
- Versioned the centralized public content configuration so the approved Solutions copy is loaded immediately after deployment instead of being masked by a cached advisory-era file.

## 2026-08-09 — “A Longer View” narrative enhancement

- Replaced the existing homepage narrative with the approved four-stage account of human ingenuity, expanding capability, AI responsibility, and informed governance.
- Gave the approved narrative hinge deliberate breathing room and restrained typographic emphasis within the existing perspective layout.
- Deepened the established horizon atmosphere with a lightweight CSS illumination treatment while preserving the Dark Edition identity, responsive architecture, accessibility, and surrounding content.

## 2026-08-05 — About positioning copy revision

- Replaced the generic “What Solaris Lucerna Does” headline and supporting text with the approved four-paragraph positioning copy describing the advisory practice, intended audience, governance challenge, human-centered approach, and relationship with LENS.
- Preserved the existing About section structure, typography, styling, navigation, responsive behavior, and surrounding content.

## 2026-08-04 — Responsible AI desktop spacing refinement

- Grouped the Responsible AI quotation and supporting paragraph into one right-column narrative so desktop grid row sizing no longer creates an excessive vertical gap, while preserving the existing mobile spacing.
- Versioned the production stylesheet reference so the corrected structural layout and its approved desktop/mobile spacing are loaded immediately after deployment instead of being masked by a cached stylesheet.

## 2026-08-04 — LENS page refinement

- Promoted LENS to the primary product heading and retained the exact Lucerna Executive Navigation System expansion beneath it.
- Replaced the former “Coming Soon” product label with the accurate “In Development” status.
- Matched the scoped spacing beneath the final Planned Capabilities divider to the panel's existing `2rem` section rhythm without changing the panel, responsive layout, or visual system.

## 2026-08-04 — LENS platform architecture alignment

- Aligned the existing public product section with the approved architecture in which LENS is the Lucerna Executive Navigation System and Solaris Lucerna's platform for responsible AI governance and executive navigation.
- Preserved the existing development-status disclosures, planned-capability language, navigation, layout, styling, accessibility, legacy preview, and governed historical records.

## 2026-07-20 — Solaris Workspace repository extraction

- Migrated the committed Sprint 1 Solaris Workspace application to the private standalone `murrely-source/solaris-workspace` repository.
- Removed the Workspace runtime and Workspace-only CI workflow from Project Atlas after the standalone repository passed its locked install, dependency audit, lint, strict type, contract test, production build, route, and responsive validation.
- Preserved the original Sprint 1 changelog entry, requirement, and ADR-002 for historical traceability.
- Added ADR-003 to establish the corrected repository boundary without changing the public Solaris Lucerna website, governed intelligence, public-site tests, or GitHub Pages deployment.

## 2026-07-20 — Solaris Workspace Sprint 1 foundation

- Added an isolated strict-TypeScript Next.js App Router application under `workspace/` without changing the public `app/` deployment boundary.
- Added the responsive, accessible Workspace shell, executive dashboard, and routes for Business, Documents, Projects, Research, Knowledge, Standards, Clients, Tasks, Meetings, Calendar, Decisions, and Settings.
- Established shared typed document, project, work-item, module, and repository contracts.
- Added clearly labeled foundation records using only charter-named projects and document types; no live business, client, research, or standards data was invented.
- Kept authentication, Supabase persistence, and AI explicitly deferred pending governed architecture and configuration.
- Added a lockfile-controlled PostCSS security override; the production dependency audit reports no known vulnerabilities.
- Added an independent Workspace CI workflow for locked installation, production dependency auditing, linting, strict type checking, tests, and production builds without changing the public Pages artifact.
- Added Sprint 1 requirements, ADR-002, local validation, and Workspace documentation.

All notable changes to Project Atlas will be documented here.

## [0.22.6] - 2026-07-25

### Added
- Added the approved Solaris Lucerna horizon favicon in ICO, 16×16 PNG, 32×32 PNG, and 180×180 Apple touch-icon formats.
- Added relative favicon metadata references that work from both the custom domain and the existing GitHub Pages project path.

## [0.22.5] - 2026-07-25

### Changed
- Added the full “Lucerna Executive Navigation System” expansion directly beneath the Solaris LENS product name in the existing platform section.

## [0.22.4] - 2026-07-25

### Changed
- Refined the Solaris LENS section to identify the platform as a long-term executive intelligence vision currently in active design and development.
- Reframed all listed capabilities as a planned roadmap and added the approved governance-first, human-centered positioning.

### Governance
- Preserved the existing LENS layout, product-name configuration, navigation, styling system, responsive behavior, and accessibility semantics while removing language that could imply currently available platform functionality.

## [0.22.3] - 2026-07-19
### Fixed
- Connected the Contact form helpers through an explicit `initializeContactForm()` lifecycle that registers the active submit handler after the deferred page script has access to the DOM.
- Invoked Turnstile initialization when the API is already available while preserving the global `onSolarisTurnstileReady` callback for normal deferred loading.
- Added guarded JSON parsing, preserved fail-safe handling for connectivity `status: "ok"`, and advanced the public script version so the corrected wiring cannot be masked by a cached file.

### Validation
- Added regression contracts for submit-listener registration, initializer invocation, configured endpoint use, Turnstile initialization, and entry into and restoration from the Sending state.

## [0.22.2] - 2026-07-19
### Fixed
- Versioned the public `site.js` resource URL so browsers cannot retain a pre-contact script after receiving the production Contact form markup.

### Validation
- Confirmed the form ID, submit control, deferred script order, form selector, active submit listener, Turnstile token callback, visible status states, and configured Apps Script POST path remain intact.
- Added a regression contract requiring the handler-bearing public script URL to remain cache-versioned.

## [0.22.1] - 2026-07-19
### Changed
- Refactored the Contact form into a shared two-column grid with a fixed 10.5rem label track and one fluid control track so every input, Subject, Message, Turnstile widget, action, and validation message aligns consistently.
- Top-aligned the Message label with its textarea and retained a one-column mobile form layout below the existing breakpoint.

### Governance
- Preserved all form semantics, labels, Solaris Lucerna styling, endpoint configuration, Turnstile integration, validation, and submission behavior without changing backend logic.

## [0.22.0] - 2026-07-19
### Added
- Replaced the public Contact placeholder with a semantic six-field contact form, inline validation, focusable error summary, announced progress and result states, and the approved success message.
- Added isolated public configuration for the verified Apps Script endpoint and Cloudflare Turnstile Site Key.
- Added explicit Managed Turnstile rendering, token expiry/error handling, preflight-safe JSON transport, duplicate-submit protection, and responsive contact controls.

### Security
- Kept the Turnstile Secret Key, email routing, and all other private values out of the public repository files.
- Required a future production backend response with `status: "success"`; the existing connectivity probe's `status: "ok"` cannot produce a false message-delivery confirmation.
- Preserved the temporary connectivity page as an unlinked diagnostic file and did not expose it through public navigation.

### Validation
- Replaced the former no-form test guards with positive contact semantics, configuration, transport, Turnstile, accessibility, responsive, and fail-safe delivery contracts.

## [0.21.9] - 2026-07-18
### Fixed
- Replaced the secondary Hero CTA's split text-and-product construction with one configuration-driven text node whose visible and accessible label is exactly **Discover LENS**.

### Governance
- Preserved centralized LENS naming, the existing `#lens` destination, button component, styling, dimensions, states, Hero layout, and artwork.

## [0.21.8] - 2026-07-18
### Changed
- Removed the supporting positioning sentence from the Hero so the approved identity, tagline, calls to action, and sunrise remain the only focal elements.
- Simplified the second Hero grid region to the existing call-to-action group without changing button labels, order, or styling.

### Removed
- Removed the unused Hero-introduction style and the now-unneeded positioning value from public brand configuration.
- Removed the obsolete fallback-color contrast pair for the deleted Hero sentence.

### Validation
- Added a regression contract preventing the removed sentence, class, style, or unused configuration property from returning to the Hero.

## [0.21.7] - 2026-07-18
### Fixed
- Replaced split document scroll-padding values with one shared sticky-header token and one `scroll-margin-top` contract for every navigable section.
- Aligned the About section's document position with the approved primary-navigation order, removing the apparent backward jump between Resources, About, and Contact.
- Prevented mobile navigation selection from restoring the pre-menu scroll position before native fragment navigation while preserving scroll restoration for ordinary menu dismissal.

### Validation
- Added navigation regression coverage for unique IDs, one section per destination, document-order parity, absence of hidden anchor workarounds, shared offsets, and native anchor scrolling.

## [0.21.6] - 2026-07-18
### Added
- Added a public-site accessibility contract covering semantics, focus, target sizes, mobile-dialog behavior, forced colors, reduced motion, decorative imagery, and preservation of the approved Hero-artwork checksum.
- Added Project Aurora testing, contrast-evidence, Hero accessibility, keyboard/focus, semantic, and future-maintenance guidance to the repository accessibility standard.
- Added pull-request validation and a pre-deployment quality gate that runs every repository Ruby check before GitHub Pages publication.
- Expanded the manual protocol to cover explicit keyboard commands, 100–400% zoom, continuous resizing, layout stability, rendering responsiveness, actual raster-pixel contrast, representative screen readers, and supported browsers.

### Changed
- Aligned both permanent Hero content regions to the consistently dark upper portion of the unchanged sunrise artwork, using shared grid flow rather than image modification or viewport-specific offsets.
- Removed Hero title nowrap behavior to improve user-defined text-spacing resilience and added a forced-colors fallback for the gradient-filled heading.
- Added native `inert` background isolation and backdrop close behavior to the public mobile navigation dialog.
- Expanded desktop wordmark and navigation link targets to a minimum height of 44 CSS pixels.
- Clarified that automated fallback-color contrast is a regression check rather than evidence for text rendered over raster artwork.
- Recorded unavailable or incompatible browser, assistive-technology, Lighthouse, axe-core, and HTML5-validator tooling separately from passing source checks.

### Removed
- Removed no-op Hero item-alignment declarations that did not affect the auto-sized grid rows.
- Consolidated the duplicate mobile-overlay viewport-height selector while preserving `vh` fallback and `dvh` progressive support.

## [0.21.5] - 2026-07-18
### Changed
- Established the permanent Project Aurora Hero baseline as a coordinated two-region grid containing the primary identity and a narrower supporting-content region.
- Removed the intermediate copy wrapper and all image-dimming logic; the approved sunrise now renders directly at its original brightness, color, and illumination.
- Centered both content regions above the horizon with shared fluid spacing and height constraints, while retaining deterministic title lines and the existing small-phone button behavior.

## [0.21.4] - 2026-07-18
### Changed
- Refactored the Project Aurora homepage Hero into one fluid responsive content stack with explicit heading and support groups, deterministic two-line heading rendering from the centralized company name, fluid vertical rhythm, and stable viewport-height limits.
- Replaced the empty two-column desktop grid and desktop-only support margin patch with a single layout model shared by laptop, ultrawide, tablet, and mobile widths.
- Added a localized left-side readability gradient over the unchanged approved sunrise artwork so copy contrast remains stable as the image focal area shifts across viewport aspect ratios.

## [0.21.3] - 2026-07-18
### Changed
- Grouped the homepage hero supporting paragraph and calls to action and moved that group lower at desktop widths using responsive flow spacing.
- Preserved the hero eyebrow, title, tagline, image, typography, button treatment, tablet layout, and mobile layout unchanged.

## [0.21.2] - 2026-07-18
### Fixed
- Corrected the wide-desktop homepage hero grid so the `SOLARIS LUCERNA` heading uses a stable, responsive 48rem copy track instead of a viewport-dependent fractional track that could clip the final glyph.
- Preserved the existing heading scale, two-line treatment, hero artwork, alignment, and navigation while explicitly allowing glyph overflow within the hero copy wrapper.

## [0.21.1] - 2026-07-18
### Changed
- Simplified the public website footer to one centered, two-line copyright and professional-judgment statement.
- Removed the duplicate Solaris Lucerna brand lockup, tagline, footer navigation, and their footer-only layout styles while preserving the existing divider, typography, colors, and responsive behavior.

## [0.21.0] - 2026-07-18
### Fixed
- Replaced the legacy mobile adaptation of `.site-navigation` with a dedicated, deterministic `.mobile-nav-overlay` component.
- Added explicit opaque overlay, label, link, visited-state, selected-state, divider, close-button, SVG, focus, viewport-height, and hidden-state contracts.
- Replaced transform/visibility mobile state transitions with the native `hidden` attribute and direct `aria-expanded`/`aria-hidden` synchronization.

### Governance
- Preserved the existing desktop navigation, centralized navigation data, header dimensions, homepage hero, page content, typography, and all non-navigation sections.

## [0.20.9] - 2026-07-18
### Fixed
- Replaced fragmented mobile navigation color overrides with one menu-scoped `--mobile-navigation-foreground` contract inherited by the heading, links, selected item, and close control.
- Removed the accumulated descendant `!important` rules and explicitly kept the mobile container, list, items, and controls fully opaque.
- Synchronized the existing `is-open` class with `aria-hidden` and inert state so closed-state accessibility behavior cannot remain active after opening.

## [0.20.8] - 2026-07-18
### Fixed
- Overrode the global inactive navigation color for every open mobile-menu label, link, descendant span, close control, and potential SVG path using scoped `!important` contrast declarations.
- Forced full opacity on the open navigation container, list, and list items so no parent state can darken mobile menu content.

## [0.20.7] - 2026-07-18
### Fixed
- Added explicit iPhone Safari text-rendering overrides for the open mobile navigation label, links, selected item, and close control.
- Standardized mobile navigation text on `#F2F6FA` with full opacity, normal blending, no filters or shadows, and current-color WebKit text fill.

## [0.20.6] - 2026-07-18
### Fixed
- Made the mobile navigation a fully opaque, full-viewport deep navy panel with `100vh` and `100dvh` height contracts for iPhone Safari.
- Strengthened the navigation heading, links, dividers, selected state, and close-control contrast.
- Added iOS-safe fixed-body scroll locking and exact scroll-position restoration when the menu closes.

## [0.20.5] - 2026-07-18
### Fixed
- Replaced the mobile navigation drawer's near-black surface with an opaque deep navy background.
- Increased mobile link and close-control contrast and added a clear current-page treatment without changing desktop navigation or menu behavior.

## [0.20.4] - 2026-07-18
### Changed
- Extended the hero artwork across the full viewport width while retaining the existing contained text layout.
- Scaled the background proportionally to `100% auto` so the complete horizontal composition reaches both viewport edges without stretching or cropping the horizon.

## [0.20.3] - 2026-07-18
### Changed
- Integrated the approved sunrise artwork directly into the hero background and removed the separate image component.
- Preserved the complete composition with contained, bottom-centered sizing on the matching solid deep navy background.

## [0.20.2] - 2026-07-18
### Changed
- Removed the frame, border, panel background, padding, rounded corners, shadow, and overlay surrounding the approved homepage hero artwork.
- Matched the hero section to the artwork's near-black deep navy edge so the full uncropped composition blends directly into the page.

## [0.20.1] - 2026-07-18
### Changed
- Replaced the temporary homepage hero-artwork placeholder with the approved `hero-sunrise.png` production asset.
- Preserved the artwork's native 1536×1024 proportions with responsive intrinsic sizing and no cropping, filters, overlays, or animation.

## [0.20.0] - 2026-07-18
### Added
- Added the Project Aurora Phase 1 repository audit, architecture summary, and phased implementation plan.
- Added a calm educational homepage passage that places AI within the longer history of tools extending human capability and explains governance before presenting services.

### Changed
- Replaced the hero's grid-like decoration with a restrained atmospheric treatment aligned with the Solaris Lucerna visual standards.
- Centralized the public typography stacks as design tokens and added a reusable responsive narrative layout.
- Updated the accessible primary-navigation state when visitors move between homepage sections.

### Governance
- Preserved the governed internal preview, intelligence dataset, deployment boundary, and historical naming records unchanged.
- Retained the explicit approved-artwork handoff rather than cropping a brand guide or introducing substitute imagery.
- Kept Phase 2 interior pages, integrations, publications, and unapproved factual content outside this change.

## [0.19.0] - 2026-07-18
### Added
- Added the Solaris Lucerna V2 repository audit and phased implementation plan.
- Added centralized Solaris Lucerna and LENS configuration.
- Added a dependency-free public website design system, accessible shared navigation, and executive-facing homepage.
- Added explicit production-asset guidance for the pending approved cinematic hero artwork.

### Changed
- Changed the GitHub Pages entry point from the Nexus dashboard to the Solaris Lucerna public homepage while preserving the existing static deployment architecture.
- Renamed the Pages workflow for the Solaris Lucerna website preview.
- Updated repository documentation and public-site validation contracts.

### Governance
- Preserved the complete former entry point at `app/nexus-preview.html` and retained its application logic, styles, theme implementation, governed intelligence dataset, and internal engineering references.
- Did not crop the brand-standard boards, invent client claims, add unapproved imagery, fabricate publications, activate unfinished LENS capabilities, or add a non-functional data-collecting contact form.

## [0.18.1] - 2026-07-15
### Changed
- Replaced the three-part application footer with the exact approved statement: **© 2026 Powered by Solaris Labs - Technology for Human-Centered AI**.
- Removed the global header search interface, responsive search presentation, and placeholder search behavior without changing Intelligence Center filters.
- Returned the 768–1100px header to a single identity row and limited the header-tools row to the mobile menu breakpoint.

### Governance
- Preserved the approved four-route navigation, Solaris Labs and Solaris Nexus identity, governed intelligence data, legacy unexposed content, themes, and GitHub Pages-compatible resources.
- Retained prior search-scope information as explicitly unexposed legacy structured data for controlled future extensibility.

## [0.18.0] - 2026-07-15
### Changed
- Simplified the Solaris Nexus primary navigation to Overview, Ask Nexus, Intelligence Center, and Settings.
- Replaced the former dashboard-card Overview with Top AI Headlines, previous-conversation status, and Notifications only.
- Added the Ask Nexus prompt foundation with explicit preview-only, non-connected behavior.
- Consolidated governed news, learning, standards, frameworks, laws, and regulations into one Intelligence Center feed and retained filterable monitoring scope.
- Updated Settings to distinguish the working Theme preference from future Accessibility, Notifications, and Language placeholders.

### Governance
- Preserved all five governed intelligence records unchanged and retained the preliminary-pending-Board-disposition notice.
- Retained former workspace content in the application source without exposing obsolete primary routes, preserving information and future extensibility.

### Validation
- Added an exact four-route navigation regression test and updated smoke, contextual-intelligence, responsive, and manual review contracts.
- Preserved the shared Intelligence Drawer, safe source links, Chair Notes, bookmarks, theme persistence, mobile navigation, global search, approved header identity, and GitHub Pages-compatible relative resources.

## [0.17.8] - 2026-07-14
### Changed
- Increased the Solaris Labs tagline size from 30px to 34.5px while preserving Montserrat Medium (500).
- Reduced tagline tracking from 11px to 8px, keeping its overall width, optical center, wording, and hierarchy effectively unchanged.
- Added controlled Dark and Light v4 lockups and updated the dashboard header references.

### Validation
- Preserved the Solaris monogram, SOLARIS LABS wordmark, colors, backgrounds, overall proportions, header layout, and Solaris Nexus product block.

## [0.17.7] - 2026-07-14
### Changed
- Increased only the **Technology for Human-Centered AI** tagline from Montserrat Regular (400) to Montserrat Medium (500) in both Solaris Labs theme lockups.
- Added versioned Dark and Light v3 production assets and updated the dashboard header references.

### Validation
- Preserved tagline size, tracking, centering, wording, hyphenation, capitalization, and theme colors.
- Preserved the Solaris monogram, SOLARIS LABS wordmark, backgrounds, lockup proportions, header layout, Solaris Nexus product block, and responsive behavior.

## [0.17.6] - 2026-07-14
### Changed
- Updated the global header to use the newly approved Dark and Light Solaris Labs production lockups carrying the **Technology for Human-Centered AI** tagline.
- Updated the grouped logo accessible name and image alternatives to match the approved corporate identity.

### Validation
- Preserved the existing lockup sizing, header alignment, Solaris Nexus product block, responsive behavior, and persisted theme switching.

## [0.17.5] - 2026-07-13
### Changed
- Cropped native-resolution Dark and Light Solaris Labs header lockups from the Chair-approved composite source without resizing or altering the artwork.
- Replaced the standalone monogram and live-text identity with one complete, theme-appropriate Solaris Labs lockup while preserving the Solaris Nexus product block and header behavior.

### Accessibility
- Applied the accessible name **Solaris Labs — Executive Intelligence for Responsible AI** to the consolidated corporate identity and both theme assets.
- Preserved one accessible identity announcement through the grouped image role and excluded the non-active theme asset from presentation with `display: none`.

### Validation
- Preserved lockup proportions with fluid native-resolution images and responsive widths for desktop, tablet, and phone layouts.
- Preserved the approved source image unchanged at `app/assets/brand/solaris-labs-approved-theme-lockups.png`.

## [0.17.4] - 2026-07-13
### Fixed
- Removed duplicate theme-specific monogram elements from the Solaris Labs header identity.
- Replaced the 86px theme assets with the approved 512px transparent monogram at `app/assets/brand/solaris-labs-monogram-transparent-512.png`.
- Retained one live-text Poppins/Montserrat corporate identity block for both Dark and Light themes.

### Accessibility
- Consolidated the monogram and adjacent live text into one accessible Solaris Labs identity announcement while preserving `alt="Solaris Labs"` on the monogram.
- Preserved the existing WCAG AA wordmark and descriptor color tokens in both themes.

### Validation
- Preserved header dimensions, divider placement, product identity, search, mobile navigation, responsive sizing, and persisted theme behavior.

## [0.17.3] - 2026-07-13
### Changed
- Applied the same 4px optical lift to the Dark-theme Solaris Labs monogram.
- Preserved both logo dimensions, lockup spacing, header height, and responsive sizing.

## [0.17.2] - 2026-07-13
### Changed
- Raised only the Light-theme Solaris Labs monogram by 4px to align its optical center with the corporate wordmark.
- Preserved the logo dimensions, lockup gap, header height, responsive sizing, and Dark-theme presentation.

## [0.17.1] - 2026-07-13
### Fixed
- Removed the embedded dark rectangle from the Solaris Labs monogram in Light theme by adding a transparent-background light asset.
- Added explicit theme-aware image switching while preserving the original dark-theme asset unchanged.
- Set both theme-specific logo alternatives to the accessible name **Solaris Labs** without using CSS filters or background images.

### Validation
- Confirmed transparent light-asset corners, preserved 86×83 proportions, unchanged dark-asset checksum, responsive logo sizing, and existing Dark/Light contrast contracts.

## [0.17.0] - 2026-07-13
### Changed
- Updated only the global header corporate identity from Solaris AI Risk & Governance Advisory to **Solaris Labs — Executive Intelligence for Responsible AI**.
- Preserved the **Solaris Nexus — Intelligence Platform** product block, divider, header dimensions, search, navigation, responsive behavior, and theme behavior.
- Added theme-aware corporate wordmark and tagline tokens using the approved Solaris palette and declared Poppins/Montserrat typography with system fallbacks.
- Added a future Solaris Labs ecosystem website and product-switcher item to the Atlas Backlog without implementing either capability.
- Resolved pre-existing README deployment conflict markers to the already-approved Founder’s Preview Pages URL.

### Accessibility
- Updated the approved monogram alternative text to identify Solaris Labs and kept the corporate name and descriptor as live text.
- Added Dark and Light contrast regression coverage for the corporate wordmark and descriptor.

### Governance
- Reused the existing approved Solaris monogram; no advisory logo, substitute mark, cropped guide image, methodology content, navigation, or dashboard behavior was changed.
- Dedicated approved Dark and Light Solaris Labs lockup files and packaged Poppins/Montserrat font files are not present in the repository and remain subject to Brand Review.

## [0.16.0] - 2026-07-12
### Added
- Added the GitHub Pages deployment workflow for the Solaris Nexus Founder’s Preview.
- Added automatic deployment from `main` and authorized manual deployment through GitHub Actions.

### Changed
- Documented the expected Founder’s Preview URL and controlled future deployment process.

### Governance
- The Pages artifact is restricted to `app/`; private engineering documentation, tests, governance files, and other repository-root content are not published.
- No application behavior, intelligence record, theme, navigation, or styling was changed.

## [0.15.0] - 2026-07-12
### Added
- Added the unified ECR-012 Standards & Learning workspace sections for standards, professional organizations, certifications, training and webinars, conferences and events, and publications and guidance.
- Added composable Organization, Content Type, Certification, Status, and Recommendation filters with accessible labels and 44px controls.
- Added Business Impact to the shared Intelligence Drawer and context-aware return labels for originating workspaces.

### Changed
- Renamed Standards Watch to Standards & Learning while preserving the `standards` route.
- Consolidated the separate Learning & Certification Watch into Standards & Learning, returning navigation to 14 unique workspaces.
- Expanded standards feed mapping to support governed standards, guidance, certification, training, webinar, conference, publication, exam, and course metadata.
- Updated the Atlas Backlog entry to ECR-012 Standards & Learning Workspace.

### Governance
- Preserved the single governed dataset and did not invent standards, certification, training, webinar, conference, publication, exam, course, or event updates.
- IAPP AIGP is represented as both part of the professional ecosystem and a tracked certification/learning pathway, without asserting a current update.

## [0.14.0] - 2026-07-12
### Added
- Added ECR-012 reusable Workspace Intelligence Feed components to Intelligence Center, Standards Watch, Regulatory Watch, Human Firewall™ Intelligence, and Learning & Certification Watch.
- Added Learning & Certification Watch as the fifteenth workspace with approved monitoring filters and Solaris learning-roadmap scope, including IAPP AIGP.
- Added contextual mapping tests covering relevant-record inclusion, irrelevant-record exclusion, verified-only presentation, shared drawer behavior, routes, and learning scope.

### Changed
- Extended normalized intelligence records to support optional governed `tags` and `relatedWorkspaces` arrays without changing the source dataset.
- Added the completed ECR-012 implementation to the Atlas Backlog workspace.

### Governance
- Reused the single governed intelligence dataset; no article or learning record was copied or invented.
- Learning & Certification Watch presents an explicit empty state because the current governed dataset contains no matching certification or training record.

## [0.13.0] - 2026-07-12
### Added
- Added ECR-011 **← Return to News Desk** at the top of the reusable Intelligence Drawer.
- Added regression coverage for accessible labeling, visible focus, touch-target sizing, filter preservation, and scroll restoration contracts.

### Changed
- Reused the existing drawer close and focus-restoration path while explicitly returning to the News Desk without navigation or reload.
- Preserved active News Desk filters, scroll position, theme state, and all existing close behaviors.

### Governance
- No intelligence content, methodology, workspace navigation, or interface layout outside the drawer was changed.

## [0.12.0] - 2026-07-12
### Added
- Added a governed-schema normalization boundary that accepts the `items` collection while preserving legacy `articles` support.
- Added array-category rendering in News Desk rows and the Intelligence Drawer.
- Added governed-record, schema-mapping, category-membership, verified-source, and placeholder-removal regression coverage.

### Changed
- Mapped `published`, `url`, `readTime`, and `recommendation` into the stable application fields used by the existing interface.
- Updated category filtering to match any assigned category while retaining legacy single-string support.
- Replaced demonstration labels and the four-record overview count with the approved governed-intelligence language and five-record count.

### Fixed
- Restored News Desk and Intelligence Drawer loading after the governed dataset introduced its approved schema.
- Prevented records explicitly marked unverified from enabling the original-source action.

### Governance
- Did not modify any governed intelligence record or invent additional content.

## [0.11.0] - 2026-07-12
### Added
- Completed Sprint 3 integration validation for every JSON-backed News Desk and Intelligence Drawer field.
- Added regression checks for safe new-tab source links and the disabled pending-verification state.

### Changed
- Clarified that News Desk rows, filters, drawer content, and source actions are populated from `app/data/intelligence.json` at runtime.
- Documented the governance boundary between runtime integration and the dataset's current demonstration classification.

### Governance
- Preserved all existing intelligence records without inventing content or source links.
- Retained `live: false`; the current reserved placeholder URL is not described as verified live intelligence.

## [0.10.0] - 2026-07-12
### Added
- Added the Sprint 3 external intelligence data architecture under `app/data/intelligence.json`.
- Added loader validation for required fields, array shapes, unique article IDs, boolean bookmark state, and HTTPS-only non-null source URLs.
- Added classified graceful handling for missing, malformed, empty, and invalid intelligence datasets.
- Added a dedicated Sprint 3 dataset integrity test covering JSON loading, unchanged records, unique IDs, HTTPS sources, News Desk rendering, and drawer binding.

### Changed
- Refactored `app/data.js` from an embedded intelligence store into the external JSON loader and validator while retaining synchronous workspace, overview, filter, and search configuration.
- Updated News Desk initialization to render validated records asynchronously and preserve the selected category during loading.
- Added an accessible intelligence loading/error state without changing successful News Desk or drawer presentation.
- Documented a local static-server workflow for consistent external JSON loading, with a direct-file request path retained where browser policy permits and selected before `fetch()` to avoid a recoverable console network error.

### Validation
- Confirmed the same four demonstration records and titles were preserved; no intelligence or methodology content was invented or changed.
- Confirmed all 14 workspaces, nine overview routes, themes, responsive behavior, filters, drawer controls, Settings, search interface, notes, bookmarks, and source-link contracts remain intact.

## [0.9.0] - 2026-07-11
### Added
- Added ECR-010 Executive Header & Navigation Refinement.
- Added an accessible semantic global search form with visible-label support, focus states, future-scope metadata, and non-destructive placeholder submission behavior.
- Added responsive global search presentation: full desktop bar, constrained tablet bar, and expandable mobile search with Escape/focus restoration.
- Added Notifications as the fourteenth Solaris Nexus workspace with an explicit non-functional foundation placeholder.

### Changed
- Removed Notifications and Settings icon actions from the global header.
- Kept Notifications and Settings as dedicated workspace navigation items while preserving every existing navigation item and route.
- Updated responsive, smoke, and manual validation contracts for global search and 14 workspaces.

### Validation
- Preserved Settings theme functionality and persistence, all nine overview destinations, responsive navigation, filters, drawer controls, notes, bookmarks, and source links.
- No search engine, indexing, search results, notification delivery, methodology, article content, or dashboard redesign was introduced.

## [0.8.0] - 2026-07-11
### Changed
- Implemented ECR-009 Executive Header Simplification for Solaris Nexus.
- Updated the product subtitle from **The Intelligence Platform** to **Intelligence Platform** in current product-facing identity locations.
- Removed Dark/Light controls from the global header while preserving existing theme selection and `localStorage` persistence exclusively under Settings → Appearance.
- Removed the `Internal — Solaris Use Only` development banner from the header.
- Moved the approved `solarisadvisoryai.com` reference from header metadata to the existing footer brand line.
- Increased spacing between the approved Solaris lockup, divider, and product title without altering the logo or wordmark.

### Added
- Added accessible Search, Notifications, and Settings icon actions to the right side of the global header.
- Added non-destructive live-region placeholder announcements for Search and Notifications.
- Connected the Settings header action to the existing Settings workspace route.

### Validation
- Preserved all 13 workspaces, nine overview routes, theme persistence, responsive navigation, filters, drawer controls, notes, bookmarks, and source links.
- No dashboard, methodology, article, navigation structure, or non-header layout behavior changed.

## [0.7.0] - 2026-07-11
### Added
- Added ECR-008 User Settings Foundation as the thirteenth Solaris Nexus workspace.
- Added an Appearance panel with Dark and Light controls that reuse the existing persisted theme architecture.
- Added non-interactive structural placeholders for future Accessibility, Dashboard, Intelligence, and Account settings.

### Changed
- Extended the existing workspace registry, desktop sidebar, and mobile workspace menu with Settings.
- Added a responsive settings layout designed to accept future approved setting panels without restructuring the workspace.
- Updated smoke, responsive, and manual checks for the new route and synchronized theme controls.

### Validation
- Preserved all existing workspace routes, overview destinations, theme persistence, filters, drawer controls, notes, bookmarks, source links, and responsive behavior.
- No future settings, account functionality, methodology content, backend, or external service was implemented.

## [0.6.0] - 2026-07-11
### Added
- Added ECR-007 as the dedicated Solaris Nexus Accessibility Standard under `docs/standards/ACCESSIBILITY.md`.
- Established WCAG 2.2 AA as the minimum engineering target across software, content, charts, tables, forms, and documents.
- Documented expectations for keyboard-only navigation, screen readers, focus order and indicators, contrast, responsive layouts, touch targets, semantic HTML, tables, charts, forms, PDFs, reduced motion, and both themes.

### Changed
- Updated repository documentation to identify accessibility as a beginning-to-end feature responsibility.
- Confirmed accessibility defects are treated as engineering defects rather than enhancement requests.
- Added `docs/standards/` to the repository map.

### Validation
- Documentation-only standards change; no application content, methodology, navigation, layout, theme, or behavior changed.

## [0.5.0] - 2026-07-11
### Added
- Added ECR-006 repository-wide Engineering Principles for all future Solaris Nexus development.
- Established Human-Centered Design, Accessibility by Design, High Touch / High Tech™, Governance Before Convenience, Quality Over Speed, Evidence Before Opinion, Transparency, Privacy and Security by Design, Modular Architecture, and Continuous Improvement as the core engineering values.
- Established WCAG 2.2 AA as the minimum accessibility engineering standard and defined accessibility issues as engineering defects.

### Changed
- Updated `AGENTS.md` so every coding task must begin by reading `ENGINEERING_PRINCIPLES.md` and `AGENTS.md` in full.
- Established that Engineering Principles take precedence over implementation convenience without overriding DHF decisions, approved requirements, governance authority, or Board approvals.
- Updated repository documentation and the repository map to identify the new mandatory governance document.

### Validation
- Documentation-only governance change; no application content, methodology, navigation, layout, theme, or behavior changed.

## [0.4.0] - 2026-07-11
### Added
- Added ECR-004 responsive behavior for large desktop, desktop/laptop, tablet, and mobile widths from 320px upward.
- Added an accessible off-canvas workspace menu below 768px with close-control, Escape, backdrop, selection-close, scroll-lock, focus containment, and focus-return behavior.
- Added labeled keyboard-focusable horizontal scroll regions around all eight existing data tables.
- Added the ECR-004 requirement record and automated responsive contract checks.

### Changed
- Added fluid header spacing and typography while preserving the approved Solaris lockup and asset proportions.
- Preserved the left sidebar at 768px and above; overview cards now resolve to three, two, or one columns according to available width.
- Increased critical navigation, theme, filter, table-action, drawer, bookmark, and source controls toward the practical 44px touch target.
- Expanded the Intelligence Drawer to full mobile width and refined phone spacing without changing drawer behavior.
- Extended reduced-motion handling to mobile navigation transitions.

### Validation
- Confirmed all 12 workspaces, nine overview routes, four demonstration articles, filters, drawer controls, notes, bookmarks, source links, and both theme contracts remain covered.
- Confirmed all core theme contrast checks continue to pass.
- No methodology, article content, workspace, route, or navigation structure was removed or renamed.

## [0.3.0] - 2026-07-11
### Added
- Added ECR-003 Dark / Light Theme Switching for Solaris Nexus.
- Added accessible Dark and Light header controls with icons, text, selected-state semantics, and visible focus treatment.
- Added first-use Dark default, invalid-value fallback, and browser-local persistence under `solaris-nexus-theme`.
- Added an ECR-003 requirement record and automated core WCAG contrast checks.

### Changed
- Refactored existing component colors into shared semantic design tokens for page, header, sidebar, cards, panels, tables, inputs, buttons, badges, charts, and the Intelligence Drawer.
- Added a Solaris-aligned light palette using Soft White/light neutrals, Deep Solaris Blue structure, and controlled Electric Blue, Magenta, and Violet accents.
- Adjusted tablet header wrapping to accommodate the theme control without changing navigation or workspace layout.

### Validation
- Confirmed core normal-text token pairs meet or exceed the WCAG AA 4.5:1 contrast target.
- Preserved all 12 workspaces, nine overview routes, News Desk filters, article links, drawer controls, notes, bookmarks, navigation, methodology, and content.

## [0.2.1] - 2026-07-11
### Changed
- Applied ADR-001 public product naming across product-facing UI and appropriate public repository language.
- The public product is now presented as **Solaris Nexus: The Intelligence Platform**.
- Preserved **Project Atlas** as the internal engineering codename throughout DHF, architecture, sprint, requirements, and engineering contexts.
- No functionality, navigation, methodology names, or structured behavior changed.

## [0.2.0] - 2026-07-11
### Added
- Added a reusable, accessible right-side Intelligence Drawer for News Desk articles.
- Added four clearly labeled structured demonstration article records with governance metadata, summaries, relationships, recommendations, evidence quality, notes, and bookmark state.
- Added session-only Chair Notes and Bookmark persistence.
- Added guarded original-source behavior with safe new-tab attributes and a pending-verification state.
- Added the Sprint 2 Intelligence Drawer requirement and expanded automated/manual validation coverage.

### Changed
- News Desk article rows are now keyboard-accessible drawer triggers while preserving existing titles, summaries, recommendations, and category filters.
- Corrected the overview News Desk count and removed unverified source-name attribution so it accurately describes the four demonstration records.

### Validation
- Existing 12 workspace routes, nine overview destinations, sidebar navigation, assets, and data-separation checks remain covered.
- No Solaris methodology content or live intelligence was added.

## [0.1.1] - 2026-07-11
### Changed
- Separated the prototype's HTML, CSS, JavaScript, and routing data into focused application files.
- Preserved the existing interface, workspace content, navigation, overview-card destinations, and news filtering.
- Corrected the Solaris symbol path to use the approved asset under `app/assets/`.
- Added documented automated and manual local smoke-test processes.

### Validation
- Added static checks for workspace routes, overview-card destinations, local assets, separated resources, and the approved website.
- No methodology content or prototype data was changed.

## [0.1.0] - 2026-07-11
### Added
- Codex-ready repository structure.
- Current clickable executive-overview prototype.
- AGENTS.md governance instructions.
- Solaris Skills Library.
- MVP requirements and acceptance criteria.
- Brand and DHF reference folders.

### Notes
- Existing dashboard data may include clearly labeled prototype values.
- No methodology changes were made during repository initialization.
