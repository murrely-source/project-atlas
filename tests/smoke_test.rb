#!/usr/bin/env ruby
# Static smoke checks for the Solaris Lucerna public-site entry point.

require "digest"

root = File.expand_path("..", __dir__)
app = File.join(root, "app")
html = File.read(File.join(app, "index.html"), encoding: "UTF-8")
css = File.read(File.join(app, "site.css"), encoding: "UTF-8")
script = File.read(File.join(app, "site.js"), encoding: "UTF-8")
config = File.read(File.join(app, "brand-config.js"), encoding: "UTF-8")
contact_config = File.read(File.join(app, "contact-config.js"), encoding: "UTF-8")
workflow = File.read(File.join(root, ".github", "workflows", "deploy-pages.yml"), encoding: "UTF-8")
failures = []

failures << "public entry point contains inline styles or scripts" if html.match?(/<style|<script(?![^>]*src=)/)
failures << "public metadata title is missing" unless html.include?("<title>Solaris Lucerna | Illuminating Responsible Intelligence</title>")
failures << "product-first meta description is missing" unless html.include?('name="description"') && html.include?("AI technology company building AI-powered products with responsible governance engineered into their foundation")
failures << "Open Graph text metadata is incomplete" unless %w[og:type og:site_name og:title og:description].all? { |property| html.include?(%[property="#{property}"]) }
failures << "Twitter text metadata is incomplete" unless html.include?('name="twitter:card"') && html.include?('name="twitter:title"') && html.include?('name="twitter:description"')
failures << "shared public assets are not loaded" unless html.include?('href="site.css?v=0.22.15"') && html.include?('src="brand-config.js?v=0.24.0"') && html.include?('src="contact-config.js"') && html.include?('src="site.js?v=0.24.1"')
favicon_references = [
  'rel="icon" href="favicon.ico" sizes="any"',
  'rel="icon" type="image/png" sizes="32x32" href="favicon-32x32.png"',
  'rel="icon" type="image/png" sizes="16x16" href="favicon-16x16.png"',
  'rel="apple-touch-icon" sizes="180x180" href="apple-touch-icon.png"'
]
failures << "approved Solaris Lucerna favicon references are incomplete" unless favicon_references.all? { |reference| html.include?(reference) }
failures << "approved Solaris Lucerna favicon files are incomplete" unless %w[favicon.ico favicon-16x16.png favicon-32x32.png apple-touch-icon.png].all? { |filename| File.file?(File.join(app, filename)) }
failures << "public interaction script is not cache-versioned" unless html.include?('src="site.js?v=0.24.1"')
failures << "public navigation configuration is not cache-versioned" unless html.include?('src="brand-config.js?v=0.24.0"')
failures << "public-site stylesheet is not cache-versioned" unless html.include?('href="site.css?v=0.22.15"')
failures << "centralized corporate identity is incomplete" unless config.include?('companyName: "Solaris Lucerna"') && config.include?('tagline: "Illuminating Responsible Intelligence"')
failures << "Solaris Horizons name is not centralized" unless config.include?('name: "Solaris Horizons"') && config.include?("Solaris Lucerna's first software platform, designed to help organizations govern their adoption and use of artificial intelligence")
failures << "retired Nexus name remains user-facing" if html.match?(/\bNexus\b/i)
failures << "legacy advisory name remains user-facing" if html.match?(/Solaris AI Risk|solarisadvisoryai/i)
failures << "homepage sections are incomplete" unless %w[home about perspective solutions lens contact].all? { |id| html.include?(%[id="#{id}"]) }
prototype_asset = "assets/solaris-horizons-governance-monitoring-concept.png"
prototype_heading = "A Preview of the Solaris Horizons Experience"
prototype_support = "A preview of the proposed Governance Monitoring experience in Solaris Horizons."
prototype_disclosure = "Design concept shown with simulated data. No live sources are connected."
prototype_alt = "Proposed Solaris Horizons Governance Monitoring dashboard with simulated delivery metrics and incident information."
prototype_expanded_alt = "Proposed Solaris Horizons Governance Monitoring dashboard with simulated delivery metrics and incident information."
prototype_dimensions = 'width="2048" height="1190"'
prototype_source = 'assets/solaris-horizons-governance-monitoring-concept.png'
failures << "approved Solaris Horizons Monitoring concept preview is incomplete" unless File.file?(File.join(app, prototype_asset)) && [prototype_heading, prototype_support, prototype_disclosure, prototype_alt, prototype_expanded_alt, prototype_dimensions, prototype_source].all? { |copy| html.include?(copy) }
failures << "approved Solaris Horizons Monitoring concept image hash changed" unless Digest::SHA256.file(File.join(app, prototype_asset)).hexdigest == "3bbc2ca97fed534a72a3604148470390c0d89f826ba13cd1af8538af8dd7a5b4"
failures << "Solaris Horizons Monitoring concept preview is not between Planned Capabilities and Current Status" unless html.index("Planned Capabilities") < html.index(prototype_heading) && html.index(prototype_heading) < html.index("Current Status")
failures << "Solaris Horizons Monitoring concept lightbox is incomplete" unless html.include?('id="lens-prototype-trigger"') && html.include?('aria-haspopup="dialog"') && html.include?('aria-label="View larger: Solaris Horizons Governance Monitoring design concept"') && html.include?('id="lens-prototype-dialog"') && html.include?('aria-label="Expanded Solaris Horizons Governance Monitoring design concept"') && html.include?('id="lens-prototype-close"') && script.include?("prototypeDialog.showModal()") && script.include?('event.target === prototypeDialog') && script.include?('prototypeTrigger.focus({ preventScroll: true })')
failures << "removed Resources surface remains" if html.match?(/id="resources"|Resources &amp; Publications|resource-(?:grid|card|type)|status-label/i) || config.match?(/label: "Resources"|href: "#resources"/) || css.match?(/\.resources-section|\.resource-(?:grid|card|type)|\.status-label/)
failures << "educational narrative does not precede Solutions" unless html.index('id="perspective"') < html.index('id="solutions"')
approved_about_copy = [
  "AI technology built for responsible intelligence.",
  "Solaris Lucerna is an AI technology company building AI-powered products designed to extend human capability. Its products are developed with accountability, oversight, transparency, security, and responsible data practices engineered into their foundation.",
  "For Solaris Lucerna, responsible intelligence means technology that supports human judgment while keeping the decisions surrounding AI visible, understandable, and open to appropriate challenge. Capability advances together with the structures needed to govern how that capability is used.",
  "Responsible governance is therefore part of the product-development lifecycle—from initial design and deployment through monitoring, improvement, and eventual retirement. This approach helps technology remain aligned with the people, organizations, and responsibilities it serves.",
  "Solaris Horizons is the first expression of that philosophy. Currently in development, Solaris Horizons is designed to make responsible AI governance more visible, operational, understandable, and actionable without replacing the human judgment on which accountable decisions depend."
]
failures << "approved About positioning copy is incomplete or altered" unless approved_about_copy.all? { |copy| html.include?(copy) }
failures << "About section label changed" unless html.include?('<p class="eyebrow">What Solaris Lucerna Does</p>')
failures << "public site retains consultancy positioning" if html.match?(/\badvis(?:ory|or|ors)\b|consult(?:ing|ant|ancy)|\bengagements?\b/i) || config.match?(/\badvis(?:ory|or|ors)\b|consult(?:ing|ant|ancy)|\bengagements?\b/i)
failures << "AI technology company positioning is incomplete" unless html.include?("Solaris Lucerna is an AI technology company") && html.include?("building AI-powered products")
failures << "LENS is not positioned as Solaris Lucerna's first product" unless html.include?("Solaris Lucerna's first software platform") && html.include?("Solaris Horizons is the first expression of that philosophy")
approved_longer_view_copy = [
  "Artificial intelligence is the next chapter in a much longer human story.",
  "People have always created tools that extend memory, communication, calculation, and reach. AI continues that history of expanding human capability.",
  "Humanity finally built machines capable of learning patterns from enormous stores of human knowledge—and then had to learn how to govern what it had created.",
  "That responsibility begins with making the decisions surrounding AI visible, accountable, and aligned with the responsibilities of the organizations that make them. Governance creates the conditions for informed progress—not fear, and not unchecked adoption."
]
failures << "approved A Longer View narrative is incomplete or altered" unless approved_longer_view_copy.all? { |copy| html.include?(copy) }
failures << "A Longer View narrative hierarchy is incomplete" unless html.include?('<p class="perspective-hinge">Humanity finally built') && css.include?(".perspective-hinge")
approved_solutions_html_copy = [
  '<p class="eyebrow">Solutions</p>',
  "Technology built with responsibility at its foundation.",
  "Solaris Lucerna builds AI-powered technology designed to keep accountability, oversight, security and responsible data practices part of how it works. Solaris Horizons, our first platform, is in development."
]
approved_solutions_narrative_copy = [
  "We approach artificial intelligence not simply as a capability to deploy, but as technology that must function responsibly within the human systems it serves.",
  "That means asking more than what AI can do.",
  "We consider how people remain informed and accountable, how decisions can be understood and challenged, how information is protected, how risk is identified and monitored, and how systems continue to earn trust as they evolve.",
  "Responsible intelligence by design",
  "Governance is not an addition to our products. It is part of their foundation.",
  "From initial design through deployment, monitoring, improvement, and eventual retirement, Solaris Lucerna products are developed around a simple principle:",
  "Capability and responsibility should advance together.",
  "Our first expression of that principle is Solaris Horizons."
]
failures << "approved Solutions heading copy is incomplete or altered" unless approved_solutions_html_copy.all? { |copy| html.include?(copy) }
failures << "approved Solutions narrative is incomplete or altered" unless approved_solutions_narrative_copy.all? { |copy| html.include?(copy) }
solutions_section = html[/<section class="section" id="solutions".*?<\/section>/m].to_s
failures << "Solutions retains retired advisory or service positioning" if solutions_section.match?(/advisory|consulting|service/i)
failures << "obsolete numbered Solutions cards remain" if html.include?('id="solution-cards"') || config.include?("solutions: Object.freeze") || script.include?("renderSolutions") || css.match?(/\.solution-(grid|card)|\.card-number/)
failures << "Solutions narrative hierarchy is incomplete" unless html.include?('class="solutions-narrative"') && html.include?('class="solutions-question"') && html.include?('<h3>Responsible intelligence by design</h3>') && html.include?('class="solutions-principle-statement"')
hero_section = html[/<section class="hero section".*?<\/section>/m].to_s
failures << "removed Hero CTA remains" if hero_section.match?(/<a\b|data-product-cta|Explore Our Solutions|Discover LENS/)
failures << "empty Hero action wrapper remains" if hero_section.match?(/hero-support|button-group/)
failures << "obsolete product branding remains in public content" if [html, config].any? { |value| value.match?(/\bLENS\b|Lucerna Executive Navigation System/) }
failures << "LENS identity hierarchy is incomplete" unless html.match?(%r{<h2 id="lens-title"><span data-product-name>Solaris Horizons</span></h2>\s*<p class="product-expansion">In Development</p>})
horizons_question = "Who approved that use of AI?"
horizons_question_copy = "People across a business are putting AI to work, and it isn't always clear who reviewed it, why it was approved or what conditions came with it. Solaris Horizons is being built to give midsize businesses that already use AI, including those in insurance and legal services, one place to review each use and record the decision. Smaller companies that face the same decisions may be a fit too."
failures << "approved Solaris Horizons accountability question is missing or misplaced" unless html.match?(%r{<p class="product-expansion">In Development</p>\s*<h3>#{Regexp.escape(horizons_question)}</h3>\s*<p>#{Regexp.escape(horizons_question_copy)}</p>})
horizons_copy_section = html[/<div class="lens-copy">.*?<\/div>/m].to_s
failures << "Solaris Horizons accountability question is outside the product explanation" unless horizons_copy_section.include?(horizons_question) && horizons_copy_section.include?(horizons_question_copy)
failures << "old Solutions introduction remains" if html.include?("Solaris Lucerna develops AI-powered technology designed to extend human capability")
failures << "LENS is not presented as the first software platform" unless html.include?("is Solaris Lucerna's first software platform, designed to help organizations govern their adoption and use of artificial intelligence") && !html.include?("Solaris <span data-product-name></span>")
failures << "LENS development status is unclear" unless html.include?("In Development") && html.include?("The initial Solaris Horizons proof of concept is complete. The product remains in active development.")
customer_value = "Solaris Horizons respects the knowledge people already possess while helping them deepen their understanding, strengthen their judgment and become more capable in the practice of responsible AI governance."
approved_copy_sequence = ["Rather than replacing human judgment", customer_value, "Its development follows a human-first philosophy:", "Technology is never the hero. Humanity is."]
copy_positions = approved_copy_sequence.map { |copy| html.index(copy) }
failures << "approved customer-value and human-first copy is missing or out of order" unless copy_positions.all? && copy_positions == copy_positions.sort
failures << "preview disclosure is not visible immediately below the trigger" unless html.match?(%r{</button>\s*<figcaption id="governance-preview-caption">#{Regexp.escape(prototype_disclosure)}</figcaption>}) && html.scan('aria-describedby="governance-preview-caption"').size == 2
failures << "public descriptions do not identify the product as in development" unless html.scan("Its first software platform, Solaris Horizons, is in development.").size == 3
lens_copy = html[/<div class="lens-copy">.*?<\/div>/m].to_s
failures << "temporarily hidden LENS login remains in the product explanation" if lens_copy.match?(/LENS Login|lens\.solarislucerna\.ai/)
failures << "temporarily hidden LENS login remains in the primary navigation" if config.include?('href: "https://lens.solarislucerna.ai/')
failures << "LENS capability sequence note spacing is missing" unless html.include?('class="capability-sequence-note"') && css.include?(".capability-panel > .capability-sequence-note { margin-top: 1.4rem; }")
failures << "approved LENS section hierarchy is incomplete" unless html.index('class="lens-copy"') < html.index('class="capability-panel"') && html.index('class="capability-panel"') < html.index('class="lens-supporting-content"')
failures << "planned capabilities do not use the approved balanced desktop layout" unless css.include?("grid-template-columns: repeat(3, minmax(0, 1fr));") && css.include?(".capability-panel li:nth-child(3n + 1)") && css.include?(".capability-panel li:nth-child(3n)") && css.include?(".lens-supporting-content { display: grid;")
failures << "planned capability column dividers do not preserve equal rendered spacing around the row divider" unless css.include?("--capability-divider-gap: .75rem;") && css.include?("--capability-row-offset: 1rem;") && css.include?(".capability-panel li:not(:nth-child(3n))::after") && css.include?(".capability-panel li:nth-child(-n + 3)::after { bottom: calc(var(--capability-divider-gap) - var(--capability-row-offset)); }") && css.include?(".capability-panel li:nth-child(n + 4)::after { top: var(--capability-divider-gap); }")

expected_lens_capabilities = [
  "Intelligence: Planned to organize developments in AI, governance, regulation and standards for review, helping leaders identify information relevant to oversight.",
  "Diagnostic: Being designed to assess organizational AI governance strengths and gaps. Its scope does not include individual model performance testing or technical vulnerability scanning.",
  "Governance: A planned workspace for organizing governance activities, responsibilities and decisions about organizational AI use.",
  "Knowledge: A planned environment for organizing information and evidence that support AI governance.",
  "Ask Grian: A planned assistance capability to help users work with relevant information across Solaris Horizons, subject to human judgment and appropriate governance boundaries.",
  "Tasks: A planned workspace for tracking assigned governance work, due dates and progress, with human oversight of completion and verification."
]
failures << "planned LENS capabilities are incomplete" unless expected_lens_capabilities.all? { |capability| config.include?(capability) }
failures << "neutral company contact language is missing" unless html.include?("Contact Solaris Lucerna with questions about the company, its technology, or Solaris Horizons.")
failures << "production contact form is incomplete" unless html.include?('<form class="contact-form" id="contact-form" novalidate>') && %w[fullName company email phone subject message].all? { |name| html.include?(%[name="#{name}"]) }
failures << "contact endpoint is not centralized" unless contact_config.scan(/https:\/\/script\.google\.com\/macros\/s\/[A-Za-z0-9_-]+\/exec/).length == 1 && !html.include?("AKfycbw30") && !script.include?("AKfycbw30")
failures << "Turnstile frontend configuration is incomplete" unless contact_config.include?('turnstileSiteKey: "0x4AAAAAAD5JTPEstTe-ZHcG"') && html.include?("https://challenges.cloudflare.com/turnstile/v0/api.js") && script.include?("window.turnstile.render")
failures << "contact request does not use preflight-safe JSON transport" unless script.include?('"Content-Type": "text/plain;charset=UTF-8"') && script.include?("body: JSON.stringify(payload)") && script.include?('redirect: "follow"')
contact_validation = script[/function validateContactForm\(\) \{.*?\n  \}/m].to_s
contact_field_error = script[/function setContactFieldError\(field, message\) \{.*?\n  \}/m].to_s
failures << "contact validation includes inputs injected by Turnstile" unless contact_validation.include?('contactForm.querySelectorAll(".form-field input, .form-field textarea")') && html.match?(/<div class="turnstile-field">\s*<p[^>]*>.*?<\/p>\s*<div id="contact-turnstile"/m)
failures << "contact validation throws when a field has no error element" unless contact_field_error.match?(/if \(!error\) \{\s*return;\s*\}.*error\.textContent = message;/m)
failures << "contact submit listener is not registered" unless script.include?('function initializeContactForm()') && script.include?('contactForm.addEventListener("submit", async (event) =>') && script.include?("initializeContactForm();")
failures << "Turnstile initialization is not connected" unless script.include?("window.onSolarisTurnstileReady = initializeContactTurnstile") && script.match?(/if \(window\.turnstile\) \{\s*initializeContactTurnstile\(\);\s*\}/)
failures << "configured contact endpoint is not used" unless script.include?("fetch(contactConfig.endpointUrl")
failures << "contact Sending state is not entered and restored" unless script.include?("setContactSubmitting(true)") && script.match?(/finally \{\s*setContactSubmitting\(false\);\s*\}/)
failures << "connectivity probe could be mistaken for delivery" unless script.include?('result.status !== "success"') && !script.include?('result.status === "ok"')
failures << "contact success message is incorrect" unless html.include?("Thank you. Your message has been received.") && !html.include?("We'll be in touch shortly.")
failures << "temporary connectivity page is exposed in production navigation" if html.include?("contact-connectivity-test.html") || config.include?("contact-connectivity-test.html")
failures << "private contact values are exposed in public files" if [html, script, config, contact_config].any? { |content| content.match?(/TURNSTILE_SECRET_KEY|CONTACT_RECIPIENT|CONTACT_CC/) }
footer = html[/<footer class="site-footer">(.*?)<\/footer>/m, 1].to_s
failures << "footer branding remains duplicated" if footer.match?(/data-company-name|data-company-tagline|footer-brand/)
failures << "footer navigation remains duplicated" if footer.match?(/<nav|data-primary-navigation|Home|Solutions|LENS|Resources|About|Contact/)
failures << "simplified footer statement is incomplete" unless footer.include?("© 2026 Solaris Lucerna.") && footer.include?("Responsible intelligence supports—and does not replace—professional judgment.")
failures << "footer divider or centered layout is missing" unless css.match?(/\.site-footer \{[^}]*border-top: 1px solid var\(--border\);/) && css.match?(/\.footer-content \{[^}]*align-items: center;[^}]*justify-content: center;/) && css.match?(/\.site-footer p \{[^}]*text-align: center;/)
hero_asset = File.join(app, "assets", "brand", "hero-sunrise.png")
failures << "approved hero artwork is missing" unless File.file?(hero_asset) && css.include?('url("assets/brand/hero-sunrise.png")')
failures << "temporary hero placeholder remains" if html.match?(/Production asset pending|data-required-asset|art-placement/)
failures << "hero artwork remains a framed image component" if html.include?("hero-art-placeholder") || html.include?('src="assets/brand/hero-sunrise.png"') || css.include?(".hero-art-placeholder")
failures << "hero background does not match the artwork's deep navy edge" unless css.include?("background-color: #000310;")
hero_rule = css[/\.hero \{([^}]*)\}/, 1].to_s
failures << "hero artwork is modified by a dimming treatment" if hero_rule.match?(/linear-gradient|opacity|filter|background-blend-mode/) || css.include?(".hero::before")
failures << "Poppins and Montserrat design families are missing" unless css.include?('--font-heading: Poppins') && css.include?('--font-body: Montserrat')
failures << "WCAG focus treatment is missing" unless css.include?(":focus-visible") && html.include?("Skip to main content")
failures << "reduced-motion treatment is missing" unless css.include?("prefers-reduced-motion: reduce")
failures << "legacy Nexus preview was deleted" unless File.file?(File.join(app, "nexus-preview.html")) && File.file?(File.join(app, "data", "intelligence.json"))
failures << "GitHub Pages no longer publishes only app/" unless workflow.include?("path: ./app")

%w[site.css brand-config.js contact-config.js site.js].each do |path|
  failures << "missing public asset: #{path}" unless File.file?(File.join(app, path))
end

unless failures.empty?
  failures.each { |failure| warn "FAIL: #{failure}" }
  exit 1
end

puts "PASS: Solaris Lucerna public-site smoke checks"
puts "  centralized identity, homepage sections, metadata, asset governance, and legacy preservation validated"
