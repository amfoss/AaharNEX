# AaharNEX — Product Design System & UI/UX Specification

**Platform:** Android-first mobile application  
**Design philosophy:** **Retro Ember** — evolved into a reference-led, photo-first system with monochrome clarity, a vibrant coral-peach identity, electric-blue/violet macro accents, and restrained dot-matrix data visuals.  
**Themes:** Dark-first, with complete Light and System theme options  
**Visual character:** Neutral surfaces, coral-peach primary controls, consistent macro colours, compact outlined controls, real food photography, and crisp dot-matrix progress indicators  
**Primary reference screens:** AaharNEX Home dashboard screenshots supplied for Dark and Light themes

> **Implementation note:** This specification is calibrated to the supplied screenshots. Colour values are close visual matches sampled from the rendered references; the original source design tokens and device-density metadata were not supplied. Treat colour values as implementation targets and validate them on-device. Spacing and component sizes are dp/sp targets inferred from the screenshots, not claims about the original Figma measurements.

---

## 1. Product Understanding

**AaharNEX** is an open-source, offline-first nutrition tracker built around the way people actually eat in India: regional foods, homemade meals, different preparations, and familiar household portions.

It helps people record meals and understand their daily intake of **calories, protein, carbohydrates, and fats**. Users can log food through natural-language text, manual search, saved meals, and AI-assisted meal photo recognition. Photo recognition is part of the intended MVP, with manual review and correction built into the flow.

All input methods converge into one workflow:

**Add meal → identify food → verify food → adjust portion → review nutrition → save.**

Nutrition is calculated from documented food data and recipe ingredients. AI may suggest food candidates, but users remain in control of food identity and portions.

### Target users

- People who eat Indian, regional, and homemade meals.
- Health-conscious individuals and fitness enthusiasts.
- Fitness beginners.
- Working professionals, students, and hostel residents.
- Anyone who wants a convenient understanding of everyday nutrition.

AaharNEX is **not** exclusively a gym, weight-loss, medical, recipe, or student app.

### Product principles

1. **Low effort:** Make everyday logging quick and forgiving.
2. **Indian-first:** Support familiar foods, preparation variants, and household measures.
3. **Transparent:** Explain portions, estimates, assumptions, and nutrition sources.
4. **User-controlled:** Allow corrections and portion adjustments before saving.
5. **Offline-first:** Core tracking must remain useful without internet or compulsory account creation.
6. **Private by default:** Personal records are separate from the public food catalogue.
7. **Non-judgmental:** Encourage awareness, never guilt or shame.
8. **Photo-led food recognition:** Use real food photography to help users recognise foods; never use an image as a substitute for nutrition data or confirmation.

---

## 2. Visual Direction — Retro Ember, Updated

**Retro Ember remains the brand identity**, but its visual expression is updated to match the supplied Dark and Light dashboard references. The result combines the restraint of a minimal digital utility, a coral-peach action identity, clear electric-blue/violet macro accents, restrained dot-matrix telemetry, and authentic food photography.

The interface should feel like a polished Android nutrition utility: calm, compact, legible, and approachable. It is not a retro arcade interface, a dense analytics dashboard, or a generic white card template. Food photography replaces pixel-food illustrations; dot-matrix styling remains only in data visualisations and selected brand details.

### 2.1 What the reference screens establish

- A **near-black dark theme** and a **warm off-white light theme**, both with high-contrast text.
- Large white/near-black nutrition values and a simple, strong typographic hierarchy.
- Warm peach/orange for the main `Log meal` action, calorie emphasis, and the active Home destination.
- Separate, recognisable macro colours: blue for protein, orange for carbohydrates, and violet for fat.
- A dotted progress arc and small dot indicators that give the data visualisation a distinctive identity.
- A single prominent nutrition summary card, followed by one wide CTA, four compact entry actions, and a vertical list of meal cards.
- Meal cards with a **large square real-food photograph on the left** and meal details/actions on the right.
- Thin outlines, restrained elevation, rounded corners, and very little decorative ornament.
- A fixed five-destination bottom navigation bar with a prominent circular central Add action.
- Consistent structure between themes; only the surface, text, border, and control treatments change.

### 2.2 Visual rules

- Use near-black and warm off-white as the two primary theme foundations.
- Use coral-peach for the main `Log meal` action, active Home state, and selected calorie emphasis.
- Use blue for Protein, orange for Carbohydrates, and violet for Fat consistently.
- Keep the dot-matrix treatment for the Daily Energy arc and macro progress indicators; do not turn every control into a dotted or pixel element.
- Use real food photography for meal and food content. Do not use pixel-food sprites, emojis, or generic food-category icons as content imagery.
- Keep standard outline icons for navigation and actions.
- Prefer compact, consistent layouts over oversized bento cards.
- Preserve the same layout hierarchy in Dark and Light themes while adapting surfaces, borders, shadows, and text colours.

### 2.3 Visual balance

Use these as visual judgement guidelines rather than literal screen-area quotas:

- **Neutral surfaces and typography:** dominant.
- **Peach/orange:** primary action, calories, and active navigation only.
- **Blue and violet:** limited to their assigned macro or supporting status roles.
- **Food photography:** visually prominent inside food and meal surfaces, but never allowed to obscure labels, quantities, or actions.

Do not introduce decorative gradients, neon glows, heavy blur, large colourful background panels, or unnecessary illustrations.

---

## 3. Brand Personality

| Attribute | Desired expression | Avoid |
| --- | --- | --- |
| Modern | Precise, polished, digital-native | Generic template UI |
| Friendly | Warm, encouraging, human | Childish or overly cute |
| Intelligent | Helpful and explainable | AI hype or magical claims |
| Indian-first | Broad and familiar food culture | Stereotypical decoration |
| Trustworthy | Honest about sources and uncertainty | Clinical authority or false precision |
| Visual | Appetising real food photography and restrained dot-matrix data visuals | Pixel-food sprites, emoji food art, or arcade clutter |
| Minimal | Calm, compact, intentional | Empty or unfinished-looking screens |

