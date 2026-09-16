# completion-extras -- embark-consult glue + wgrep (editable grep).  Depends on the
# completion feature (embark/consult live there).  See
# ../emacs/lisp/init-completion-extras.el and cavekit-polish.md R4.
{
  enable = true;
  deps = [ "completion" ];
  packages = epkgs: [
    epkgs.embark-consult
    epkgs.wgrep
  ];
}
