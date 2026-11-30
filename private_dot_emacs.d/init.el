;; -*- lexical-binding: t; -*-

(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror 'nomessage)

(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(load-theme 'modus-vivendi t)

(electric-pair-mode 1)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(which-key-mode 1)

(use-package magit
  :ensure t
  :bind (("C-x g" . magit-status)))