**Brand keywords:** Nourish · Understand · Track · Personal · Open · Clear

---

## 4. Colour System

Dark and Light are equally supported themes. Dark is the default brand presentation shown in the first reference; Light is a fully designed theme shown in the second reference, not a simple inversion.

### 4.1 Dark theme — reference target

| Token | Value | Usage |
| --- | --- | --- |
| `color.bg.canvas` | `#151719` | Main app background and header/footer base |
| `color.bg.surface` | `#1E1E20` | Main nutrition summary and raised neutral surfaces |
| `color.bg.surface.meal` | `#202124` | Meal-card body; distinguish with outline and image |
| `color.bg.surface.elevated` | `#27282B` | Macro tiles, compact selected surfaces, small control fills |
| `color.bg.surface.control` | `#202124` | Quick actions and secondary controls |
| `color.border.subtle` | `#37393D` | Card outlines and separators |
| `color.border.strong` | `#484A50` | Focused/selected outlines where needed |
| `color.text.primary` | `#F5F5F6` | Main headings, food names, key values |
| `color.text.secondary` | `#C2C3C6` | Times, units, meal descriptions, supporting copy |
| `color.text.muted` | `#92949A` | Tertiary metadata and inactive labels |
| `color.text.disabled` | `#66686E` | Disabled content only |
| `color.icon.primary` | `#F2F2F3` | Primary line icons |
| `color.icon.secondary` | `#B9BBC0` | Secondary line icons |

### 4.2 Light theme — reference target

| Token | Value | Usage |
| --- | --- | --- |
| `color.bg.canvas` | `#F6F4F0` | Warm off-white app background |
| `color.bg.surface` | `#FEFEFE` | Summary card, meal cards, and raised surfaces |
| `color.bg.surface.meal` | `#FFFFFF` | Meal-card body |
| `color.bg.surface.elevated` | `#F7F7F6` | Macro tiles and subtle inner surfaces |
| `color.bg.surface.control` | `#FFFFFF` | Quick actions and circular controls |
| `color.border.subtle` | `#E2E1DE` | Card outlines and separators |
| `color.border.strong` | `#CFCFCB` | Focused/selected outlines where needed |
| `color.text.primary` | `#17181B` | Main headings, food names, key values |
| `color.text.secondary` | `#55575B` | Times, units, meal descriptions, supporting copy |
| `color.text.muted` | `#85868A` | Tertiary metadata and inactive labels |
| `color.text.disabled` | `#B8B9BB` | Disabled content only |
| `color.icon.primary` | `#222328` | Primary line icons |
| `color.icon.secondary` | `#686A70` | Secondary line icons |

### 4.3 Brand/action accent tokens

| Token | Dark theme | Light theme | Usage |
| --- | --- | --- | --- |
| `color.accent.primary` | `#FF8D5F` | `#FFA680` | Main Log meal / Save meal CTA, central Add control, and active Home state (Dark) |
| `color.accent.primary.pressed` | `#F47C4D` | `#F28F66` | Pressed primary action |
| `color.accent.primary.text` | `#171719` | `#171719` | Text and icon on peach CTA |
| `color.accent.primary.soft` | `#3A2923` | `#FFF0E8` | Low-emphasis peach container or chip |
| `color.accent.calorie.text` | `#FF994F` | `#E66E26` | Meal calorie totals, energy labels, and active Home state (Light, for stronger contrast on white) |
| `color.chip.bg` | `#2A2A2E` | `#F1EFEA` | Local and provenance chips |
| `color.accent.secondary` | `#3999F5` | `#2788E8` | Supporting blue action or selected informational detail |
| `color.accent.secondary.soft` | `#1F3348` | `#EAF3FC` | Blue-tinted information container |

Use the coral-peach tokens above for primary actions. Do not substitute unrelated brand colours or introduce a second competing CTA colour.

### 4.4 Nutrition colours

The macro mapping must remain identical across Home, meal composer, food detail, Diary, and charts.

| Token | Dark theme | Light theme | Usage |
| --- | --- | --- | --- |
| `color.macro.calories` | `#FF965C` | `#E66E26` | Calorie totals and energy emphasis |
| `color.macro.protein` | `#3296F3` | `#2788E8` | Protein value markers, dot segments, and swatches |
| `color.macro.carbs` | `#FF895B` | `#F47D4D` | Carbohydrate markers and dot segments |
| `color.macro.fat` | `#A878F4` | `#8751E8` | Fat markers and dot segments |
| `color.chart.inactive` | `#45474C` | `#D9DADD` | Unfilled progress dots/segments |

Calories and carbohydrates are both warm-toned in the references but must remain distinguishable by context and labels. Do not invent a fourth macro colour or swap macro assignments between screens.

### 4.5 Semantic status colours

| Token | Dark theme | Light theme | Usage |
| --- | --- | --- | --- |
| `color.status.success` | `#62B98A` | `#27865B` | Successful save/sync confirmation only |
| `color.status.warning` | `#FFB15C` | `#B96A1E` | Attention and incomplete information |
| `color.status.error` | `#E27C7C` | `#B94D4D` | Actual errors and destructive states |
| `color.status.offline` | `#A5A7AC` | `#66686E` | Local/offline status |

Semantic colours are not decorative brand colours. Avoid green/red judgement language around food or progress.

### 4.6 Colour rules

