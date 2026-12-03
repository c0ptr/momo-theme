;;; momo-light-theme.el --- momo light theme -*- lexical-binding: t; -*-

;;; Commentary:
;; momo 的浅色变体（Open Color 7/8 号色 + 中性蓝灰 50 系）。
;; 配色表与 face 生成逻辑在 momo-themes.el。

;;; Code:

;; 让 `require' 能找到同目录的 momo-themes.el。
(add-to-list 'load-path
             (file-name-directory (or load-file-name buffer-file-name)))
(require 'momo-themes)

(deftheme momo-light
  "A light Emacs theme built on the Open Color palette."
  :family 'momo
  :kind 'color-scheme
  :background-mode 'light)

(momo-themes-set-faces 'momo-light 'light)

(provide-theme 'momo-light)
;;; momo-light-theme.el ends here
