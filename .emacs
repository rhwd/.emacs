;; save frame size & position
(defun my/save-frame-geometry ()
  (when (display-graphic-p)
    (with-temp-file "~/.emacs.d/frame-geometry.el"
      (prin1 `(setq initial-frame-alist
                    '((top . ,(frame-parameter nil 'top))
                      (left . ,(frame-parameter nil 'left))
                      (width . ,(frame-parameter nil 'width))
                      (height . ,(frame-parameter nil 'height))))
             (current-buffer)))))

(defun my/load-frame-geometry ()
  (let ((file "~/.emacs.d/frame-geometry.el"))
    (when (file-exists-p file)
      (load-file file))))

(add-hook 'kill-emacs-hook #'my/save-frame-geometry)
(add-hook 'after-init-hook #'my/load-frame-geometry)

(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu"   . "https://elpa.gnu.org/packages/")))

(package-initialize)

;; theme
(unless (package-installed-p 'darktooth-theme)
  (package-refresh-contents)
  (package-install 'darktooth-theme))
(mapc #'disable-theme custom-enabled-themes)
(load-theme 'darktooth t)

;; indent guides
(unless (package-installed-p 'highlight-indent-guides)
  (package-refresh-contents)
  (package-install 'highlight-indent-guides))
(require 'highlight-indent-guides)
(setq highlight-indent-guides-method 'character)
(add-hook 'prog-mode-hook 'highlight-indent-guides-mode)

;; nerd-icons
(unless (package-installed-p 'nerd-icons)
  (package-install 'nerd-icons))
(require 'nerd-icons)
(setq nerd-icons-font-family "BitstromWera Nerd Font Mono")

;; top bars
(menu-bar-mode 0)
(tool-bar-mode 0)
(tab-bar-mode 0)

;; centaur tab bar
(unless (package-installed-p 'centaur-tabs)
  (package-refresh-contents)
  (package-install 'centaur-tabs))
(require 'centaur-tabs)
(centaur-tabs-mode t)
(setq centaur-tabs-height 32)
(setq centaur-tabs-icon-type 'nerd-icons)
(setq centaur-tabs-set-modified-marker t)
;; centaur-tabs active bar
(setq centaur-tabs-set-icons t)
(setq centaur-tabs-set-bar 'under)
(setq x-underline-at-descent-line t)
(set-face-attribute 'centaur-tabs-active-bar-face nil :background "#dd1219")
(centaur-tabs-mode -1)
(centaur-tabs-mode 1)

;; multiple cursors
(unless (package-installed-p 'multiple-cursors)
  (package-refresh-contents)
  (package-install 'multiple-cursors))
(require 'multiple-cursors)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;; treemacs
(unless (package-installed-p 'treemacs)
  (package-refresh-contents)
  (package-install 'treemacs))
(require 'treemacs)

;; treemacs all-nerd-icons
(unless (package-installed-p 'treemacs-nerd-icons)
  (package-refresh-contents)
  (package-install 'treemacs-nerd-icons))
(require 'treemacs-nerd-icons)
(treemacs-nerd-icons-config)

;; custom set variables
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("75eef60308d7328ed14fa27002e85de255c2342e73275173a14ed3aa1643d545" default))
 '(inhibit-startup-screen t)
 '(package-selected-packages
   '(treemacs-nerd-icons nerd-icons treemacs multiple-cursors darktooth-theme lsp-mode)))

;; custom set faces
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;; https://github.com/Alexander-Miller/treemacs
;; https://github.com/magnars/multiple-cursors.el
;; https://github.com/ema2159/centaur-tabs
;; https://github.com/rainstormstudio/nerd-icons.el
;; https://github.com/emacsfodder/emacs-theme-darktooth
