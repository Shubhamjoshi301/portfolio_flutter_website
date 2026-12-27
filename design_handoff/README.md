# Portfolio redesign: handoff for implementation

Goal: reimplement the UI of this Flutter web portfolio (`lib/`) to match the approved redesign.
Reference pages (open in a browser, they are the visual source of truth):

- `reference/desktop.html` : desktop layout, designed at 1440px wide
- `reference/mobile.html` : phone layout, designed at 390px wide (includes the working menu overlay)

Both are plain HTML/CSS with inline styles, so exact sizes, colours and spacing can be read straight from the markup.
Design canvas (read-only for reference): https://claude.ai/artifact/XjKuuy4kG3uyC6cmvXMZ85

Do not change app behaviour that is not listed here. Keep `google_fonts`, `url_launcher` and `scrollable_positioned_list`.

## 1. Look and feel

Dark editorial page, one accent colour, generous spacing, no animation-heavy widgets.

| Token | Value | Use |
|---|---|---|
| bg | `#0E0E0D` | page background |
| surface | `#171715` | cards, image slots |
| line | `#2A2A27` | dividers, card borders |
| text | `#F4F2EC` | headings, body on dark |
| muted | `#A9A79F` | secondary text (contrast about 8:1 on bg) |
| accent | `#FF6A5A` | kicker labels, primary button, links |
| on-accent | `#0E0E0D` | text on the accent button |
| outline | `#4A4A45` | outlined buttons, tag borders |
| chip border | `#3A3A36` | skill chips |
| tag fill | `#22221F` | small stack tags |

Fonts (via `google_fonts`, already a dependency):
- Display: **Space Grotesk** 500/600, letter-spacing about -2% to -3.5% on large sizes
- Body: **Inter** 400/500/600
- Labels and section numbers: a monospace (Menlo/`GoogleFonts.jetBrainsMono` or any mono), 11 to 13px, uppercase labels with letter-spacing about 0.06 to 0.08em

Radii: cards 20, image slots 16 (12 inside cards), buttons and chips fully round (999).
Minimum body text 15px, minimum tap target 44px high.

The old app has a light/dark toggle. The approved design is dark only. Remove the toggle and the light theme unless told otherwise.

## 2. Breakpoints

Reuse the shared breakpoints already in `lib/shared/widgets/responsive_layout_builder.dart` (`AppLayout`: phone < 600, tablet < 1024, desktop >= 1024). Do not add a new breakpoint system.
- **phone** (< 600): the phone layout, 20px side padding
- **tablet and desktop** (>= 600): the desktop layout, content centered with `max-width: 1120` and 48px side padding. It is fluid, so it just narrows on tablets. Check 600 to 1100px for overflow (the hero and the 3-column project grid must still fit; if the project grid is cramped below about 900px, drop it to 1 column there).

Sizes below are given as `desktop / phone`. Content never scales with `MediaQuery` width fractions (the old code used `width * 0.015`, which made text tiny on tablets). Use fixed sizes per layout. For widths between 600 and 1120 the content simply fills the width minus padding.

## 3. Page structure (single scrolling page, sections in this order)

1. Top bar (not fixed in the mockup; may be made sticky if easy)
2. Hero `#top`
3. About `#about`
4. Skills `#skills`
5. Projects `#projects`
6. Contact `#contact`
7. Footer

Every section is separated by a 1px `line` border on top. Section vertical padding: **112 / 72**. No section uses viewport-height minimums. The menu/nav scrolls to a section (keep `ItemScrollController` or use `Scrollable.ensureVisible`).

### Section heading (About, Skills, Projects, Contact)
Row, baseline aligned, gap 14, bottom margin 44 / 28:
- number `01`..`04` in mono 13px, accent colour
- title in Space Grotesk 600, **48 / 34**px, line-height 1.1, letter-spacing -2%

### 3.1 Top bar
Height 72, bottom border `line`, content constrained to the page container.
- Left: wordmark `Shubham Joshi` + accent-coloured `.`, Space Grotesk 600 18px. Tap goes to top.
- Desktop right: links About, Skills, Projects, Contact (Inter 500 15px, muted, gap 32) and an outlined pill button **Resume** (height 44, padding 0 20, border `outline`, text 14px).
- Phone right: outlined pill button **Menu** (height 44) that opens a full-screen overlay (see 3.8).