- Keep the canvas neutral and keep most text white/near-black depending on theme.
- Use peach for the primary CTA and active Home state; use calorie orange for calorie totals.
- Keep protein blue, carbohydrates orange, and fat violet consistent everywhere.
- Keep the main CTA text dark for strong contrast against the peach fill.
- Use a thin neutral outline to define cards and controls; do not outline every nested item heavily.
- Never communicate a state through colour alone. Keep labels and values visible.
- Avoid green as a brand or macro accent and avoid bright red outside genuine error/destructive states.
- Check text and icon contrast in both themes, especially muted metadata on meal cards. Target WCAG AA contrast for text and essential controls (4.5:1 for normal text and 3:1 for large text/essential non-text elements where applicable).

---

## 5. Typography

Use a neutral, highly legible Android sans-serif that matches the reference. **Roboto** is the preferred default because it is native to Android and visually close to the supplied screens. Inter may be used only if it is already part of the product and its metrics are tuned to preserve the reference hierarchy. Do not use a pixel/display font for the interface.

### 5.1 Type scale

| Role | Size / line height | Weight | Usage |
| --- | ---: | ---: | --- |
| Daily calorie value | 32–36 / 38–42 sp | 700 | Main energy value |
| Screen title / app name | 20–22 / 26–28 sp | 600–700 | App name and primary screen title |
| Meal title | 18–20 / 23–25 sp | 600–700 | Breakfast, Lunch, Evening Snack |
| Section heading | 18–20 / 24 sp | 600–700 | Today's meals |
| Macro value | 17–19 / 22 sp | 600–700 | Protein/carbs/fat values |
| Body / food description | 14–16 / 19–22 sp | 400–500 | Foods and portions |
| Supporting label | 13–14 / 18–20 sp | 400–500 | Time, item count, remaining target |
| Caption / provenance | 11–12 / 15–17 sp | 400–500 | Catalogue food, personal portion |
| Navigation label | 12–13 / 16 sp | 400–500 | Bottom destinations |

### 5.2 Typography rules

- Use tabular numerals for calories, macros, quantities, and gram values so values do not shift when edited.
- Use sentence case for screen and section titles.
- Use semibold/bold weights for meal titles and key numeric values; do not bold every line.
- Keep line-height comfortable when a meal contains a long list of foods or regional names.
- Do not truncate food names or units when the user needs them to identify the logged item. Allow the meal description to wrap to additional lines.
- Always include units: `1,420 kcal`, `54 g`, `150 ml`.
- Avoid monospaced or decorative typography for essential nutrition information.

---

## 6. Food Photography, Media, and Iconography

**Food is represented by real photographs, not pixel-art sprites, emoji, or generic food icons.** This is a core visual requirement of the supplied references.

### 6.1 Food photography requirements

- Use real, appetising photographs of the actual food, an exact catalogue/preparation match, or a clearly identified representative meal image selected for that meal.
- Prefer natural lighting, realistic colour, a clean composition, and a recognisable serving/portion.
- Indian and regional foods should look familiar and accurate. Avoid stereotyped props or overly styled stock images that misrepresent the dish.
- Use one image for one food item or meal. For a multi-item meal, use a representative photograph of the meal/plate rather than a collage of unrelated food thumbnails.
- Do not place nutrition text, labels, decorative borders, watermarks, or badges over the food photograph.
- Do not use a photograph to infer a gram weight or nutritional value. Photo recognition may suggest a candidate; users must be able to confirm food identity and portion.
- Use only images that the project has permission to bundle, cache, or display. Record image source/licence and attribution where required.

### 6.2 Image dimensions, aspect ratios, and fit

| Surface | Target ratio | Suggested rendered size | Corner radius | Fit |
| --- | --- | --- | --- | --- |
| Home meal card photograph | `1:1` | 112–128 dp square; approximately 30–33% of card width | 14–16 dp | `BoxFit.cover` |
| Food search result thumbnail | `1:1` | 52–60 dp square | 10–12 dp | `BoxFit.cover` |
| Saved meal / recent meal thumbnail | `1:1` | 64–80 dp square | 12 dp | `BoxFit.cover` |
| Food detail hero | `4:3` or `16:9` | Full available content width | 16–20 dp | `BoxFit.cover` |
| Recipe image | `4:3` | Full available content width | 16–20 dp | `BoxFit.cover` |
| Photo recognition preview | Preserve original initially; preview at `4:3` or `1:1` | Full available content width | 16 dp | `BoxFit.cover` for thumbnail; preserve original for review |

#### Home meal card image requirements

- Food photographs must be prominent visual elements, not small decorative thumbnails.
- Images must occupy approximately 30–33% of the meal card's width.
- Images must fill almost the entire inner height of the meal card.
- Meal cards must adapt their height to accommodate the photograph, not shrink the photograph to fit a compact card.
- Keep the image on the left and meal information on the right.
- Use square image containers with `BoxFit.cover` and consistent 14–16 dp rounded corners.
- On compact screens, preserve the image's visual prominence before reducing its dimensions.
- Do not allow food descriptions or action buttons to overlap the photograph.

#### General image implementation rules

- In Flutter, use `AspectRatio`, `ClipRRect`, and `BoxFit.cover`.
- Keep image dimensions stable while loading to prevent layout shifts.
- Use appropriate focal alignment to avoid cutting off the main dish.
- Avoid stretching, tiling, pixelating, or aggressively sharpening photographs.
- Generate appropriately sized thumbnails rather than loading full-resolution images into small components.
- Apply consistent caching and image compression while preserving food recognisability.
- Use neutral placeholders when suitable food photographs are unavailable.

**Important:** The 112–128 dp requirement applies specifically to Home meal cards. Do not unnecessarily enlarge search-result thumbnails or other compact food images.

### 6.3 Image loading, placeholders, and fallbacks

