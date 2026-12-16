;;; -*- lexical-binding: t; -*-*
;;
;; migemo
;;
(require 'migemo)
;; when using Cocoa Emacs, use cmigemo.
(cond
 ;; for Mac
 ((string-match "apple-darwin" system-configuration)
  (setq migemo-command "cmigemo")
  (setq migemo-dictionary "/usr/local/share/cmigemo/utf-8/migemo-dict")
  )
 ;; for Ubuntu Linux
 ;; migemo was installed with command 'sudo apt-get install migemo'
 ((string-match "linux" system-configuration)
  (setq migemo-command "cmigemo")
  (setq migemo-options '("-q" "--emacs" "-i" "\a"))
  (setq migemo-dictionary "/usr/share/cmigemo/utf-8/migemo-dict")
  )
 ;; for Windows
 ((string-match "mingw" system-configuration)
  (setq migemo-command "cmigemo")
  (setq migemo-options '("-q" "--emacs"))
  (setq migemo-dictionary
		(expand-file-name
         "Documents/bin/cmigemo-1.8.0-windows-msvc-amd64/share/cmigemo/utf-8/migemo-dict"
         (getenv "HOME")))
  (setq migemo-user-dictionary nil)
  (setq migemo-regex-dictionary nil)
  (setq migemo-coding-system 'utf-8-unix)
  (setq default-process-coding-system '(utf-8-unix . utf-8-unix))
  ))

(setq migemo-options '("-q" "--emacs"))
(setq migemo-user-dictionary nil)
(setq migemo-regex-dictionary nil)
(setq migemo-coding-system 'utf-8-unix)
(load-library "migemo")
(migemo-init)
