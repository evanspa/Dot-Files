;; Include Homebrew's CA bundle before use-package contacts an archive.
(when (eq system-type 'darwin)
  (let* ((prefixes (delq nil (list (getenv "HOMEBREW_PREFIX") "/opt/homebrew" "/usr/local")))
         (bundle (locate-file "etc/ca-certificates/cert.pem" prefixes)))
    (when bundle
      (require 'gnutls)
      (add-to-list 'gnutls-trustfiles bundle))))

(use-package paredit
  :ensure t
  :hook ((clojure-mode cider-repl-mode) . paredit-mode)
  :config
  ;; Let Paredit handle delimiters in buffers where Prelude enabled Smartparens.
  (add-hook 'paredit-mode-hook
            (lambda ()
              (when (and paredit-mode (bound-and-true-p smartparens-mode))
                (smartparens-mode -1)))))

(add-hook 'cider-repl-mode-hook 'rainbow-mode)

(add-hook 'prog-mode-hook 'rainbow-mode)

;; https://emacs.stackexchange.com/a/44690
(require 'recentf)
(recentf-mode 1)
(setq recentf-max-menu-items 25)
(global-set-key (kbd "C-x C-r") 'recentf-open-files)

(setf (alist-get 'fullscreen initial-frame-alist) 'maximized)

;; zoom in/out
(global-set-key (kbd "C-+") 'text-scale-increase)
(global-set-key (kbd "C--") 'text-scale-decrease)

;; Clojure
(setq nrepl-log-messages t)

;;; Mac cmd key for meta
(setq mac-command-key-is-meta t
      mac-command-modifier 'meta)

(prelude-treesit-auto-mode "\\.tsx\\'" 'tsx 'tsx-ts-mode 'js-jsx-mode)

(add-hook 'org-mode-hook 'turn-on-auto-fill)

;; Trust LendingTree corporate CA bundle for Emacs HTTPS/GnuTLS.
(setenv "NODE_EXTRA_CA_CERTS"
        (expand-file-name "~/lendingtree-ca-bundle.pem"))
(require 'gnutls)
(let ((ca-file (expand-file-name "~/lendingtree-ca-bundle.pem")))
  (when (file-readable-p ca-file)
    (add-to-list 'gnutls-trustfiles ca-file)))