- Reserve the final image dimensions before loading to prevent layout shift.
- While loading, show a neutral surface matching the current theme with a restrained shimmer or low-contrast tonal placeholder.
- Resolve image sources in this order: (1) the user's own captured/uploaded image for that entry; (2) an explicitly matched, licensed catalogue photograph for the same food/preparation; (3) a neutral placeholder.
- A custom food without its own image or an exact catalogue image match must use the neutral placeholder. Never attach an unrelated or merely similar-looking food photo just to fill the space.
- For a missing, corrupt, or unavailable image, show a theme-matched neutral surface with a subtle generic photo/camera outline and optional `Image unavailable` text. Do not use a food illustration, emoji, pixel sprite, or broken-image glyph.
- Keep meal name, food name, portion, and nutrition information fully usable when the image fails.
- Cache previously viewed food images for offline use where storage policy permits. The diary and nutrition data must remain usable even when an image is not cached.
- Do not make logging dependent on downloading a food image.

### 6.4 Image source and content rules

- Store image identity/source metadata separately from food nutrition values.
- Prefer images that depict the exact food and preparation variant (for example, plain poha versus kanda poha, or plain dosa versus masala dosa).
- A catalogue photo is a visual aid, not proof that the user's serving looks identical. Do not use image selection to infer calories, macros, or portion weight.
- Do not silently substitute a generic image when a food-specific match is unavailable. Use the neutral fallback instead.
- Respect asset licences, attribution requirements, user privacy, and deletion requests. User-captured meal images remain private user data unless the user explicitly exports or shares them.

### 6.5 Where photography is required

Use real food images in:

- Home meal cards.
- Food catalogue search results and browse lists.
- Saved meals and recent foods when an exact or explicitly selected food image is available.
- Private custom foods only when the user supplies an image or selects an appropriate image; otherwise use the neutral fallback.
- Food detail pages.
- Recipe details and recipe previews.
- Photo recognition review screens, including the user's captured image.

For a meal with multiple foods, the displayed image should communicate the meal as a whole. If no representative image exists, use the neutral image fallback; do not invent a dish image.

### 6.6 Non-food iconography

Use one consistent outline icon family for app controls and navigation. Icons should be simple, legible, and visually balanced, with approximately 1.8–2 dp strokes and rounded joins/caps where supported.

Appropriate icon uses include:

- Home, Diary, Foods, Settings, Add.
- Text input, Search, Saved, Photo/Camera.
- Edit, Re-log, Delete, Back, Close, Theme toggle.
- Connectivity, local/offline status, and accessibility affordances.

Rules:

- Do not use icons to stand in for food items when a food photograph is expected.
- Do not mix filled, thin-outline, pixel, and emoji icon families.
- Use filled/solid treatment only for selected navigation or an intentional primary control.
- Essential icons need accessible labels or nearby text.
- Keep the app brand mark as a simple, consistent logo; it is not a replacement for food photography in content surfaces.

---

## 7. Layout, Spacing, Shape, and Elevation

The reference screens are compact but not cramped. Maintain a clear vertical rhythm and align the edges of cards, CTAs, and quick actions.

### 7.1 Spacing scale

Use a 4 dp base grid.

| Token | Value | Typical use |
| --- | ---: | --- |
| `space.1` | 4 dp | Icon/text micro-gap |
| `space.2` | 8 dp | Tight internal spacing |
| `space.3` | 12 dp | Card content and compact gaps |
| `space.4` | 16 dp | Standard spacing between related elements |
| `space.5` | 20 dp | Larger section separation |
| `space.6` | 24 dp | Major grouping separation |
| `space.8` | 32 dp | Large screen-level separation |

### 7.2 Screen and component dimensions

- Horizontal content inset: **12–16 dp**. Use 12 dp on compact phones and 16 dp on wider phones.
- Header horizontal inset: align with the main content inset.
- Vertical gap between major dashboard blocks: **12–16 dp**.
- Meal-card list gap: **10–12 dp**.
- Nutrition summary card inner padding: **12–16 dp**.
- Meal-card padding: **8–10 dp**.
- Meal-card image: **112–128 dp square** on standard screens (**104–112 dp** on compact 360 dp screens to protect text width), matching Section 6.2.
- Compact food-search image: **52–60 dp square**.
- Hero food/recipe image: full content width at **4:3** or **16:9**, depending on the screen composition.
- Minimum interactive target: **48 × 48 dp**, even where the visible icon is smaller.
- Bottom navigation: fixed to the bottom safe area and must not cover the last meal card.

### 7.3 Corner radii

| Token | Value | Usage |
| --- | ---: | --- |
| `radius.control.small` | 10–12 dp | Quick actions, small fields, macro tiles |
| `radius.control.medium` | 14–16 dp | Meal-photo thumbnails, compact controls |
| `radius.card.meal` | 18–20 dp | Meal cards |
| `radius.card.large` | 20–22 dp | Daily energy summary and prominent surfaces |
| `radius.pill` | 999 dp | Primary CTA, compact chips, capsule buttons |
| `radius.avatar` | 14–16 dp | App mark container |
| `radius.image.hero` | 16–20 dp | Food/recipe detail hero image |

Use consistent radii within each component family. Major summary cards may use 20–22 dp; meal cards should generally use 18–20 dp; image thumbnails should use 14–16 dp. Do not force one radius across every surface.

### 7.4 Borders and elevation

- Use a 1 dp subtle outline for major cards and secondary controls.
- Dark theme: rely on surface contrast and fine outlines. Do not add obvious drop shadows or glow.
- Light theme: use a fine neutral outline plus a very soft, low-opacity shadow where it helps separate a white card from the warm canvas.
- Avoid heavy Material elevation, deep shadows, glassmorphism, and layered nested cards.
- Dividers should be thin and low contrast; use them only to separate meaningful groups such as the macro row from the calorie summary.

---

## 8. App Shell and Navigation

### 8.1 Top app header

The Home header shown in the references contains:

- Display the official AaharNEX logo from `assets/branding/aaharnex_logo.png`.
- Preserve its original proportions using BoxFit.contain.
- Place it inside the reference-style rounded-square header container without modifying the logo itself.
- Keep the AaharNEX wordmark as separate text alongside the logo.- App name `AaharNEX` in semibold type.
- A compact `Local` status chip beside the app name.
- Date and contextual greeting on the next line.
- A circular theme-toggle button at the far right.

Guidelines:

- Keep the header shallow and aligned to the screen content.
- Use the theme's canvas/surface without a strong coloured header band.
- Separate the header from content with a subtle bottom divider if the screen layout needs it.
- The `Local` chip communicates local/offline status; do not use it as a decorative badge.
- Keep the theme toggle accessible and make its current action/state clear (for example, show the moon/sun icon that changes the theme).

### 8.2 Primary bottom navigation

Use five destinations in the same order as the reference:

1. **Home** — Daily overview and quick actions.
2. **Diary** — Meals organised by date.
3. **Add (+)** — Prominent central meal-logging action.
4. **Foods** — Catalogue search, private custom foods, and personal portions.
5. **Settings** — Appearance, preferences, export, and deletion.

Navigation appearance:

- Fixed bottom bar with a subtle top divider and theme-matched background.
- Four compact destinations around a circular central Add button.
- Active Home icon and label use `color.accent.primary` (`#FF8D5F`) in Dark theme and `color.accent.calorie.text` (`#E66E26`) in Light theme for stronger contrast on white; inactive destinations use neutral secondary icon/text colours.
- Central Add control uses a peach circular fill and dark plus icon. Keep its touch target at least 48 dp; target approximately 56 dp visible diameter.
- Use simple line icons, not pixel icons.
- Respect Android navigation/gesture insets and keep the bar clear of the system navigation indicator.
- The bar must not obscure scrollable content; add bottom content inset equal to the navigation height plus safe-area inset.

### 8.3 Theme selection

Offer **System / Dark / Light** in Settings. Dark is the default preference for the initial design. A quick toggle may be used in the Home header as shown in the references.

Theme changes must apply consistently to screens, charts, dialogs, menus, image placeholders, bottom sheets, and navigation. Do not change the semantic macro-colour mapping between themes.

---

## 9. Core Component Specifications

### 9.1 Daily energy summary card

This is the primary information surface on Home.

Structure:

1. Header row: small peach square marker + `DAILY ENERGY` label on the left; percentage of target on the right.
2. Centred dotted progress arc.
3. Large calorie value and `kcal` unit in the arc centre.
4. Remaining calories and target on a supporting line.
5. Thin divider.
6. Three compact macro tiles: Protein, Carbs, Fat.

Visual treatment:

- One large rounded card with a thin outline.
- Dark theme: `color.bg.surface`; light theme: `color.bg.surface`.
- Keep the card clean; no extra illustrations or chart background.
- Use a strong numerical hierarchy; the calorie value is the focal point.
- The arc uses peach dots for progress and muted neutral dots for the remainder.
- Show `X% of target` only when a user target is set.
- Show remaining and target values only when they can be calculated accurately.
- Never assume every user has a calorie target or frame a target as medical advice.

### 9.2 Dotted energy arc

- Build the arc from evenly spaced rounded-square/dot segments, not a thick continuous ring.
- Active segments use the calorie/peach colour; inactive segments use `color.chart.inactive`.
- Use a consistent segment count, uniform segment size, and even spacing for every screen size (do not enlarge the final active dot); scale the arc while preserving its proportions.
- Keep the numeric value centred and readable; the arc must not collide with the title or unit.
- Provide a textual progress label so the chart is understandable without colour or shape perception.
- Animate progress briefly when a meal is saved, but do not animate continuously.

### 9.3 Macronutrient tiles

- Present three equal-width tiles in a single row when the screen width allows: Protein, Carbs, Fat.
- Each tile includes the label, a small colour swatch, current grams, dot progress, and target line when a target exists.
- Use neutral tile fills; macro colour should be restricted to the swatch and progress dots.
- Use blue for protein, orange for carbohydrates, and violet for fat.
- Keep the values prominent and units explicit (`54 g`).
- At compact widths, preserve readability by reducing internal padding before allowing horizontal overflow. A stacked layout is acceptable only when three equal tiles cannot fit legibly.

### 9.4 Primary CTA — Log meal

- Full available content width.
- Pill-shaped peach fill.
- Dark plus icon followed by `Log meal` label.
- Target height: approximately 48–52 dp.
- Use semibold text, centred horizontally and vertically.
- Pressed state uses the theme's pressed peach token and a subtle scale/opacity response.
- Disabled state uses a muted neutral treatment and an accessible disabled label.
- Do not place a second equally prominent CTA on the Home screen.

### 9.5 Quick-entry actions

Show four compact, equally weighted actions directly below the main CTA:

- **Text** — Enter a meal description (use a keyboard outline icon).
- **Search** — Find a food manually.
- **Saved** — Reuse a saved meal.
- **Photo** — Capture or choose a meal photo.

Appearance:

- Outlined rounded-rectangle controls with theme-matched neutral fill.
- Target height: approximately 44–48 dp.
- Use a small line icon and short text label, centred as a group.
- Keep spacing even. On very narrow screens, allow horizontal scrolling or use a compact grid rather than shrinking labels to unreadable sizes.
- These controls are secondary to `Log meal`; do not apply peach fill to all four.

### 9.6 Today's meals section header

- Left: `Today's meals` section heading.
- Right: meal count and total calories for the day (for example, `3 meals · 1,420 kcal`).
- Use semibold title and secondary styling for the count/summary.
- Keep the two sides aligned vertically and avoid collision on compact widths; wrap the summary below if necessary.

### 9.7 Meal card

