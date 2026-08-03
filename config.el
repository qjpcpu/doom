;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'tsdh-dark)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.



(map! :leader
      :desc "go to line"
      "y" #'goto-line)
(map! :leader
      :desc "go to char"
      "Y" #'avy-goto-char)

(map! :after evil-states
      :map evil-insert-state-map
      "C-k" nil)
(map! :after evil-states
      :map evil-insert-state-map
      "C-n" nil)
(map! :after evil-states
      :map evil-insert-state-map
      "C-p" nil)
(map! :after evil-states
      :map evil-insert-state-map
      "C-y" nil)
(map! :after evil-states
      :map evil-insert-state-map
      "C-x C-s" nil)
(map! :after evil-states
      :map evil-motion-state-map
      "C-e" nil)
(map! :after evil-states
      :map evil-motion-state-map
      "C-y" nil)
(map! :after evil-states
      :map evil-normal-state-map
      "C-n" nil)
(map! :after evil-states
      :map evil-normal-state-map
      "C-p" nil)
(map! :after go-mode
      :map go-mode-map
      "C-c C-j" #'lsp-find-definition
      :n "g d" #'godef-jump)
(map! :after rustic
      :map rustic-mode-map
      "C-c C-j" #'lsp-find-definition
      :n "g d" #'lsp-find-definition)
(map! "<s-escape>" #'other-frame)

;; batch copy
(defun my-batch-copy ()
  "Set mark and goto line."
  (interactive)
  (beginning-of-line)
  (call-interactively 'set-mark-command)
  (avy-goto-line-below)
  (end-of-line)
  (call-interactively 'kill-ring-save))

(defun my-batch-copy-location ()
  "Copy current file path and selected line range."
  (interactive)
  (unless (buffer-file-name)
    (error "Couldn't find filename in current buffer"))
  (beginning-of-line)
  (let ((start-line (line-number-at-pos))
        end-line)
    (avy-goto-line-below)
    (setq end-line (line-number-at-pos))
    (let* ((range-start (min start-line end-line))
           (range-end (max start-line end-line))
           (path (file-truename (buffer-file-name)))
           (output (format "%s:L%d-L%d" path range-start range-end)))
      (kill-new output)
      (message "Copied: %s" output))))

(defun my-batch-comment ()
  "Comment region."
  (interactive)
  (beginning-of-line)
  (call-interactively 'set-mark-command)
  (avy-goto-line-below)
  (end-of-line)
  (call-interactively 'comment-or-uncomment-region))

(map! :leader
      :desc "comment region"
      ";" #'my-batch-comment)

(map! :leader
      :desc "copy path:line-range"
      "c" #'my-batch-copy-location)

(map! :leader
      :desc "copy region"
      "C" #'my-batch-copy)

;; batch del
(defun my-batch-del ()
  "Set mark and goto line."
  (interactive)
  (beginning-of-line)
  (call-interactively 'set-mark-command)
  (avy-goto-line-below)
  (end-of-line)
  (call-interactively 'kill-region))
(map! :leader
      :desc "kill region"
      "d" #'my-batch-del)

(defun my/read-lines (filePath)
  "Return a list of lines of a file at filePath."
  (with-temp-buffer
    (insert-file-contents filePath)
    (split-string (buffer-string) "\n" t)))

(defun my/projectile-get-relative-path ()
  "Copy the current buffer's relative path."
  (if-let (filename (or (buffer-file-name (buffer-base-buffer))
                        (bound-and-true-p list-buffers-directory)))
               (kill-new (abbreviate-file-name
                              (file-relative-name filename (doom-project-root))
                            ))
    (error "Couldn't find filename in current buffer"))
  )

(defun my/projectile-get-go-package()
  "Get go package of current file."
  (interactive)
  (let ((pkg (string-join
       (list
         (car (cdr
            (split-string
                     (car (my/read-lines (string-join (list (projectile-project-root) "go.mod")))) " ")))
         (string-trim-right
          (file-name-directory (my/projectile-get-relative-path)) "/"))
       "/")))
    (message "current file package %s" pkg)
    (kill-new (string-join (list "\"" pkg "\"")) 't)
    ))

(defun my/projectile-get-rust-module-path ()
  "Copy the current crate-relative Rust module path."
  (interactive)
  (unless (buffer-file-name)
    (error "Couldn't find filename in current buffer"))
  (let* ((file (file-truename (buffer-file-name)))
         (crate-root (locate-dominating-file (file-name-directory file) "Cargo.toml"))
         (src-directory (and crate-root (expand-file-name "src/" crate-root))))
    (unless crate-root
      (error "Couldn't find Cargo.toml for current file"))
    (unless (file-in-directory-p file src-directory)
      (error "Current file is not under the crate src directory"))
    (let* ((relative-file (file-relative-name file src-directory))
           (components (split-string (file-name-sans-extension relative-file) "/" t))
           (module-components
            (if (string= (car (last components)) "mod")
                (butlast components)
              components))
           (module-components
            (if (and (= (length module-components) 1)
                     (member (car module-components) '("lib" "main")))
                nil
              module-components))
           (path (if module-components
                     (concat "crate::" (string-join module-components "::"))
                   "crate")))
      (kill-new path)
      (message "Copied Rust module path: %s" path))))

(with-eval-after-load 'lsp-mode
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]gen\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]pkg\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]third\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]test\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]chart\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]client\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]static\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]output\\'"))

(xterm-mouse-mode -1)
(remove-hook 'tty-setup-hook #'xterm-mouse-mode)

(defun my/copy-file-path-line-word ()
  "Copy current file path, line number, and word at point to the clipboard."
  (interactive)
  (let* ((filename (buffer-file-name))
         (path (if filename
                   (file-truename filename)
                 (buffer-name)))
         (line (line-number-at-pos))
         (word (thing-at-point 'word t))
         (output (if word
                     (format "%s:L%d:%s" path line word)
                   (format "%s:L%d" path line))))
    (kill-new output)
    (message "Copied: %s" output)))

(map! :leader
      :desc "copy path:line:word"
      "f l" #'my/copy-file-path-line-word)
