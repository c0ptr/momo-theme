# momo-theme

[![Emacs](https://img.shields.io/badge/Emacs-29.1%2B-7B5EA7?logo=gnu-emacs&logoColor=white)](#requirements)
[![License: GPL v3](https://img.shields.io/badge/license-GPLv3-4DABF7.svg)](LICENSE)
[![Palette: Open Color](https://img.shields.io/badge/palette-Open%20Color-4DABF7.svg)](https://yeun.github.io/open-color/)

**A day/night Emacs theme pair colored from the syntax palette of DeepSeek Harness.**

`momo` (dark) and `momo-light` (light) are two first-class Custom themes generated
from a single palette-driven face builder. The syntax colors come from the Shiki
theme DeepSeek Harness uses for code, which is itself built on
[Open Color](https://yeun.github.io/open-color/); the neutrals come from the
harness's `neutral-bluish` scale.

![momo and momo-light preview](preview.png)

*Illustration rendered from the actual palettes and face mapping — not an Emacs screenshot.*

## Features

- **Two variants, one family.** `momo` and `momo-light` both declare
  `:family 'momo`, so `M-x theme-choose-variant` (or `M-x toggle-theme`) cycles
  between them without touching your other themes.
- **Palette-driven.** Colors live in two alists (`momo-themes-dark`,
  `momo-themes-light`); every face references a palette key, so the variants can
  never drift apart.
- **249 faces.** Font-lock and tree-sitter, Org, Markdown, Magit, diff /
  diff-hl, Flymake / Flycheck / Flyspell, compilation, Vertico / Corfu /
  Company, which-key, doom-modeline, dashboard, Dired, Info / helpful, Eshell
  and ANSI colors.
- **Emacs-native.** No font-family or height overrides, no `:inverse-video`,
  flat chrome, `:extend` on full-width faces (`region`, `hl-line`, diff, Org
  blocks).
- **Day/night friendly.** Works with the macOS light/dark appearance
  (including the system's automatic sunset switching); see
  [Automatic day/night](#automatic-daynight).

## Requirements

- Emacs **29.1** or newer. The theme uses `font-lock-number-face`,
  `font-lock-punctuation-face`, `font-lock-function-call-face`, `:extend` and
  `child-frame-border`.

## Installation

### Manual

Clone the repository somewhere Emacs can find it:

```sh
git clone https://github.com/<your-name>/momo-theme.git ~/.emacs.d/themes/momo-theme
```

```elisp
(add-to-list 'custom-theme-load-path
             (expand-file-name "~/.emacs.d/themes/momo-theme"))
(load-theme 'momo t)          ; dark
;; (load-theme 'momo-light t) ; light
```

The three files must stay together: each theme file adds its own directory to
`load-path` and loads the shared `momo-themes.el`.

If the repository already lives in a directory on `custom-theme-load-path`
(for example your `custom-theme-directory`), the `add-to-list` is unnecessary
and `M-x load-theme` finds both variants out of the box.

## Usage

| Command | Purpose |
| --- | --- |
| `M-x load-theme RET momo RET` | Load the dark variant. |
| `M-x load-theme RET momo-light RET` | Load the light variant. |
| `M-x theme-choose-variant` | Cycle between `momo` and `momo-light`. |
| `M-x customize-themes` | Pick either variant from the Customize UI. |

To start with the theme:

```elisp
(load-theme 'momo t)   ; t = skip the confirmation prompt
```

`load-theme` enables a theme without disabling others; if you switch variants
by hand you may want to wrap it:

```elisp
(defun my-load-momo (variant)
  "Load momo VARIANT, replacing the currently active theme."
  (interactive "STheme: ")
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme variant t))
```

## Automatic day/night

The two variants are independent themes, so any scheduler can drive them. On
macOS you can follow the system appearance, which also means macOS's own
"Auto" setting (sunset/sunrise) is respected:

```elisp
(defun momo--system-dark-p ()
  "Return non-nil when the operating system is in dark mode."
  (if (eq system-type 'darwin)
      (string= "Dark"
               (string-trim
                (shell-command-to-string
                 "defaults read -g AppleInterfaceStyle 2>/dev/null")))
    (let ((hour (string-to-number (format-time-string "%H"))))
      (or (>= hour 18) (< hour 7)))))

(defun momo-sync-appearance ()
  "Load the momo variant that matches the current system appearance."
  (interactive)
  (let ((theme (if (momo--system-dark-p) 'momo 'momo-light)))
    (unless (memq theme custom-enabled-themes)
      (mapc #'disable-theme custom-enabled-themes)
      (load-theme theme t))))

(momo-sync-appearance)
(run-with-timer 60 60 #'momo-sync-appearance)
```

On macOS the frame's title bar can follow along as well:

```elisp
(set-frame-parameter nil 'ns-appearance
                     (if (momo--system-dark-p) 'dark 'light))
```

The timer re-applies the appearance every minute; drop it (or guard it with
your own "manual override" flag) if you want hand-picked themes to stick.

## Palettes

Syntax colors (Open Color scale in brackets):

| Role | `momo` (dark) | `momo-light` |
| --- | --- | --- |
| keyword | `#faa2c1` [pink 3] | `#d6336c` [pink 7] |
| function | `#b197fc` [violet 3] | `#6741d9` [violet 8] |
| constant / number / type | `#4dabf7` [blue 4] | `#1c7ed6` [blue 7] |
| string | `#69db7c` [green 4] | `#2f9e44` [green 8] |
| string expression | `#8ce99a` [green 3] | `#2b8a3e` [green 9] |
| escape / regexp (DSH parameter) | `#ffa94d` [orange 4] | `#e8590c` [orange 8] |
| comment | `#adb5bd` [gray 5] | `#868e96` [gray 6] |
| punctuation / operator | `#ced4da` [gray 4] | `#495057` [gray 7] |
| link | `#74c0fc` [blue 3] | `#1971c2` [blue 8] |

UI neutrals (harness `neutral-bluish` scale):

| Role | `momo` (dark) | `momo-light` |
| --- | --- | --- |
| background | `#151517` [950] | `#f9fafb` [50] |
| panel | `#1b1b1c` [900] | `#f1f3f5` [75] |
| hover | `#232324` [875] | `#ebeef2` [100] |
| selection | `#2c2c2e` [850] | `#e1e5ee` [200] |
| border | `#353638` [800] | `#cfd3d6` [300] |
| foreground | `#f9fafb` [50] | `#0f1115` [1000] |

Diff backgrounds are the syntax accents blended onto the page background.

## Face coverage

- **Font-lock / tree-sitter:** keyword, builtin, function (name + call),
  variable (name + use), type, constant, number, string, doc, comment,
  preprocessor, operator, punctuation, bracket, delimiter, escape, regexp
  groups, property (name + use), negation, warning.
- **UI:** `default`, `region`, `hl-line`, `fringe`, line numbers, mode line,
  header line, tab bar / tab line, window dividers, scroll bar, tooltip,
  minibuffer prompt, isearch / lazy highlight, show-paren, link, shadow, error /
  warning / success.
- **Packages:** Org (headings, todo, blocks, agenda), Markdown (headings, code,
  links), Magit, diff-mode, diff-hl, Flymake, Flycheck, Flyspell,
  compilation, Vertico, Corfu, Company, which-key, helpful, doom-modeline,
  dashboard, Dired, Info, Eshell, `ansi-color`.

## Customization

- **Change the palette.** Edit the `momo-themes-dark` / `momo-themes-light`
  alists in `momo-themes.el`; all faces are generated from them.
- **Override a few faces.** After loading the theme, use
  `M-x customize-face` or put `custom-set-faces` in your init — those settings
  live in the `user` theme and survive `load-theme`.
- **Use only one variant.** Just load the one you like; nothing forces the pair.

## Notes

- Emacs has no separate face for function parameters, so parameters use the
  default foreground. DeepSeek Harness paints them orange; here orange is used
  for escape sequences and regexp groups instead.
- Colors are plain sRGB hex values. On macOS they are color-managed by the
  system, so P3 displays render them correctly.
- The theme does not change font families, font sizes, or line heights.

## Credits

- Syntax colors and neutral scale: the code-highlighting theme of
  [DeepSeek Harness](https://deepseek.com/) (Shiki `css-variables`), which
  uses the [Open Color](https://yeun.github.io/open-color/) palette.
- This project is not affiliated with DeepSeek.

## License

[GPL-3.0](LICENSE) © momo-theme contributors.