The Home meal card is a horizontally arranged, photo-led card.

**Left column:** large square food/meal photograph.  
**Right column:** meal title, calorie total, time/item count, food/portion summary, provenance label, macro summary, and actions.

Recommended information order:

1. Meal title and meal calories on one row.
2. Time and item count.
3. Food names and serving quantities, wrapping as needed.
4. Provenance/portion label, such as `Catalogue food · Personal portion`.
5. Macro summary and compact `Edit` / `Re-log` actions.

Visual treatment:

- Thin neutral outline and medium rounded corners.
- Dark theme card fill remains close to the canvas; its outline and content layout define the card.
- Light theme card fill is white with a very soft shadow and subtle border.
- Use a 1:1 meal photograph on the left, clipped to 14–16 dp radius.
- Meal title is 18–20 sp semibold; calorie total is 15–17 sp semibold in calorie orange.
- Time, count, ingredients, provenance, and macros should use clear secondary/body hierarchy.
- Provenance appears as a small quiet neutral capsule (`color.chip.bg`) in both themes; do not use a bright badge.
- Keep `Edit` and `Re-log` compact and accessible. `Re-log` uses blue text (`color.accent.secondary`) consistently in both themes as a secondary action (note: the Light reference screenshot showed dark text, standardized to blue here for cross-theme consistency).
- Do not force the meal card to a fixed height. Allow long food descriptions to wrap without clipping controls.

Responsive behaviour:

- Preserve a useful right-column text width on 360 dp devices. Reduce image size slightly before reducing type size.
- When the meal description is long, allow additional vertical growth. Keep the calorie value visible near the meal title.
- On unusually narrow layouts, move actions to a second row rather than truncating the meal name or quantity.

### 9.8 Food result row

- Real square food photograph on the left (52–60 dp).
- Food name and preparation variant as the primary label.
- Familiar alias where useful.
- Serving suggestion and a concise nutrition preview.
- Clear selection affordance or tap target for details.
- Use a neutral image fallback if the photo is unavailable; never substitute a food icon.

### 9.9 Portion editor

- Quantity stepper with `−` and `+` controls.
- Unit chips for supported units (grams, pieces, katori, bowl, plate, tumbler, etc.).
- Show gram equivalent when known.
- Distinguish measured, personalised, and estimated portions using explicit text.
- Recalculate nutrition immediately after edits.
- Do not use a food icon in place of the food photograph in the editor header; retain the food image when available.

### 9.10 Status and provenance labels

Use plain, meaningful labels such as:

- `Catalogue food`
- `Custom food`
- `Estimated portion`
- `Personal portion`
- `Measured`
- `Needs review`

Labels should be small, neutral, and readable. Do not use a “verified” badge for parsed text or AI suggestions. A parser match or AI suggestion is a candidate until the user confirms it.

### 9.11 Buttons and controls

- One visually dominant primary action per screen.
- Primary actions use the peach pill treatment.
- Secondary actions use neutral outlines, low-emphasis fills, or restrained text-button styling.
- Use blue for supporting secondary actions only where it matches the reference (for example, a Re-log text action).
- Provide clear default, pressed, focused, disabled, loading, and error states.
- Avoid multiple bright accents competing within the same component.

### 9.12 Theme-specific component treatment

| Component | Dark theme | Light theme |
| --- | --- | --- |
| Energy summary | Graphite surface with a fine charcoal outline | White surface with a subtle neutral outline |
| Macro tiles | Slightly lighter graphite inset tiles | Very light neutral inset tiles |
| Quick-entry actions | Dark neutral fill with subtle outline | White fill with light neutral outline |
| Meal cards | Graphite/charcoal surface with a fine outline; avoid visible drop shadows | White surface with a fine outline and very soft shadow |
| Edit action | Dark filled or outlined neutral capsule | White outlined capsule |
| Re-log action | Quiet blue text/accent on a dark neutral capsule | Blue text/accent on a white/light capsule |
| Bottom navigation | Near-black bar with a thin top divider | White/off-white bar with a thin top divider |
| Theme toggle | Circular dark control with a fine outline | Circular white control with a fine outline |

Keep the geometry and information hierarchy identical between themes. Only surface, text, border, icon, and elevation treatments should change.

---

## 10. Core Screen Specifications

### 10.1 Onboarding

- Keep onboarding to a few short steps.
- Explain the value: simple meal logging, Indian food support, and clear nutrition.
- Use real food photography where a food visual is needed; do not use pixel-food illustrations.
- Offer theme preference (Dark default, Light, or System).
- Allow users to skip optional setup and start tracking.
- Do not force account creation for core functionality.
- Avoid collecting unnecessary personal information upfront.

### 10.2 Home / Dashboard

This is the most frequently visited screen and should follow the supplied references closely.

Recommended vertical order:

1. Top app header.
2. Daily energy summary card with calorie arc and macro tiles.
3. Full-width `Log meal` CTA.
4. Text / Search / Saved / Photo quick-entry row.
5. `Today's meals` heading and daily meal summary.
6. Chronological photo-led meal cards.
7. Persistent bottom navigation.

Rules:

- Show date and a concise contextual greeting if appropriate.
- Display daily calories and macro summary.
- Show today's logged meals in chronological order.
- Provide the prominent Add Meal action.
- Include quick entry points for text, search, saved meals, and photo.
- Use meal photos as the primary visual content in the list.
- Keep the dashboard mostly neutral and information-led.
- Do not insert additional dashboards, banners, or promotional cards between the energy card and meal list.
- Provide a useful empty state before the first meal is logged, using neutral surfaces and concise text.

### 10.3 Add Meal — Unified Entry

Provide clear ways to add food:

- Describe meal using text.
- Search food manually.
- Choose a saved meal.
- Take a photo or choose one from the gallery for AI-assisted recognition.