### 3.2 Hero
Padding top 96 / 40, bottom 112 / 72.
Desktop: two columns, `1.25fr 1fr`, gap 64, vertically centered. Phone: single column, picture below text with 36 gap.
- Kicker: `AI/ML BACKEND DEVELOPER · INDIA`, mono 13px, accent, letter-spacing 0.08em, margin-bottom 28 / 20
- H1 `Shubham` newline `Joshi`: Space Grotesk 600, **112 / 52**px, line-height 0.98, letter-spacing -3.5%
- Paragraph (margin-top 32 / 20, max-width 520): "I build things that have a positive impact on people's lives, from machine-learning backends to cross-platform apps with Flutter, Python and AWS." Inter 22 / 18px, line-height 1.5, muted
- Buttons row (margin-top 40 / 28, gap 12, wrap): primary pill **View projects** (accent fill, on-accent text, height 48, padding 0 24, Inter 600 15px) scrolls to Projects; outlined pill **Download resume** opens `ExternalLinks.resume`
- Social links row (margin-top 48 / 28, gap 28 / 20): text links GitHub, LinkedIn, X, Instagram, Inter 500 14px, text colour, 1px bottom border `outline`. Use the URLs currently in `lib/features/home/presentation/` (use ONE set of URLs for both layouts; the old phone and desktop files disagree on Instagram and x.com vs twitter.com, confirm with the owner which is right)
- Picture slot: aspect ratio **4/5** on desktop, **4/3** on phone, surface fill, 1px line border, radius 16. Placeholder label "Portrait or illustration". Owner will supply the image; until then use the existing `assets/images/darkman.svg` illustration, contained and centered, or keep the empty slot.

Remove from Home: the typewriter text (`animated_text_kit`), the `4AIB.gif`, the entrance fade animations, the eye icon, and the icons8 network social icons.

### 3.3 About
Desktop: two equal columns, gap 64. Phone: stacked, gap 28.
- Left: lead sentence "I'm a Computer Science engineer who loves exploring technologies and building useful things." Space Grotesk 500, **34 / 26**px, line-height 1.25, letter-spacing -2%
- Right: two paragraphs, Inter 17px, line-height 1.65, muted, margin-bottom 18:
  1. "I have been coding for a few years and picked up solid problem-solving and development skills along the way. I enjoy solving real-life problems and building cross-platform applications, and I'm always ready to collaborate."
  2. "Away from the screen: anime, sport, good music, and time with family and friends."
  Then a facts list (margin-top 24): rows with top border `line`, padding 14 vertical, label muted left, value right-aligned, Inter 15px:
  - Background: Computer Science, India
  - Focus: AI/ML backend, cross-platform apps
  - Based in: `[city, country]` (placeholder, owner to fill; old site shows Nagpur, Maharashtra, India)
  - Open to: Collaboration on helpful projects

The old long bio (`PortfolioContent.aboutDescription`) is intentionally shortened. Name, age and email rows from the old About are removed (email moves to Contact).

### 3.4 Skills
Three group rows, each with top border `line` and a closing border at the end; padding 24 vertical.
Desktop: label column 220 wide + chips, gap 48, vertically centered. Phone: label above chips, gap 14.
Label: mono 13px, muted, uppercase, letter-spacing 0.06em. Chips: height 40, padding 0 18, border 1px `chip border`, round, Inter 500 15px, wrap gap 10.
- MOBILE & WEB: Flutter, Firebase
- MACHINE LEARNING: Python, TensorFlow, Keras
- CLOUD: AWS

### 3.5 Projects
Replaces the autoplay carousel. Desktop: grid of 3 equal columns, gap 24. Phone: 1 column, gap 20. No autoplay, no auto-scrolling.
Card: surface fill, 1px line border, radius 20, padding 16, column gap 18.
- Image slot: aspect 16/10, radius 12, 1px line border. Use the existing images in order: `assets/images/erx.png`, `assets/images/cover.gif`, `assets/images/mymc.jpg` with `BoxFit.cover` (the old code used `BoxFit.fill`, which stretched them)
- Text block, padding 0 6 6:
  - Row: title (Space Grotesk 600 22px, line-height 1.2) and index `01`..`03` (mono 12px, muted)
  - Description: Inter 15px, line-height 1.55, muted, margin 10 / 16
  - Stack tags: pills with `tag fill`, padding 6 12, Inter 500 12px, gap 8
  - Link: `View project →` accent, Inter 600 15px, min height 44
- Content is **placeholder**: `[Project name N]`, `[One or two lines on what it does and the problem it solves.]`, `[Stack]`. Put the project data in a single Dart list (title, description, tags, imageAsset, url) so the owner can edit it in one place. Ask the owner for real names/links; do not invent them.

