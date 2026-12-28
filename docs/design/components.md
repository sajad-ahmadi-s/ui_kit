# Ui Design Kit — Components Extraction

Source of truth: `Ui Design Kit (standalone).html`  
Source SHA-256: `fc072197b47e708ec28cf758bf72a01563b6f77fb0fa79794a98b4855b2265b2`  
Extraction date: `2026-05-30T09:15:48.458246+00:00`

This file extracts the production UI components from the standalone HTML bundle. It intentionally does **not** create Dart or Flutter files. It preserves CSS variable names and exact numeric/style values so the Flutter package can implement the same visual system.

## Scope

### Production components to implement

`Icon`, `Button`, `IconButton`, `Segmented`, `Pill`, `CountBadge`, `Tag`, `Avatar`, `AvatarGroup`, `Input`, `Textarea`, `Select`, `Checkbox`, `Radio`, `Toggle`, `Slider`, `Stepper`, `Eyebrow`, `Spinner`, `Card`, `StatCard`, `Tabs`, `Breadcrumb`, `Pagination`, `ProgressBar`, `Ring`, `Banner`, `Toast`, `Tooltip`, `EmptyState`, `Skeleton`, `Modal`, `DropdownMenu`, `Accordion`, `KeyValue`, `Table`, `ListItem`.

### Helper/demo components present but not recommended for app package

`Section`, `Sub`, `Demo`, `Grid`, `TokenSwatch`, `App`, `ThemePicker`, `TweaksPanel`, and all `Tweak*` components are used by the design-kit reference page or editor panel. They are not core Ui product UI components.

### Known gap

`AppShell` is mentioned in the developer notes of the reference page, but no `AppShell` function is present in this HTML bundle. Treat it as **missing from HTML**, not as an extracted component.

## Shared conventions

- Components use CSS variables from `design_tokens.json`; avoid hardcoding values in implementation unless the original component hardcodes them.
- Body font: `var(--font-body)`.
- Display font: `var(--font-display)`.
- Mono/data font: `var(--font-mono)`.
- Focus style: `outline: 2px solid var(--ai-4); outline-offset: 2px` from global `:focus-visible`.
- AI/spectrum accent is reserved for intelligence/AI moments.
- Icon system: 24×24 grid, default size `18`, default stroke `1.6`, round line caps and joins.

---

## Component details

### Icon

Signature: `function Icon({ kind, size = 18, stroke = 1.6, style })`

Base SVG props:

```json
{
  "width": "size",
  "height": "size",
  "viewBox": "0 0 24 24",
  "fill": "none",
  "stroke": "currentColor",
  "strokeWidth": "stroke",
  "strokeLinecap": "round",
  "strokeLinejoin": "round"
}
```

Icon paths are exported in `design_tokens.json.icon_set.icons`. The reference icon grid documents these icons:

`home, chat, team, doc, pulse, rocket, cog, help, lock, arrow-r, arrow-l, plus, minus, copy, pencil, trash, mic, send, upload, download, search, bell, phone, sparkle, down, up, right, left, play, eye, globe, logout, x, check, check-circ, alert, info, star, calendar, filter, grid, list, dots, folder, credit, link, activity, book, bars, refresh, stopwatch, bolt, mail, shield, shield-check, shield-off, dollar, flask, flame, cake, crown, heart, clipboard, headphones, circle, clock, chair, grip, arrival, phone-in, phone-out`

Additional icon cases present in the source but not shown in the reference grid may still be available in `design_tokens.json.icon_set.icons`.

### Cards

Compose `UiContentSurface`, `UiKeyValueList`, and `UiStatusLabel` with app-provided content. See [Composing cards](chat_cards.md).

### Button

Signature: `function Button({ children, onClick, size = 'md', variant = 'primary', icon, iconLeft, disabled, loading, style })`

Sizes:

| Size | Padding | Font size |
|---|---:|---:|
| `sm` | `8px 15px` | `13` |
| `md` | `11px 20px` | `14` |
| `lg` | `14px 28px` | `15` |

Variants:

