((nil
  . ((git-auto-commit-mode . t)
     (eval . (with-eval-after-load 'tempel
               (setq-local tempel-path (list (expand-file-name "templates" default-directory)
                                             (expand-file-name "templates" user-emacs-directory)))))))
 (org-mode
  . ((org-export-in-background . nil)
     (org-export-with-toc . nil)
     (org-latex-subtitle-separate . nil)
     (org-latex-compiler . "lualatex")
     (org-latex-pdf-process . ("latexmk -r .latexmkrc -f %f"))
     (org-latex-packages-alist . (("deluxe,scale=0.9" "luatexja-preset" nil)
                                   ("" "booktabs" nil)
                                   ("" "units" nil)
                                   ("" "graphicx" nil)))
     (eval . (with-eval-after-load 'ox-latex
               (add-to-list 'org-latex-classes
                            '("xtufte-handout"
                              "\\documentclass{xtufte-handout}
[NO-DEFAULT-PACKAGES]
[PACKAGES]
\\PassOptionsToPackage{backend=biber}{biblatex}
\\setkeys{Gin}{width=\\linewidth,totalheight=\\textheight,keepaspectratio}
[EXTRA]"
                              ("\\section{%s}" . "\\section*{%s}")
                              ("\\subsection{%s}" . "\\subsection*{%s}")
                              ("\\subsubsection{%s}" . "\\subsubsection*{%s}"))))))))