### 3.6 Contact
Replaces the three icon-only cards.
- Statement: "Let's build something useful together." Space Grotesk 600, **64 / 34**px, line-height 1.05, letter-spacing -3%, max-width 760, margin-bottom 48 / 32
- Rows (top border `line`, padding 20 vertical; desktop: label left and value right, phone: stacked): EMAIL `[email address]`, LOCATION `[city, country]`, ELSEWHERE `GitHub · LinkedIn · X`. Labels mono 13px muted uppercase; values Inter 20 / 18px
- Make the email a `mailto:` link and the social names links.
- Closing border, then primary pill button **Say hello** (opens `mailto:`), padding-top 28

### 3.7 Footer
Top border `line`, padding 28 top / 40 bottom. Left: `© Shubham Joshi` (Inter 14px, muted). Right: `Back to top ↑` link (text colour, 44px tap height) that scrolls to the top. (The mockup also has a link to switch between the phone and desktop prototype, drop it in the app.)

### 3.8 Phone menu overlay
Full-screen overlay, bg colour, 20px side padding. Top row (height 72): wordmark left, outlined **Close** pill right. Below (margin-top 24): links About, Skills, Projects, Contact, Resume, each a full-width row with bottom border `line`, padding 14 vertical, Space Grotesk 600 32px. Tapping a link closes the overlay and scrolls to the section (Resume opens the resume URL). This replaces the narrow `Drawer`.

## 4. Behaviour
- Smooth scroll to sections from nav, hero button, menu and footer.
- Hover (desktop web): links and buttons drop to about 80% opacity.
- No auto-playing carousel, no typewriter, no entrance animations required.
- Respect `prefers-reduced-motion` (Flutter: `MediaQuery.disableAnimations`) for any scroll animation.

## 5. Mapping to the current code (branch `codex/issue-4-architecture-refactor`)

Note: `AGENTS.md` says to preserve the existing visual design. **This task explicitly overrides that**: the visual design, content layout and interactions are being replaced as specified here. Everything else in `AGENTS.md` still applies (feature folders, snake_case, small widgets, `flutter analyze` and `flutter test`, no hand edits to generated files).

| Current file(s) | Action |
|---|---|
| `lib/shared/theme/app_theme.dart` | replace with a single dark theme built from the tokens in section 1; remove the light theme |
| `lib/main.dart`, `lib/app/portfolio_page.dart` | drop the light/dark toggle; keep the scroll-to-section logic; use the new top bar and phone menu |
| `lib/shared/widgets/app_bar/desktop_app_bar.dart`, `mobile_app_bar.dart` | replace with the top bar (3.1) and the phone menu overlay (3.8) instead of the narrow `Drawer` |
| `lib/features/home/presentation/*` | replace the desktop/phone views with the Hero (3.2); keep `home_section.dart` as the responsive entry |
| `lib/features/about/presentation/*`, `lib/shared/widgets/tech.dart` | About (3.3) plus a new Skills section (3.4, may be its own `features/skills`) |
| `lib/features/projects/presentation/*` | card grid (3.5), remove the carousel; `carousel_slider` can then be removed from `pubspec.yaml` |
| `lib/features/contact/presentation/*`, `lib/shared/widgets/contact_card.dart` | Contact (3.6) |
| `lib/shared/animations/*`, `lib/shared/widgets/social_icon.dart`, `adaptive_text.dart` | remove what becomes unused (and `animated_text_kit` if nothing else uses it) |
| `lib/shared/content/portfolio_content.dart` | keep as the single home for copy; add the new copy, the facts list and a `projects` list here |
| `lib/shared/services/external_links.dart` | reuse `ExternalLinks.resume` and `ExternalLinks.open` for Resume, social and mailto links |
| `lib/shared/widgets/responsive_layout_builder.dart` | keep and reuse; use `AppLayout` for phone vs desktop |

Suggested new shared pieces: `lib/shared/theme/tokens.dart` (colours, text styles, spacing) and `lib/shared/widgets/section_container.dart` (heading + border + padding + max width). One responsive widget per section is fine as long as phone and desktop sizes follow section 3.

## 6. Open items for the owner (do not guess)
- Real project names, descriptions, stack tags and links
- Email address and city for About/Contact
- Which Instagram and X URLs are correct
- Hero portrait or illustration
- Whether to keep a light theme

## 7. Acceptance checklist
- Compare against `reference/desktop.html` at 1440px and `reference/mobile.html` at 390px, and check 600 to 1100px for no overflow
- No text under 12px, no horizontal scroll at any width from 320
- Hero name and both buttons are visible without scrolling at 1440x900 and 390x844
- `flutter analyze` is clean and `flutter build web` succeeds