Text example: `2 rotis and 1 katori dal`.

- Keep the text field prominent and forgiving.
- Show parsed food candidates in an editable preview.
- Preserve user input if parsing fails.
- Provide manual search as a clear fallback.
- If recognition is processing or unavailable because of connectivity/service issues, explain the state and keep manual search available.
- Use the user's captured food photograph in the review flow; do not replace it with an illustration.

### 10.4 Food Search

- Search canonical names, regional aliases, and partial matches.
- Make preparation variants distinguishable when present in the catalogue.
- Examples of aliases may include chapati/roti/phulka and curd/dahi.
- Show a small real food thumbnail where the catalogue has an appropriate image.
- Show a useful serving preview and selected nutrition details.
- Avoid overwhelming users with every nutrient in the result list.
- Provide a route to create a private custom food when no suitable result exists.
- For results without imagery, use the neutral fallback from Section 6.3.

### 10.5 Meal Composer — Critical Flow

This is the most important interaction after Add Meal.

- Present selected foods as editable items.
- Use the food photograph where available; keep imagery subordinate to food name and quantity.
- Allow add, replace, and remove.
- Let users confirm food identity and preparation.
- Support quantity and serving units available for that food.
- Show gram equivalent when known.
- Distinguish measured, personal, and estimated portions.
- Update meal totals as portions change.
- Display incomplete or unknown nutrition honestly; do not turn missing values into zero.
- Keep a sticky summary and a clear `Save meal` action, ensuring it does not cover content.

### 10.6 Meal Diary

- Provide a date selector or compact 7-day strip.
- Group meals by meal category/time where useful (Breakfast, Lunch, Snacks, Dinner).
- Show meal photographs, meal names, portion summaries, and calorie totals.
- Make edit, delete, and re-log actions discoverable.
- Keep historical nutrition understandable even if catalogue records later change.
- Do not allow a missing historical image to break the diary layout.

### 10.7 Foods, Personal Portions, and Recipes

- Search and browse catalogue foods using real food photography.
- Manage private custom foods.
- Let users define food-specific serving weights (e.g. their own roti or katori).
- Support basic ingredient-based recipe creation.
- Use a real image for a recipe when one is available and licensed.
- Clearly distinguish personal records from public catalogue entries.
- Do not imply personal foods are automatically submitted to the public database.
- Do not use pixel-art food sprites or generic food icons as catalogue imagery.

### 10.8 Settings

- Appearance: System / Dark / Light.
- Relevant app preferences.
- Export personal data.
- Delete personal data with explicit confirmation.
- Explain offline behaviour accurately.
- Do not promise that all features are on-device: photo recognition, when enabled, requires an internet-connected recognition service.

---

## 11. Charts and Nutrition Visualisation

Use the dotted visual language from the references to make AaharNEX recognisable without introducing decorative complexity.

Suitable patterns:

- Dotted progress arcs for daily energy.
- Compact dot progress indicators in macro tiles.
- Segmented macro bars where a comparison is useful.
- Compact weekly bars in Diary.

### Chart colour mapping

- Calories: calorie orange / peach.
- Protein: blue.
- Carbohydrates: orange.
- Fat: violet.
- Inactive segments: theme-specific neutral grey.

### Rules

- Every chart must have a clear title, labels, and readable values.
- Show exact numbers near the visualisation.
- Use the same nutrition colours throughout the app.
- Keep inactive dots subtle but visible in both themes.
- Avoid chart decoration that makes values harder to compare.
- Do not imply false nutritional precision.
- If a total is incomplete because data is missing, communicate that clearly.
- Keep chart backgrounds neutral.
- Use accent colours only for the actual data being highlighted.
- Provide equivalent text or accessibility descriptions for every chart.

---

## 12. Motion and Micro-interactions

Motion should feel tactile, responsive, and purposeful—not game-like.

Suggested interactions:

- Portion stepper: subtle scale response and optional light haptic feedback.
- Saving a meal: brief confirmation and clear return/next step.
- Theme transition: restrained cross-fade around 180–240 ms.
- Progress updates: short dot/bar fill animation.
- Bottom sheets: smooth, predictable movement.
- Offline state: calm status indicator rather than intrusive banners.
- Selected controls: subtle state transition using the relevant accent.
- Meal thumbnail loading: restrained fade-in after the final image dimensions have been reserved.

Avoid:

- Long or repeated animations.
- Excessive confetti, XP, coins, or reward loops.
- Motion that delays logging.
- Animation as the only way to communicate a state.
- Excessive glowing or neon effects.
- Parallax or image animations that distract from food names and nutrition.

Respect reduced-motion preferences where supported.

---

## 13. UX Writing and Interaction Rules

- Use direct labels: `Add meal`, `Edit portion`, `Save meal`, `Search foods`.
- Prefer familiar language over technical terms.
- Use household measures where supported and show gram equivalents when available.
- Be honest about estimated values and missing data.
- Never imply an AI food match or portion is certain before user confirmation.
- Avoid judgemental terms such as “cheat meal”, “bad food”, or “guilt-free”.
- Provide loading, empty, offline, success, and error states.
- Preserve entered text and meal selections when an operation fails.
- Confirm destructive actions such as deleting a meal or personal data.
- Keep messages short, calm, and helpful.
- Avoid overly playful or gaming-inspired language in important interactions.
- Image captions/alt text should identify the dish when known without asserting nutrition facts.

---

## 14. Accessibility and Device Behaviour