| Variant | Background | Text | Border | Shadow |
|---|---|---|---|---|
| `primary` | `var(--sage-0)` | `#fff` | `1px solid var(--sage-0)` | `var(--sh-btn)` |
| `secondary` | `var(--cream-1)` | `var(--ink-1)` | `1px solid var(--cream-shadow)` | `none` |
| `ghost` | `transparent` | `var(--ink-2)` | `1px solid transparent` | `none` |
| `gold` | `var(--gold)` | `#fff` | `1px solid var(--gold)` | `0 10px 22px -12px rgba(192,137,46,0.6)` |
| `danger` | `var(--cream-1)` | `var(--terracotta)` | `1px solid var(--terracotta-tint)` | `none` |

Base style:

- `fontWeight: 600`
- `fontFamily: var(--font-body)`
- `borderRadius: var(--r-pill)`
- `display: inline-flex`
- `alignItems: center`
- `gap: 8`
- `whiteSpace: nowrap`
- `transition: transform var(--dur-fast), box-shadow var(--dur-fast)`

States/behavior:

- Disabled/loading disables the button.
- Disabled opacity: `0.4`; cursor: `not-allowed`.
- Hover transform: `translateY(-1px)` when not disabled.
- Loading shows `Spinner(size=14)`. Spinner color is `#fff` for `primary` and `gold`; otherwise `var(--ink-2)`.
- `iconLeft` and trailing `icon` use `Icon size=15 stroke=2`.

### IconButton

Signature: `function IconButton({ icon, onClick, active, size = 36, title })`

- Width/height: `size`.
- Shape: circular, `borderRadius: 50%`.
- Background: active `var(--sage-0)`, hover `var(--cream-0)`, default `var(--cream-1)`.
- Border: `1px solid var(--cream-2)`.
- Color: active `#fff`, default `var(--ink-2)`.
- Icon size: `size * 0.44`, stroke `1.8`.
- Transition: `background var(--dur-fast)`.

### Segmented

Signature: `function Segmented({ options, value, onChange })`

Container:

- `display: inline-flex`
- `gap: 4`
- `background: var(--cream-0)`
- `borderRadius: var(--r-pill)`
- `padding: 4`
- `border: 1px solid var(--cream-2)`

Segment button:

- Padding: `7px 15px`
- Font size: `13`
- Font weight: `600`
- Border radius: `var(--r-pill)`
- Active background: `var(--cream-1)`
- Inactive background: `transparent`
- Active color: `var(--ink-0)`
- Inactive color: `var(--ink-3)`
- Active shadow: `0 1px 2px rgba(0,0,0,0.08)`
- Gap with optional icon: `7`
- Transition: `all var(--dur-fast)`

### Pill

Signature: `function Pill({ children, tone = 'neutral', dot })`

Base style:

- `display: inline-flex`
- `alignItems: center`
- `gap: 6`
- `padding: 4px 11px`
- `borderRadius: var(--r-pill)`
- `fontSize: 11.5`
- `fontWeight: 600`
- `letterSpacing: 0.01em`
- `whiteSpace: nowrap`

Tones:

| Tone | Background | Foreground |
|---|---|---|
| `neutral` | `var(--cream-0)` | `var(--ink-2)` |
| `success` | `var(--success-tint)` | `var(--success)` |
| `gold` | `var(--gold-tint)` | `#9A6B1E` |
| `warning` | `var(--terracotta-tint)` | `var(--terracotta)` |
| `info` | `var(--info-tint)` | `var(--info)` |
| `ai` | `var(--ai-tint)` | `var(--ai-3)` |

Dot: `6×6`, radius `3`, background equals foreground.

### CountBadge

Signature: `function CountBadge({ children, tone = 'ai' })`

- Tone color: `ai → var(--ai-3)`, `danger → var(--terracotta)`, otherwise `var(--sage-0)`.
- `minWidth: 18`, `height: 18`, `padding: 0 5px`, `borderRadius: 9`.
- Text: `#fff`, font size `10.5`, font weight `700`.
- Layout: inline-flex centered.

### Tag

Signature: `function Tag({ children, onRemove })`

- `display: inline-flex`, `alignItems: center`, `gap: 7`.
- Padding: `5px 8px 5px 12px`.
- Radius: `var(--r-pill)`.
- Font size: `12.5`, weight `500`.
- Color: `var(--ink-1)`.
- Background: `var(--cream-1)`.
- Border: `1px solid var(--cream-2)`.
- Remove button: `16×16`, circular, background `var(--cream-0)`, icon `x` size `10`, stroke `2.2`.

