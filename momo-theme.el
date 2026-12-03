;;; momo-theme.el --- momo dark theme -*- lexical-binding: t; -*-

;;; Commentary:
;; momo 的深色变体（DeepSeek Harness 夜间配色）。
;; 配色表与 face 生成逻辑在 momo-themes.el。

;;; Code:

;; 让 `require' 能找到同目录的 momo-themes.el。
(add-to-list 'load-path
             (file-name-directory (or load-file-name buffer-file-name)))
(require 'momo-themes)

(deftheme momo
  "DeepSeek Harness inspired dark theme."
  :family 'momo
  :kind 'color-scheme
  :background-mode 'dark)

(momo-themes-set-faces 'momo 'dark)

(provide-theme 'momo)
;;; momo-theme.el ends here
