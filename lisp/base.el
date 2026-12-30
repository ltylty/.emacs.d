;; -*- lexical-binding: t; -*-
(use-package emacs :defer 0.1
  :custom
  (use-short-answers t)
  (completion-ignore-case t)
  (treesit-enabled-modes t)
  (tab-width 4)                    ; Set tab width to 4 spaces
  (indent-tabs-mode nil)           ; Use spaces instead of tabs
  (tab-always-indent 'complete)    ; TAB 先缩进，若已缩进则尝试补全
  :config
  (winner-mode)
  (save-place-mode)
  (savehist-mode)
  (global-auto-revert-mode)
  (auto-save-visited-mode)
  (global-hl-line-mode)
  (which-key-mode))

(use-package org :defer t
  :custom
  (org-modules '(org-tempo))
  (org-log-done 'time)
  (org-todo-keywords
   '((sequence "TODO(t)" "START(s)" "WAITING(w)" "|" "DONE(d)" "KILL(k)")))
  (org-todo-keyword-faces '(("KILL" . "gray")))
  (org-priority-faces '((?A . org-todo)
			            (?B . org-warning)
			            (?C . org-done))))

(use-package recentf :defer t
  :custom
  (recentf-max-saved-items 300)
  :hook (after-init . recentf-mode))

(use-package avy :ensure t :defer t)

(use-package consult :ensure t :defer t
  :init
  ;; Use Consult to select xref locations with preview
  (setq xref-show-xrefs-function #'consult-xref
	    xref-show-definitions-function #'consult-xref)
  :config
  ;; Windows 下进程参数按系统 ANSI 代码页传递，rg 输出又是 UTF-8。
  ;; 解码用 utf-8、编码用 locale，避免 consult-ripgrep 搜中文乱码/搜不到。
  (when (eq system-type 'windows-nt)
    (add-to-list 'process-coding-system-alist
                 (cons "rg" (cons 'utf-8 locale-coding-system)))))

(use-package vertico :ensure t :defer t
  :custom
  (vertico-cycle t)
  :hook (after-init . vertico-mode)
  :config
  (add-hook 'minibuffer-setup-hook #'vertico-repeat-save))

(use-package orderless :ensure t :defer t
  :init
  (setq completion-styles '(substring orderless flex)))

(use-package marginalia :ensure t :defer t
  :hook (after-init . marginalia-mode))

(use-package embark :ensure t :defer t
  :bind
  (:map minibuffer-mode-map
	("C-c C-e" . embark-export)
	("C-c C-a" . embark-act)))

(use-package embark-consult :ensure t :after (embark consult))

(use-package wgrep :ensure t :defer t
  :bind
  (:map grep-mode-map ("C-x C-q" . wgrep-change-to-wgrep-mode))
  :config
  (setq wgrep-auto-save-buffer t))

(use-package company :ensure t :defer t
  :hook (after-init . global-company-mode)
  :config
  (setq company-backends '((company-capf company-dabbrev-code))
        company-transformers '(company-sort-by-occurrence)
	    company-global-modes '(not shell-mode eshell-mode org-mode agent-shell-mode)
	    company-minimum-prefix-length 1
	    company-dabbrev-code-ignore-case t
	    company-dabbrev-code-modes t
	    company-dabbrev-code-everywhere t
	    company-dabbrev-code-completion-styles '(substring flex)))

(use-package company-box :ensure t :defer t
  :hook (company-mode . company-box-mode))

(use-package completion-preview :defer t
  :custom (completion-preview-minimum-symbol-length 2)
  :hook ((shell-mode . completion-preview-mode) (eshell-mode . completion-preview-mode)))

(use-package undo-fu-session :ensure t :defer t
  :custom (undo-fu-session-compression nil)
  :hook (after-init . undo-fu-session-global-mode))

(use-package nyan-mode :ensure t :defer t
  :hook (window-setup . nyan-mode))

(use-package doom-modeline :ensure t :defer t
  :hook (window-setup . doom-modeline-mode))

(use-package dashboard :ensure t :defer t
  :custom (dashboard-items '((recents   . 10)
                             (projects  . 5)))
  :hook (window-setup . dashboard-open))