### Avatar

Signature: `function Avatar({ name, hue, size = 36, src })`

- Image avatar: `img`, width/height `size`, radius `50%`, `objectFit: cover`.
- Text avatar: width/height `size`, radius `50%`, background `hue || var(--ink-0)`, text `#fff`.
- Initials: first letters of name words, max 2 chars; fallback `?`.
- Font: `var(--font-display)`, size `size * 0.4`, weight `600`.

### AvatarGroup

Signature: `function AvatarGroup({ people, size = 32, max = 4 })`

- Shows first `max` people.
- Overlap: each item after first has `marginLeft: -size * 0.3`.
- Avatar border: `2px solid var(--cream-1)`.
- Extra count bubble: same `size`, radius `50%`, background `var(--cream-0)`, border `2px solid var(--cream-1)`, color `var(--ink-2)`, font size `size * 0.34`, weight `600`.

### Input

Signature: `function Input({ label, placeholder, value, onChange, icon, mono, hint, error, type = 'text' })`

Label style shared with form controls:

- `display: block`
- `fontSize: 10`
- `color: var(--ink-3)`
- `letterSpacing: 0.16em`
- `fontWeight: 700`
- `marginBottom: 8`
- Label text is uppercased.

Input style:

- Width: `100%`.
- Padding: with icon `11px 16px 11px 40px`, without icon `11px 16px`.
- Background: `var(--cream-1)`.
- Radius: `var(--r-sm)`.
- Font size: `14`.
- Text color: `var(--ink-1)`.
- Font family: `var(--font-mono)` when `mono`, otherwise `var(--font-body)`.
- Border: error `1px solid var(--terracotta)`, focus `1px solid var(--ai-4)`, default `1px solid var(--cream-2)`.
- Focus shadow: `0 0 0 3px rgba(91,141,239,0.15)`.
- Outline: `none`.
- Transition: `border var(--dur-fast), box-shadow var(--dur-fast)`.
- Optional icon: absolute left `14`, color `var(--ink-3)`, `Icon size=16`.
- Hint/error text: font size `11.5`, margin top `6`, error color `var(--terracotta)`, hint color `var(--ink-3)`.

### Textarea

Signature: `function Textarea({ label, placeholder, value, onChange, rows = 3 })`

- Width: `100%`.
- Padding: `12px 16px`.
- Background: `var(--cream-1)`.
- Radius: `var(--r-sm)`.
- Font size: `14`.
- Color: `var(--ink-1)`.
- Font family: `var(--font-body)`.
- Resize: `vertical`.
- Border: focus `1px solid var(--ai-4)`, default `1px solid var(--cream-2)`.
- Focus shadow: `0 0 0 3px rgba(91,141,239,0.15)`.
- Outline: `none`.
- Line height: `1.5`.

### Select

Signature: `function Select({ label, options, value, onChange })`

Trigger:

- Width: `100%`.
- Padding: `11px 14px 11px 16px`.
- Background: `var(--cream-1)`.
- Border: open `1px solid var(--ai-4)`, default `1px solid var(--cream-2)`.
- Radius: `var(--r-sm)`.
- Font size: `14`.
- Color: `var(--ink-1)`.
- Font family: `var(--font-body)`.
- Layout: flex, center aligned, `justifyContent: space-between`.
- Open shadow: `0 0 0 3px rgba(91,141,239,0.15)`.
- Chevron icon: `down`, size `16`, color `var(--ink-3)`.

Dropdown:

- Position: absolute, top `calc(100% + 6px)`, left/right `0`, z-index `20`.
- Background: `var(--cream-1)`.
- Border: `1px solid var(--cream-2)`.
- Radius: `var(--r-md)`.
- Shadow: `var(--sh-3)`.
- Padding: `6`.
- Overflow: hidden.

Option:

- Padding: `9px 12px`.
- Active background: `var(--cream-0)`, otherwise transparent.
- Radius: `var(--r-sm)`.
- Font size: `13.5`.
- Color: `var(--ink-1)`.
- Selected check icon: `check`, size `15`, stroke `2.4`, color `var(--ai-3)`.

### Checkbox

