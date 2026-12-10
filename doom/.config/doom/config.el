(setq doom-font (font-spec :family "Ioskeley Mono" :size 22 :weight 'regular)
      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))

(setq doom-theme 'doom-tokyo-night)

(setq display-line-numbers-type t)

(setq org-directory "~/org/")

(setq projectile-project-search-path '("~/Documentos/Proyectos/"))

(add-to-list 'exec-path (expand-file-name "~/.local/bin"))
(setenv "PATH" (concat (expand-file-name "~/.local/bin") ":" (getenv "PATH")))

(setq lsp-pyright-langserver-command "basedpyright")
(add-hook 'python-ts-mode-hook (lambda () (require 'lsp-pyright)) -10)

(setq +corfu-want-minibuffer-completion nil)

(after! corfu
  (setq corfu-preselect 'first
        corfu-preview-current nil
        corfu-quit-no-match t
        corfu-auto-delay 0.05
        corfu-auto-prefix 2
        global-corfu-minibuffer nil)

  (remove-hook 'minibuffer-setup-hook #'+corfu-enable-in-minibuffer)

  (defun my/corfu-quit-and-backspace ()
    (interactive)
    (corfu-quit)
    (let ((cmd (key-binding (kbd "DEL"))))
      (if (and cmd (not (eq cmd #'my/corfu-quit-and-backspace)))
          (call-interactively cmd)
        (call-interactively #'backward-delete-char-untabify))))

  (map! :map corfu-map
        "RET" #'corfu-insert
        "<return>" #'corfu-insert
        "DEL" #'my/corfu-quit-and-backspace
        "<backspace>" #'my/corfu-quit-and-backspace))
(add-hook 'tsx-ts-mode-local-vars-hook #'lsp! 'append)
(add-to-list 'auto-mode-alist '("\\.astro\\'" . web-mode))
(add-hook 'web-mode-local-vars-hook #'lsp! 'append)

(after! lsp-mode
  (setq lsp-eldoc-enable-hover nil
        lsp-signature-render-documentation nil
        lsp-idle-delay 0.1)
  (add-to-list 'lsp-language-id-configuration '("\\.astro\\'" . "astro"))
  (lsp-register-client
   (make-lsp-client
    :new-connection (lsp-stdio-connection '("emmet-ls" "--stdio"))
    :activation-fn (lsp-activate-on "html" "css" "scss" "less" "javascriptreact" "typescriptreact" "astro")
    :add-on? t
    :server-id 'emmet-ls)))

(use-package! lsp-tailwindcss
  :after lsp-mode
  :demand t
  :init
  (setq lsp-tailwindcss-add-on-mode t
        lsp-tailwindcss-skip-config-check t)
  :config
  (dolist (mode '(tsx-ts-mode typescript-ts-mode web-mode css-mode css-ts-mode))
    (add-to-list 'lsp-tailwindcss-major-modes mode)))

(after! lsp-ui
  (setq lsp-ui-doc-enable t
        lsp-ui-doc-position 'at-point
        lsp-ui-doc-show-with-cursor nil
        lsp-ui-doc-show-with-mouse t
        lsp-ui-doc-max-height 15
        lsp-ui-doc-max-width 80)

  (map! :map lsp-mode-map
        :n "K" #'lsp-ui-doc-glance))

(after! org
  (map! :map org-mode-map
        :leader
        (:prefix ("s" . "search")
         :desc "Org sparse tree"      "s" #'org-sparse-tree
         :desc "Org tags sparse tree" "t" #'org-tags-sparse-tree
         :desc "Dictionary"           "T" #'+lookup/dictionary-definition))
  (setq org-log-done 'time
        org-fontify-done-headline t)
  (map! :map org-mode-map
        :n "M-j" #'org-metadown
        :n "M-k" #'org-metaup)
  (setq org-agenda-skip-scheduled-if-done t
        org-priority-faces '((65 :foreground "#e45649")
                             (66 :foreground "#da8548")
                             (67 :foreground "#0098dd"))
        org-todo-keywords '((sequence "TODO(t)" "INPROGRESS(i)" "WAITING(w)" "|" "DONE(d)" "CANCELLED(c)"))
        org-todo-keyword-faces
        '(("TODO" :foreground "#7c7c75" :weight normal :underline t)
          ("WAITING" :foreground "#9f7efe" :weight normal :underline t)
          ("INPROGRESS" :foreground "#0098dd" :weight normal :underline t)
          ("DONE" :foreground "#50a14f" :weight normal :underline t)
          ("CANCELLED" :foreground "#ff6480" :weight normal :underline t))))

(custom-set-faces!
  '(org-headline-done :foreground "#414868" :strike-through t))

(use-package! org-fancy-priorities
  :hook (org-mode . org-fancy-priorities-mode)
  :config
  (setq org-fancy-priorities-list '("■" "■" "■")))

(setq org-agenda-files '("~/Documentos/Notas"))
(map! :desc "Create Sparse Tree" :ne "SPC / s" #'org-sparse-tree)
(map! :desc "Create Sparse Tree for Tags" :ne "SPC / t" #'org-tags-sparse-tree)

(after! evil-snipe
  (evil-define-key* '(normal motion) evil-snipe-mode-map "s" nil "S" nil)
  (add-to-list 'evil-snipe-disabled-modes 'magit-mode)
  (evil-normalize-keymaps))

(setq confirm-kill-emacs nil)

(use-package! eradio
  :init
  (setq eradio-player '("mpv" "--no-video" "--no-terminal"))
  :config
  (setq eradio-channels '(("Portu Radio" . "https://server8.emitironline.com:18593/stream")
                          ("RNE" . "https://rtvelivestream.rtve.es/rtvesec/rne/rne_r1_main.m3u8")
                          ("SER" . "https://playerservices.streamtheworld.com/api/livestream-redirect/CADENASER.mp3")
                          ("COPE" . "https://net1-cope-rrcast.flumotion.com/cope/net1.mp3")
                          ("Radio Euskadi" . "https://multimedia.eitb.eus/live-content/radioeuskadi-hls/master.m3u8"))))

(map! :leader
      (:prefix ("r" . "radio")
       :desc "Play radio"  "p" #'eradio-play
       :desc "Stop radio"     "s" #'eradio-stop
       :desc "Toggle between Play/Stop"     "t" #'eradio-toggle))

(use-package! empv
  :init
  (setq empv-invidious-instance 'ivjs
        empv-radio-channels
        '(("The Legend of Zelda Lofi" . "https://www.youtube.com/watch?v=mKU0mVpkJjo")
          ("Pokemon Mystery Dungeon - Explorers of Sky" . "https://www.youtube.com/playlist?list=PLNj_ZJF3LtBzxeoqwagc30AgrNvhSUu1L")))

  :config
  (map! :leader
        (:prefix ("y" . "YouTube")
         :desc "Choose playlist or channel" "r"   #'empv-play-radio
         :desc "Paste URL or Playlist"      "u"   #'empv-play
         :desc "Search on YouTube"          "y"   #'empv-youtube
         :desc "Next track"                 "n"   #'empv-playlist-next
         :desc "Previous track"             "p"   #'empv-playlist-prev
         :desc "See queue"                  "l"   #'empv-playlist-select
         :desc "Shuffle playlist"           "z"   #'empv-playlist-shuffle
         :desc "Play / Pause"               "SPC" #'empv-toggle
         :desc "Stop"                       "s"   #'empv-exit
         :desc "Volume up"                  "+"   #'empv-volume-up
         :desc "Volume down"                "-"   #'empv-volume-down
         :desc "Set volume"                 "v"   #'empv-set-volume
         :desc "Forward 10 seconds"         "f"   #'my/empv-seek-forward
         :desc "Backward 10 seconds"        "b"   #'my/empv-seek-backward
         :desc "Set playback speed"         "V"   #'empv-set-playback-speed
         :desc "Increase speed"             "]"   #'empv-playback-speed-up
         :desc "Decrease speed"             "["   #'empv-playback-speed-down)))

(defun my/empv-seek-forward ()
  "Skip forward 10 seconds"
  (interactive)
  (empv-seek "10" '("relative")))

(defun my/empv-seek-backward ()
  "Rewind 10 seconds."
  (interactive)
  (empv-seek "-10" '("relative")))
