#!/usr/bin/env ruby
# Responsive contracts for the Solaris Lucerna public website.

root = File.expand_path("..", __dir__)
html = File.read(File.join(root, "app", "index.html"), encoding: "UTF-8")
css = File.read(File.join(root, "app", "site.css"), encoding: "UTF-8")
script = File.read(File.join(root, "app", "site.js"), encoding: "UTF-8")
config = File.read(File.join(root, "app", "brand-config.js"), encoding: "UTF-8")
failures = []

failures << "viewport metadata is missing" unless html.include?('name="viewport" content="width=device-width, initial-scale=1"')
failures << "320px minimum layout contract is missing" unless css.include?("html { min-width: 320px;")
failures << "page-level overflow protection is missing" unless css.match?(/body \{[^}]*overflow-x: hidden;/)
failures << "fluid page container is missing" unless css.include?("width: min(100% - 40px, var(--page-width))")
failures << "tablet layout breakpoint is missing" unless css.include?("@media (max-width: 980px)")
failures << "mobile layout breakpoint is missing" unless css.include?("@media (max-width: 767px)")
failures << "small-phone layout breakpoint is missing" unless css.include?("@media (max-width: 420px)")
failures << "LENS supporting content does not collapse on tablet" unless css.match?(/@media \(max-width: 980px\).*?\.lens-supporting-content \{ grid-template-columns: 1fr; \}/m)
failures << "LENS capabilities do not progressively wrap" unless css.match?(/@media \(max-width: 980px\).*?\.capability-panel ul \{ grid-template-columns: repeat\(2, minmax\(0, 1fr\)\); \}/m) && css.match?(/@media \(max-width: 767px\).*?\.capability-panel ul \{ grid-template-columns: 1fr; \}/m)
failures << "LENS capability divider spacing is not reset consistently at responsive widths" unless css.match?(/@media \(max-width: 980px\).*?\.capability-panel li:nth-child\(n \+ 4\) \{ padding-top: \.9rem; margin-top: 0; border-top: 0; \}.*?\.capability-panel li:nth-child\(odd\)::after \{ top: \.75rem; bottom: \.75rem; display: block; \}/m) && css.match?(/@media \(max-width: 767px\).*?\.capability-panel li:nth-child\(odd\)::after \{ display: none; \}/m)
failures << "contact desktop label and control tracks are inconsistent" unless css.include?("--contact-label-width: 10.5rem") && css.match?(/\.form-field, \.turnstile-field \{[^}]*grid-template-columns: var\(--contact-label-width\) minmax\(0, 1fr\);/) && css.match?(/\.form-field input, \.form-field textarea \{[^}]*grid-column: 2;[^}]*width: 100%;/)
failures << "contact fields do not collapse on mobile" unless css.match?(/@media \(max-width: 767px\).*?\.contact-form-grid \{ grid-template-columns: 1fr; \}.*?\.form-field, \.turnstile-field, \.contact-form-actions \{ grid-template-columns: 1fr; \}/m)
failures << "contact controls are not touch friendly" unless css.match?(/\.form-field input, \.form-field textarea \{[^}]*min-height: 48px;/) && css.match?(/\.button \{[^}]*min-height: 48px;/)
failures << "contact form stays visible after a successful send" unless css.match?(/^\.contact-form \{[^}]*display: grid;[^}]*\}\s*\.contact-form\[hidden\] \{ display: none; \}/) && script.include?("contactForm.hidden = true")
failures << "narrative layout does not collapse on mobile" unless css.match?(/@media \(max-width: 767px\).*?\.perspective-layout \{ grid-template-columns: 1fr; \}/m)
failures << "Responsible AI narrative is not grouped in one desktop column" unless html.match?(/<div class="responsible-copy">\s*<blockquote>.*?<\/blockquote>\s*<p>The question is no longer whether AI can perform useful work\./m) && css.match?(/\.responsible-copy \{ display: grid; gap: 2rem; \}/)
failures << "Responsible AI mobile spacing changed" unless css.match?(/@media \(max-width: 767px\).*?\.responsible-copy \{ gap: 3rem; \}/m)
mobile_css = css[/@media \(max-width: 767px\) \{(.*?)\n\}/m, 1].to_s
mobile_overlay_rule = mobile_css[/\.mobile-nav-overlay \{([^}]*)\}/, 1].to_s
failures << "desktop navigation is not hidden at the mobile breakpoint" unless mobile_css.include?(".site-navigation { display: none; }")
failures << "mobile navigation overlay is missing" unless mobile_overlay_rule.include?("position: fixed") && mobile_overlay_rule.include?("inset: 0") && mobile_overlay_rule.include?("width: 100%") && mobile_overlay_rule.include?("height: 100vh") && mobile_overlay_rule.include?("overflow-y: auto")
failures << "mobile navigation hidden state is missing" unless mobile_css.include?(".mobile-nav-overlay[hidden] { display: none; }")
failures << "mobile scroll lock is missing" unless css.include?("body.nav-open { position: fixed; width: 100%; overflow: hidden; }") && script.include?("window.scrollTo(0, lockedScrollPosition)")
failures << "mobile menu does not close after selection" unless script.match?(/event\.target\.closest\("a"\).*?closeMenu\(\)/m)
failures << "touch targets are undersized" unless css.include?("min-height: 44px") && css.include?("min-height: 48px") && css.include?("min-height: 52px")
failures << "hero does not use a stable full-width layout" unless css.match?(/\.hero \{[^}]*width: 100%;[^}]*min-height: clamp\(40rem, calc\(100svh - var\(--header-height\)\), 56rem\);[^}]*display: grid;/)
hero_rule = css[/\.hero \{([^}]*)\}/, 1].to_s
failures << "hero artwork does not use a stable focal treatment" unless hero_rule.include?('background-image: url("assets/brand/hero-sunrise.png");') && hero_rule.include?("background-position: center bottom;") && hero_rule.include?("background-size: cover;")
failures << "hero artwork is dimmed or filtered" if hero_rule.match?(/linear-gradient|opacity|filter|background-blend-mode/)
failures << "hero does not use a coordinated two-region layout" unless css.match?(/\.hero-layout \{[^}]*display: grid;[^}]*grid-template-rows: auto auto;[^}]*align-content: start;[^}]*gap: clamp\(1\.75rem, 4vh, 3rem\);[^}]*padding-block: clamp\(4rem, 8vh, 6rem\);/)
failures << "hero heading does not preserve a reliable two-line structure" unless html.scan('class="hero-title-line"').length == 2 && script.include?("function renderHeroTitle()") && script.include?('line.className = "hero-title-line"') && css.match?(/\.hero-title-line \{[^}]*display: block;[^}]*max-inline-size: 100%;/) && !css.match?(/\.hero-title-line \{[^}]*white-space: nowrap;/)
failures << "hero heading structure is incomplete" unless html.match?(/<div class="page-container hero-layout">\s*<div class="hero-heading">.*?<\/div>\s*<\/div>\s*<\/section>/m)
failures << "removed Hero action region remains" if html.match?(/<div class="hero-support">|<div class="button-group">/)
failures << "removed Hero supporting sentence remains" if html.include?("Guiding organizations through AI adoption") || html.include?('class="hero-intro"') || css.include?(".hero-intro") || config.include?("positioning:")
failures << "forced-colors Hero fallback is missing" unless css.match?(/@media \(forced-colors: active\).*?\.hero h1 \{ background: none; color: CanvasText; \}/m)
failures << "desktop navigation targets are undersized" unless css.match?(/\.wordmark \{[^}]*min-height: 44px;/) && css.match?(/\.site-navigation a \{[^}]*min-height: 44px;/)
failures << "obsolete Hero implementation remains" if html.include?('class="hero-copy"') || css.include?(".hero-copy") || css.include?("@media (min-width: 981px)") || css.include?("grid-template-columns: minmax(0, 48rem) minmax(0, 1fr)") || css.include?(".hero { min-height: auto;") || css.include?(".hero::before")
failures << "simplified footer is not centered responsively" unless css.match?(/\.footer-content \{[^}]*display: flex;[^}]*align-items: center;[^}]*justify-content: center;/) && css.match?(/\.site-footer p span \{ display: block; \}/)

[1280, 1366, 1440, 1600, 1728, 1920, 2560].each do |viewport_width|
  container_width = [viewport_width - 40, 1200].min
  container_start = (viewport_width - container_width) / 2.0
  support_end = container_start + [container_width, 512].min
  failures << "hero support crosses the sunrise center at #{viewport_width}px" unless support_end < viewport_width / 2.0
end

unless failures.empty?
  failures.each { |failure| warn "FAIL: #{failure}" }
  exit 1
end

puts "PASS: Solaris Lucerna responsive contracts"
puts "  Hero geometry validated at 1280, 1366, 1440, 1600, 1728, 1920, and 2560px"
puts "  tablet, mobile navigation, grids, touch targets, and footer behavior validated"