Signature: `function Checkbox({ label, checked, onChange })`

- Label wrapper: inline-flex, gap `10`, cursor pointer, font size `14`, color `var(--ink-1)`.
- Box: `20×20`, radius `6`, background checked `var(--sage-0)`, unchecked `var(--cream-1)`.
- Border: checked `1.5px solid var(--sage-0)`, unchecked `1.5px solid var(--cream-shadow)`.
- Check icon: `check`, size `13`, stroke `3`, color `#fff`.
- Transition: `all var(--dur-fast)`.

### Radio

Signature: `function Radio({ label, checked, onChange })`

- Label wrapper: inline-flex, gap `10`, cursor pointer, font size `14`, color `var(--ink-1)`.
- Outer circle: `20×20`, radius `50%`, background `var(--cream-1)`.
- Border: checked `1.5px solid var(--sage-0)`, unchecked `1.5px solid var(--cream-shadow)`.
- Inner dot: `9×9`, radius `50%`, background `var(--sage-0)`.
- Transition: `all var(--dur-fast)`.

### Toggle

Signature: `function Toggle({ checked, onChange, label })`

- Label wrapper: inline-flex, gap `12`, cursor pointer, font size `14`, color `var(--ink-1)`.
- Track: width `44`, height `26`, radius `13`, padding `3`.
- Track background: checked `var(--ai-3)`, unchecked `var(--cream-shadow)`.
- Track layout: flex; checked `justifyContent: flex-end`, unchecked `flex-start`.
- Track transition: `background 0.2s var(--ease-out)`.
- Thumb: `20×20`, radius `50%`, background `#fff`, shadow `0 1px 3px rgba(0,0,0,0.25)`, transition `all 0.2s var(--ease-out)`.

### Slider

Signature: `function Slider({ value, onChange, min = 0, max = 100, suffix = '' })`

- Container: flex, align center, gap `14`.
- Track wrapper: relative, flex `1`, height `6`.
- Track background: `var(--cream-2)`, radius `3`.
- Fill: height `6`, width based on value percentage, radius `3`, background `var(--grad-spectrum)`.
- Native input: absolute inset `0`, opacity `0`, cursor pointer, height `6`.
- Thumb: absolute, `18×18`, radius `50%`, background `#fff`, border `2px solid var(--ai-3)`, shadow `0 2px 5px rgba(0,0,0,0.2)`.
- Value label: `var(--font-mono)`, size `12`, color `var(--ink-1)`, width `44`, text right.

### Stepper

Signature: `function Stepper({ value, onChange, min = 0, max = 99 })`

- Container: inline-flex, border `1px solid var(--cream-2)`, radius `var(--r-sm)`, overflow hidden, background `var(--cream-1)`.
- Button style: width `38`, height `40`, no border, transparent background, color `var(--ink-2)`, centered.
- Value: width `44`, centered, font `var(--font-mono)`, font size `14`, color `var(--ink-0)`.
- Minus/plus icons: size `15`, stroke `2.2`.

### Eyebrow

Signature: `function Eyebrow({ children, accent })`

- Font size `11`.
- Letter spacing `0.14em`.
- Color: accent `var(--ai-3)`, default `var(--ink-3)`.
- Font weight `600`.
- Uppercase.
- Display flex, align center, gap `9`.
- Accent icon: `sparkle`, size `14`, stroke `1.9`.

### Spinner

Signature: `function Spinner({ size = 18, color = 'var(--ai-3)' })`

- Wrapper: inline-block, width/height `size`.
- SVG animation: `spin 0.7s linear infinite`.
- Background circle: center `12,12`, radius `9`, stroke opacity `0.18`, stroke width `3`, color prop.
- Arc path: `M12 3a9 9 0 0 1 9 9`, stroke width `3`, round cap.

### Card

Signature: `function Card({ children, style, padding = 24, accent, hover })`

- Background: `var(--cream-1)`.
- Border: `1px solid var(--cream-2)`.
- Radius: `var(--r-xl)`.
- Padding: prop default `24`.
- Shadow: hover-active `var(--sh-3)`, otherwise `var(--sh-2)`.
- Position: relative.
- Hover transform: `translateY(-2px)` only when `hover` is true.
- Transition: `all 0.18s var(--ease-out)`.
- Accent: adds `borderTop: 3px solid var(--ai-3)`.

