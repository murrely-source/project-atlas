# Solaris Lucerna V2 Manual Smoke Test

Run after each public-site UI change.

## Public entry point

- [ ] `app/index.html` opens without a blank page or console errors.
- [ ] The page title and description identify Solaris Lucerna as an AI technology company building AI-powered products responsibly.
- [ ] No user-facing Solaris Nexus, Project Atlas, advisory-name, or legacy website references appear.
- [ ] The wordmark reads **SOLARIS LUCERNA** and the tagline reads **Illuminating Responsible Intelligence**.
- [ ] The primary navigation contains Home, Solutions, Solaris Horizons, About, and Contact in that order; the existing `#lens` link still works.
- [ ] Navigation links move to the correct homepage sections without reloading.
- [ ] Every navigation destination aligns beneath the sticky header with the same visual offset; moving through the navigation in order always moves through the page in the same order.
- [ ] The hero contains only the Solaris Lucerna identity and approved tagline, without a supporting sentence or call-to-action buttons over the artwork.
- [ ] Neither **Explore Our Solutions** nor **Discover LENS** appears in the Hero; visitors continue through the page narrative instead of jumping from the Hero.
- [ ] No public copy presents Solaris Lucerna as an advisory practice, consultancy, professional-services business, or provider of executive guidance.
- [ ] The approved `hero-sunrise.png` artwork spans the full viewport as a seamless hero background without side gutters, distortion, dimming, overlays, filters, or placeholder content.
- [ ] Solutions renders the approved product-first copy as one continuous narrative hierarchy without numbered cards, consulting, advisory, service, future-product, pricing, or unsupported capability claims.
- [ ] Solaris Horizons is presented as Solaris Lucerna's first software platform, complementing rather than replacing human judgment.
- [ ] Solaris Horizons is marked **In Development**. Current Status says the initial proof of concept is complete and the product remains in active development.
- [ ] The proposed Governance Monitoring image shows the simulated-data disclosure. The visible caption repeats it, image alt text describes the proposed dashboard, and View larger opens and closes by keyboard and restores focus.
- [ ] No **LENS Login** control or `lens.solarislucerna.ai` destination appears in the public LENS section or either primary navigation.
- [ ] Anonymous access to the LENS domain reaches the founder login without exposing protected LENS content; successful sign-in, sign-out, and session expiry preserve the existing application boundary.
- [ ] The Planned Capabilities sequence note has additional breathing room beneath the final capability divider without changing the panel layout.
- [ ] No Resources navigation item, section, placeholder, or broken `#resources` anchor remains.
- [ ] About identifies Solaris Lucerna as an AI technology company and introduces Solaris Horizons as the first expression of its philosophy without duplicating feature detail.
- [ ] Contact invites neutral company, technology, or Solaris Horizons questions without offering advisory support, consulting engagements, demos, trials, pricing, or release dates.
- [ ] The Contact section contains labelled Full Name, Company, Email Address, Phone Number, Subject, and Message fields; only Phone Number is optional.
- [ ] Required and malformed-email errors appear inline and in the focusable error summary without clearing entered values.
- [ ] Cloudflare Turnstile renders on an approved hostname, expires and resets safely, and prevents submission without a valid token.
- [ ] During submission, the button is disabled, reads **Sending...**, and duplicate submission is prevented.
- [ ] Only an explicit production acceptance response shows **Thank you. Your message has been received.** and clears the form.
- [ ] Network, CORS, HTTP, malformed-response, and rejected-submission failures retain the form and display the friendly retry message without technical details.
- [ ] The temporary `contact-connectivity-test.html` page is not linked from the public page or either navigation.
- [ ] The footer contains only the centered two-line copyright statement beneath the existing divider; no duplicate brand lockup or navigation appears.

## Accessibility and interaction

- [ ] Skip link becomes visible on focus and moves to the main content.
- [ ] Use Tab, Shift+Tab, Enter, Space, Escape, and arrow keys where the control pattern supports them; every interactive element is reachable and operable with a visible focus indicator, and no keyboard trap occurs.
- [ ] Heading order is logical and there is one primary `h1`.
- [ ] The mobile menu opens, makes background content unavailable, contains focus, closes by close button, Escape, backdrop, and navigation selection, and returns focus appropriately.
- [ ] Status labels and capability markers do not rely on color alone.
- [ ] At 100%, 125%, 150%, 200%, and 400% zoom, content remains available without overlap, clipping, disappearing focus, or unreachable controls.
- [ ] At the 320 CSS-pixel equivalent, portrait orientation, and landscape orientation, content reflows without page-level horizontal scrolling.
- [ ] User text spacing of 1.5× line height, 2× paragraph spacing, 0.12em letter spacing, and 0.16em word spacing does not clip, overlap, or hide content.
- [ ] Forced Colors mode displays the Hero heading, buttons, links, controls, and focus indicators.
- [ ] A representative screen reader announces the landmarks, heading hierarchy, navigation names and states, mobile dialog, and controls without redundant Hero-artwork output.
- [ ] Reduced-motion preference removes nonessential transitions.

## Responsive and visual review

- [ ] Review at 320px, 375px, 390px, 414px, 768px, 820px, 1024px, 1280px, 1366px, 1440px, 1600px, 1728px, 1920px, and 2560px.
- [ ] Continuously resize between the listed widths and confirm there is no clipping, overlap, disappearing content, unreadable content, or unexpected layout shift.
- [ ] Repeat the public-site review in the latest stable Chrome, Firefox, Safari, and Edge.
- [ ] Observe initial rendering and continuous resizing for avoidable layout shift, delayed content movement, excessive repainting, or unresponsive interaction.
- [ ] At 1280px, 1440px, 1600px, 1728px, and 1920px, `SOLARIS LUCERNA` remains two lines, the final `A` is fully visible, and no horizontal scrollbar appears.
- [ ] At 1280px, 1366px, 1440px, 1600px, 1728px, 1920px, and 2560px, the supporting paragraph and both calls to action remain readable, grouped, fully visible, and clear of the hero boundary.
- [ ] Measure actual rendered foreground and raster-background pixels beneath the Hero text at every required width; normal text is at least 4.5:1 and large text is at least 3:1. Do not substitute token contrast or average image sampling.
- [ ] The hero, solutions, LENS panel, responsible-AI section, About, CTA, and footer reflow without page-level horizontal scrolling.
- [ ] The Dark Edition remains the primary website experience.
- [ ] No logo, wordmark, or text is stretched, clipped, or too small to read.
- [ ] Poppins and Montserrat render where available; fallback typography remains usable when they are not installed.

## Preserved legacy application

- [ ] `app/nexus-preview.html` remains available for governed internal review.
- [ ] The five governed intelligence records still load through the legacy preview when served over HTTP.
- [ ] The legacy drawer, safe source links, Chair Notes, bookmarks, filters, and responsive behavior remain intact.