- Design for common Android phone widths first, including compact screens.
- Support system font scaling without clipping.
- Keep touch targets around 48 dp or larger.
- Maintain adequate contrast in both themes.
- Give important icons and images accessible labels. Decorative images should be excluded from redundant screen-reader announcements.
- Make selected, disabled, error, and focus states distinct.
- Test long Indian food names and regional-language text.
- Do not rely on colour, animation, or image alone to communicate meaning.
- Ensure sticky controls and bottom navigation do not cover scrollable content.
- Ensure peach, blue, orange, and violet accents remain readable against their intended surfaces.
- Support device safe areas, status bars, gesture navigation, and Android font scaling.
- Preserve readable meal descriptions at 360 dp width and on larger system font settings.
- Ensure image placeholders and missing-image states have appropriate accessibility semantics.

---

## 15. Implementation Notes and Token Use

Treat the tokens in Sections 4, 5, and 7 as the shared source of truth. Do not hardcode slightly different versions of the same colour or radius in individual screens.

### 15.1 Token naming

Use a central theme definition with semantic names equivalent to:

```text
color.bg.canvas
color.bg.surface
color.bg.surface.meal
color.bg.surface.elevated
color.bg.surface.control
color.border.subtle
color.border.strong
color.text.primary
color.text.secondary
color.text.muted
color.accent.primary
color.accent.primary.pressed
color.accent.secondary
color.macro.calories
color.macro.protein
color.macro.carbs
color.macro.fat
color.chart.inactive
space.1 ... space.8
radius.control.small
radius.control.medium
radius.card.large
radius.pill
```

### 15.2 Component consistency

- Build reusable components for the app header, energy summary, dotted arc, macro tile, primary CTA, quick-entry action, meal card, food thumbnail, provenance label, and bottom navigation.
- Implement both theme variants for meal cards and secondary controls: Dark uses graphite fills and subtle borders; Light uses white surfaces, fine neutral outlines, and very soft elevation.
- Theme changes should come from semantic tokens rather than per-screen conditional colour literals.
- The same meal-card component should work in Home and Diary, with optional actions depending on context.
- The same food image component should implement aspect ratio, cover crop, corner radius, loading state, missing-image fallback, and accessibility text consistently.
- In Flutter, centralise this behaviour in a reusable food-image widget; use `BoxFit.cover`, `ClipRRect`, a reserved layout size, and a safe error fallback. Avoid scattering image-fit and radius values across screens.
- Keep food image metadata (source, licence, attribution, and cache key) separate from the nutrition record.
- Do not store personal meal photos in the public food catalogue by default.

### 15.3 Offline and media behaviour

- Core food logging, diary, portions, and nutrition calculations must remain useful offline.
- Bundle or cache a curated set of redistributable food thumbnails where feasible.
- If a thumbnail is not cached, use the neutral fallback; never block the user from logging or editing a meal.
- Photo recognition may require network access and must show a clear unavailable/offline state when it cannot run.
- Provide manual food search and correction regardless of photo recognition availability.

---

## 16. MVP Design Priorities

Design and prototype these flows first:

1. Open app → understand today's nutrition.
2. Add meal with text → review parsed foods → adjust portions → save.
3. Add meal with photo → review AI food suggestions → correct food identity and portions → save.
4. Search food → select result → set portion → save.
5. Open diary → edit or re-log a meal.
6. Create a private custom food or personal serving size.
7. Switch between Dark and Light themes.

**Photo recognition is included in the intended MVP, but it is not a dependency of the core experience.** The app must remain useful without it through manual text entry and food search.

---

## 17. Designer and Developer Handoff Deliverables

1. Integration of the finalized AaharNEX logo and Android launcher icon. No new logo design is required.
2. Central Dark and Light colour tokens.
3. Typography and spacing scale.
4. Reusable components and all component states.
5. Food photography guidelines and a licensed image asset inventory.
6. High-fidelity Android screens for the MVP flows in both themes.
7. Clickable prototype for meal logging and diary editing.
8. Empty, loading, image-unavailable, offline, error, and success states.
9. Responsive behaviour for compact and standard Android screens.
10. Handoff notes for spacing, typography, colours, image ratios/cropping, component variants, and interaction behaviour.

---

## 18. Final Design Quality Checklist

Before approving a screen, confirm:

- Does it match the near-black Dark and warm off-white Light reference surfaces?
- Are primary actions peach, and are protein/carbs/fat colours consistent?
- Is the visual hierarchy clear, with calories and meal names easy to scan?
- Does the Home layout follow the reference order and compact spacing?
- Are meal cards photo-led, with square real-food photographs?
- Do food images use `cover`, stable aspect ratios, and consistent rounded corners?
- Are missing images handled with a neutral fallback rather than pixel art, emoji, or food icons?
- Are custom foods protected from being assigned unrelated catalogue photographs?
- Do Flutter image widgets share one implementation for `BoxFit.cover`, clipping, reserved dimensions, loading, caching, and error fallback?
- Are images licensed/approved for use and suitable for offline caching where possible?
- Can a first-time user understand the next action?
- Can someone log a familiar Indian meal quickly?
- Can the user correct a food match and portion?
- Are nutrition values, units, and uncertainty understandable?
- Does the screen work in both Dark and Light themes?
- Are controls at least 48 dp as touch targets?
- Does the core flow remain understandable offline?
- Are there any unnecessary gradients, glows, bright green accents, or decorative red accents?
- Does the bottom navigation avoid covering scrollable content?
- Does the interface remain readable with long food names and larger system text?

---

## Final Design Intent

**AaharNEX should look and feel like the supplied reference screens: a premium, compact, photo-first nutrition tracker with a near-black Dark theme, a warm-white Light theme, bright peach primary actions, clearly differentiated macro colours, subtle outlines, dotted nutrition indicators, and real photographs of Indian and regional foods.**

The interface should make daily nutrition easy to scan and meal logging easy to complete. Photography gives food entries familiarity and visual context; typography, labels, and transparent nutrition data remain the source of truth. The product should feel modern, personal, calm, and trustworthy—not clinical, cluttered, pixel-art-heavy, or gamified.