### StatCard

Signature: `function StatCard({ label, value, unit, delta, deltaUp, icon })`

- Built on `Card(padding=22, hover=true)`.
- Header: flex between, margin bottom `16`.
- Label: font size `11`, letter spacing `0.14em`, color `var(--ink-3)`, weight `600`, uppercase.
- Icon tile: `32×32`, radius `8`, background `var(--cream-0)`, border `1px solid var(--cream-2)`, color `var(--ai-3)`, icon size `16`, stroke `1.7`.
- Value: `var(--font-display)`, size `38`, color `var(--ink-0)`, letter spacing `-0.03em`, line height `1`.
- Unit: size `15`, color `var(--ink-3)`.
- Delta: margin top `12`, font size `12.5`, weight `600`, color success when `deltaUp`, otherwise terracotta; icon `up/down`, size `13`, stroke `2.4`; suffix text `vs last week` uses `var(--ink-3)`, weight `400`.

### Tabs

Signature: `function Tabs({ tabs, value, onChange })`

- Container: flex, border bottom `1px solid var(--cream-2)`.
- Tab button: padding `13px 20px`, transparent background, no border, font size `14`, weight `600`, font `var(--font-body)`, gap `8`.
- Active color: `var(--ink-0)`; inactive: `var(--ink-3)`.
- Active bottom border: `2px solid var(--sage-0)`; inactive transparent.
- Count badge: font size `11`, padding `1px 7px`, radius `999`; active background `var(--sage-3)`, active color `var(--ai-3)`; inactive background `var(--cream-0)`, inactive color `var(--ink-3)`.

### Breadcrumb

Signature: `function Breadcrumb({ items })`

- Container: flex, align center, gap `8`, font size `13`.
- Current item: color `var(--ink-0)`, weight `600`, cursor default.
- Previous items: color `var(--ink-3)`, weight `400`, cursor pointer.
- Separator: `right` icon, size `13`, color `var(--ink-4)`.

### Pagination

Signature: `function Pagination({ page, total, onChange })`

Shared page button:

- `minWidth: 34`, `height: 34`, padding `0`.
- Radius: `var(--r-sm)`.
- Border: `1px solid var(--cream-2)`.
- Background: `var(--cream-1)`.
- Color: `var(--ink-2)`.
- Centered inline-flex.

Page number button:

- Width `34`.
- Active background `var(--sage-0)`, active text `#fff`.
- Inactive background `var(--cream-1)`, inactive text `var(--ink-2)`.
- Font: `var(--font-mono)`, size `12.5`, weight `600`.
- Previous/next disabled opacity: `0.4`.

### ProgressBar

Signature: `function ProgressBar({ value, gradient })`

- Track: height `8`, radius `4`, background `var(--cream-2)`, overflow hidden.
- Fill: height `100%`, width value percent, radius `4`.
- Fill background: gradient `var(--grad-spectrum)` when `gradient`, otherwise `var(--sage-0)`.
- Transition: `width 0.6s var(--ease-out)`.

### Ring

Signature: `function Ring({ value = 67, size = 96, label })`

- SVG circular progress, width/height `size`.
- Radius calculation: `(size - 12) / 2`.
- Background circle: stroke `var(--cream-2)`, stroke width `6`.
- Progress circle: linear gradient stops `var(--ai-3)` at 0%, `var(--ai-4)` at 55%, `var(--ai-5)` at 100%; stroke width `6`, round cap; rotates `-90deg`.
- Transition: `stroke-dashoffset 0.6s var(--ease-out)`.
- Center label: `var(--font-display)`, weight `700`, font size `size * 0.28`, color `var(--ink-0)`, letter spacing `-0.03em`; percent suffix size `size * 0.14`, color `var(--ink-3)`.

### Banner

Signature: `function Banner({ tone = 'info', title, children, onClose })`

Tones:

| Tone | Background | Foreground | Icon |
|---|---|---|---|
| `info` | `var(--info-tint)` | `var(--info)` | `info` |
| `success` | `var(--success-tint)` | `var(--success)` | `check-circ` |
| `warning` | `var(--terracotta-tint)` | `var(--terracotta)` | `alert` |
| `ai` | `var(--ai-tint)` | `var(--ai-3)` | `sparkle` |

