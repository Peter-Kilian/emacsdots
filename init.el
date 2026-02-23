;;; -*- lexical-binding: t; -*-

(require 'package)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(package-initialize)

(defvar my-custom-emacs-dir "~/.emacs.d")
(defvar my-custom-lisp-dir (expand-file-name "lisp" my-custom-emacs-dir))

(unless (file-directory-p my-custom-lisp-dir)
  (make-directory my-custom-lisp-dir))

(add-to-list 'load-path my-custom-lisp-dir)

(eval-and-compile
  (require 'no-littering))

(require 'exec-path-from-shell)
(exec-path-from-shell-initialize)

(setq make-backup-files t)
(setq version-control t)
(setq kept-new-versions 10)
(setq kept-old-versions 0)
(setq delete-old-versions t)
(setq backup-by-copying t)

(setq backup-directory-alist
      `((".*" . ,(no-littering-expand-var-file-name "backup/"))))

(setq auto-save-file-name-transforms
      `((".*" ,(no-littering-expand-var-file-name "auto-save/") t)))

(require 'fontaine)
(load-theme 'modus-operandi :no-confirm)

(setq fontaine-presets
      '((regular
	 :default-height 100)
	(t
	 :default-family "Google Sans Code")))

(fontaine-set-preset 'regular)

(tool-bar-mode -1)
(scroll-bar-mode -1)
(horizontal-scroll-bar-mode -1)

(use-package company
  :ensure t
  :hook (after-init-hook . global-company-mode))

(use-package vterm
  :ensure t)

(provide 'init)

;;; init.el ends here
