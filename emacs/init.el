
;; Raise the garbage collector threshold during startup, then restore a moderate value
(setq gc-cons-threshold (* 100 1024 1024))
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 20 1024 1024))))

;; Disable graphical interface components
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Register the modules directory in the load path
(add-to-list 'load-path (expand-file-name "modules" user-emacs-directory))

;; Load modules in dependency order
(require 'my-general)
(require 'my-identity)
(require 'my-packages)
(require 'my-functions)
