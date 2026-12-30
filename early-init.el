;; -*- lexical-binding: t; -*-
;; 初始化
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(prefer-coding-system 'utf-8)
(setq inhibit-startup-message t)
(setq initial-major-mode 'fundamental-mode)
(setq-default frame-title-format '("  %f" (:eval (if (buffer-modified-p) "  ✍️"))))
(load-theme 'modus-vivendi-tinted t)
(setq default-frame-alist '((fullscreen . maximized)))