Base:

- Display flex, gap `14`.
- Padding `14px 16px`.
- Radius `var(--r-md)`.
- Background tone background.
- Border `1px solid {toneForeground}22`.
- Icon size `18`, stroke `1.9`, margin top `1`.
- Title: size `13.5`, weight `700`, color `var(--ink-0)`, margin bottom `2`.
- Body: size `13`, color `var(--ink-1)`, line height `1.5`.
- Close button: transparent, color `var(--ink-3)`, `x` icon size `16`, stroke `2`.

### Toast

Signature: `function Toast({ tone = 'success', title, sub })`

Tones:

| Tone | Foreground | Icon |
|---|---|---|
| `success` | `var(--success)` | `check-circ` |
| `warning` | `var(--terracotta)` | `alert` |
| `ai` | `var(--ai-3)` | `sparkle` |

Base:

- Display flex, align center, gap `13`.
- Padding `13px 18px 13px 14px`.
- Radius `var(--r-lg)`.
- Background `var(--cream-1)`.
- Border `1px solid var(--cream-2)`.
- Shadow `var(--sh-3)`.
- Minimum width `280`.
- Icon circle: `32×32`, radius `50%`, background `var(--cream-0)`, foreground tone color, icon size `17`, stroke `2`.
- Title: size `13.5`, weight `600`, color `var(--ink-0)`.
- Sub: size `12`, color `var(--ink-3)`, margin top `1`.
- Close icon: `x`, size `15`, color `var(--ink-4)`.

### Tooltip

Signature: `function Tooltip({ children, label })`

- Trigger wrapper: relative inline-flex.
- Shows on mouse enter, hides on mouse leave.
- Bubble: absolute, bottom `calc(100% + 8px)`, left `50%`, transform `translateX(-50%)`.
- Background `var(--ink-0)`, text `#fff`.
- Font size `11.5`, weight `500`.
- Padding `6px 10px`.
- Radius `var(--r-sm)`.
- White-space nowrap, z-index `30`, pointer events none.
- Arrow: 5px transparent left/right, 5px top `var(--ink-0)`.

### EmptyState

Signature: `function EmptyState({ icon = 'folder', title, sub, action })`

- Container: flex column, centered, text-align center, padding `40px 24px`.
- Icon tile: `60×60`, radius `16`, background `var(--cream-0)`, border `1px solid var(--cream-2)`, color `var(--ink-3)`, margin bottom `18`.
- Icon size `28`, stroke `1.5`.
- Title: `var(--font-display)`, size `19`, color `var(--ink-0)`, weight `600`.
- Subtitle: size `13.5`, color `var(--ink-3)`, margin top `6`, max width `34ch`, line height `1.5`.
- Action wrapper margin top `20`.

### Skeleton

Signature: `function Skeleton({ w = '100%', h = 14, r = 6 })`

- Width: `w` prop.
- Height: `h` prop.
- Radius: `r` prop.
- Background: `linear-gradient(90deg, var(--cream-2) 25%, var(--cream-0) 50%, var(--cream-2) 75%)`.
- Background size: `200% 100%`.
- Animation: `shimmer 1.4s infinite`.

### Modal

Signature: `function Modal({ title, children, onClose, footer })`

Overlay:

- Position absolute, inset `0`.
- Background `rgba(20,20,30,0.32)`.
- Backdrop filter `blur(3px)`.
- Display flex, centered.
- z-index `50`.
- Border radius inherit.

Dialog:

- Width `min(440px, 90%)`.
- Background `var(--cream-1)`.
- Radius `var(--r-xl)`.
- Shadow `var(--sh-3)`.
- Overflow hidden.

Header:

- Flex between, padding `20px 24px`, border bottom `1px solid var(--cream-2)`.
- Title: no margin, font `var(--font-display)`, size `20`, color `var(--ink-0)`, weight `600`, letter spacing `-0.02em`.
- Close button: `30×30`, circular, background `var(--cream-0)`, color `var(--ink-2)`, icon `x`, size `15`, stroke `2`.

Body: padding `24`, font size `14`, color `var(--ink-1)`, line height `1.55`.

Footer: flex end, gap `10`, padding `16px 24px`, border top `1px solid var(--cream-2)`, background `var(--cream-0)`.

