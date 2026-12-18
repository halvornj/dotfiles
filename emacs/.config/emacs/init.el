;;; -*- lexical-binding: t -*-


(require 'package)
(add-to-list 'package-archives
                                '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(setq use-package-always-ensure t)

(setq custom-file (locate-user-emacs-file "custom.el")) (load custom-file t)

;;machine-spesific settings
;; these include paths for agenda and similar files,
;; and machine-relevant captures
(load (expand-file-name "local.el" user-emacs-directory) :noerror :nomessage)
 
(use-package jetbrains-darcula-theme
  :config
  (load-theme 'jetbrains-darcula t))

(use-package dashboard :ensure t)
(dashboard-setup-startup-hook)
(setq initial-buffer-choice (lambda () (get-buffer-create dashboard-buffer-name)))
(setq dashboard-display-icons-p t)     ; display icons on both GUI and terminal
(setq dashboard-icon-type 'nerd-icons) ; use `nerd-icons' package
(setq dashboard-center-content t)
(setq dashboard-vertically-center-content t)

;; !IMPORTANT! run M-x nerd-icons-install-fonts.
(use-package nerd-icons :ensure t)
(setq nerd-icons-color-icons nil) ;; disable color icons.
(use-package nerd-icons-dired :ensure t) ;; icons for dired
(add-hook 'dired-mode-hook #'nerd-icons-dired-mode)

;; (global-hl-line-mode)

;;(set-face-attribute 'default nil :family "JetBrainsMono Nerd Font")
;;(add-to-list 'default-frame-alist
;;	     '(font . "JetbrainsMono Nerd Font-12"))

(tool-bar-mode 0)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode 1)
(setq auto-save-default nil)
(setq sgml-quick-keys 'close)

(use-package simple-httpd :ensure t)

(use-package magit :ensure t)

(define-key global-map (kbd "C-c g") 'magit-status)

;; modeline
(use-package doom-modeline :ensure t)
(doom-modeline-mode 1)
;;(setq doom-modeline-major-mode-icon 0)
;; (setq doom-modeline-major-mode-color-icon nil)


;; dired auto-readme
(use-package dired-auto-readme :ensure t)
(setq dired-auto-readme-file '("manifest\\W" ;; lets exclude manifest.jar
                               "readme\\.\\(org\\|rst\\|md\\|markdown\\)"))
(add-hook 'dired-mode-hook 'dired-auto-readme-mode)

;; dired git info
(use-package dired-git-info :ensure t)
(add-hook 'dired-after-readin-hook 'dired-git-info-auto-enable)

;; org mode
;; (setq org-startup-folded t)



(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )


;; LaTeX
(use-package pdf-tools :ensure t)
(use-package auctex :ensure t)
(setq +latex-viewers '(pdf-tools))


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(TeX-view-program-selection
   '(((output-dvi has-no-display-manager) "dvi2tty")
     ((output-dvi style-pstricks) "dvips and gv") (output-dvi "xdvi")
     (output-pdf "PDF Tools") (output-html "xdg-open")))
 '(package-selected-packages
   '(## auctex dashboard dired-auto-readme dired-git-info doom-modeline
	 inhibit-mouse jetbrains-darcula-theme
	 magit nerd-icons-dired org-modern pdf-tools
	simple-httpd)))


;; Mouse inhibition
(use-package inhibit-mouse
  :custom
  ;; Disable highlighting of clickable text such as URLs and hyperlinks when
  ;; hovered by the mouse pointer.
  (inhibit-mouse-adjust-mouse-highlight t)

  ;; Disables the use of tooltips (show-help-function) during mouse events.
  (inhibit-mouse-adjust-show-help-function t)

  :init
  (if (daemonp)
      (add-hook 'server-after-make-frame-hook #'inhibit-mouse-mode)
    (inhibit-mouse-mode 1)))


;; org
(with-eval-after-load 'org (global-org-modern-mode))
(setq org-tag-alist '(("arch" . ?a) ("server" . ?s) ("windows" . ?w) ("laptop" . ?l))) 
(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)
(setq org-agenda-include-diary t)

;; cookbook!
(use-package org-chef
  :ensure t)


;;LSP
;; In-buffer completion popup (works in the C-c ' buffer and in normal .el files)
(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)            ; show the popup automatically while typing
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  :init (global-corfu-mode))

;; Better minibuffer completion for M-x, describe-function, etc.
(use-package vertico :ensure t :init (vertico-mode))
(use-package marginalia :ensure t :init (marginalia-mode))   ; docstrings next to candidates
(use-package orderless
  :ensure t
  :custom (completion-styles '(orderless basic)))

;; Error checking for Elisp
(add-hook 'emacs-lisp-mode-hook #'flymake-mode)
;; Org's C-c ' buffers aren't real files, so stop checkdoc nagging about file headers there
(add-hook 'org-src-mode-hook
          (lambda ()
            (when (derived-mode-p 'emacs-lisp-mode)
              (remove-hook 'flymake-diagnostic-functions #'elisp-flymake-checkdoc t))))

;; Keep paren-depth readable
(use-package rainbow-delimiters
  :ensure t
  :hook (emacs-lisp-mode . rainbow-delimiters-mode))

;; Org source-block comfort
(setq org-src-window-setup 'current-window        ; C-c ' opens the block in the current window
      org-edit-src-content-indentation 0)


(use-package eglot
  :ensure nil
  :hook (csharp-mode . eglot-ensure))


;; pele (mermaid in org)
(use-package pele
  :load-path "./pele/pele.el")
(add-hook 'org-mode-hook #'pele-org-mode)