### DropdownMenu

Signature: `function DropdownMenu({ items })`

- Width `200`.
- Background `var(--cream-1)`.
- Border `1px solid var(--cream-2)`.
- Radius `var(--r-md)`.
- Shadow `var(--sh-3)`.
- Padding `6`.
- Divider: height `1`, background `var(--cream-2)`, margin `6px 8px`.
- Item button: width `100%`, flex, gap `11`, padding `9px 11px`, no border, transparent background, radius `var(--r-sm)`, font size `13.5`, color danger `var(--terracotta)` else `var(--ink-1)`.
- Hover item background: `var(--cream-0)`.
- Item icon: size `15`, stroke `1.8`.

### Accordion

Signature: `function Accordion({ items })`

- Container: border `1px solid var(--cream-2)`, radius `var(--r-lg)`, overflow hidden, background `var(--cream-1)`.
- First item no top border; others top border `1px solid var(--cream-2)`.
- Header button: width `100%`, flex between, padding `16px 20px`, no border, transparent background, font `var(--font-body)`, size `14.5`, weight `600`, color `var(--ink-0)`, text left.
- Chevron: `down`, size `16`, color `var(--ink-3)`, rotates `180deg` when open, transition `transform var(--dur-fast)`.
- Content: padding `0 20px 18px`, font size `13.5`, color `var(--ink-2)`, line height `1.6`.

### KeyValue

Signature: `function KeyValue({ rows })`

- Container: flex column.
- Row: flex between, align center, padding `12px 0`; all but last have border bottom `1px solid var(--cream-2)`.
- Key: font size `13`, color `var(--ink-3)`.
- Value: font size `13.5`, color `var(--ink-0)`, weight `500`, font family `var(--font-mono)` when `row.mono`, otherwise inherit.

### Table

Signature: `function Table({ cols, rows })`

- Wrapper: border `1px solid var(--cream-2)`, radius `var(--r-lg)`, overflow hidden, background `var(--cream-1)`.
- Header row: CSS grid columns from `cols[].w || 1fr`, padding `13px 20px`, background `var(--cream-0)`, border bottom `1px solid var(--cream-2)`, font size `10`, letter spacing `0.16em`, color `var(--ink-3)`, weight `700`.
- Data row: grid, padding `14px 20px`, align center, border bottom except last `1px solid var(--cream-2)`, font size `13.5`.
- Cell color: `var(--ink-1)`.
- Alignment uses `cols[].align || left`.

### ListItem

Signature: `function ListItem({ icon, hue, title, sub, right })`

- Container: flex, align center, gap `14`, padding `12px 14px`, radius `var(--r-md)`, border `1px solid var(--cream-2)`, background `var(--cream-1)`.
- Icon tile: `36×36`, radius `9`, background `hue + '1f'` when hue is provided, otherwise `var(--sage-3)`.
- Icon color: `hue || var(--ai-3)`.
- Icon: size `17`, stroke `1.7`.
- Title: font size `13.5`, weight `600`, color `var(--ink-0)`.
- Subtitle: font size `12`, color `var(--ink-3)`, margin top `2`.
- Right slot: arbitrary child component.

---

## Theme system

The standalone bundle defines 10 themes: `paper, sand, mist, sage, lavender, rose, porcelain, midnight, charcoal, obsidian`.

Calling `applyTheme(id)` rewrites the CSS variable block on `:root`. Flutter should mirror this with theme modes or theme data, not by duplicating hardcoded component colors.

Theme-derived variables are available in `design_tokens.json.themes[].derived_css_variables`.

## Reference app sections

The HTML reference page contains these sections:

1. Color tokens
2. Typography
3. Space, radius & elevation
4. Components
5. Iconography
6. Themes
7. For developers

## Implementation notes for Flutter

- Implement a normal Flutter package, not a plugin.
- Map tokens to `Color`, `TextStyle`, spacing constants, radius constants, shadows, and `ThemeExtension`s.
- Keep AI spectrum gradient support for Button/Progress/Ring/AI accents.
- Flutter approximations are likely required for CSS-only effects such as `backdrop-filter: blur(3px)`, `color-mix(...)`, CSS box shadows, and conic gradient glow.
