# vim:fileencoding=utf-8:foldmethod=marker

# : Manager {{{

[mgr]
  cwd = { fg = "{{ cyan }}" }

  # Find
  find_keyword  = { fg = "{{ yellow }}", bold = true, italic = true, underline = true }
  find_position = { fg = "{{ magenta }}", bg = "reset", bold = true, italic = true }

  # Marker
  marker_copied   = { fg = "{{ green }}", bg = "{{ green }}" }
  marker_cut      = { fg = "{{ red }}", bg = "{{ red }}" }
  marker_marked   = { fg = "{{ cyan }}", bg = "{{ cyan }}" }
  marker_selected = { fg = "{{ yellow }}", bg = "{{ yellow }}" }

  # Count
  count_copied   = { fg = "{{ background }}", bg = "{{ green }}" }
  count_cut      = { fg = "{{ background }}", bg = "{{ red }}" }
  count_selected = { fg = "{{ background }}", bg = "{{ yellow }}" }

  # Border
  border_symbol = "│"
  border_style  = { fg = "#7282b5" }

  # : }}}

  # : Tabs {{{

[tabs]
  active   = { fg = "{{ background }}", bg = "{{ accent }}", bold = true }
  inactive = { fg = "{{ accent }}", bg = "{{ selection }}" }

  # : }}}

  # : Mode {{{

[mode]
  normal_main = { fg = "{{ background }}", bg = "{{ accent }}", bold = true }
  normal_alt  = { fg = "{{ accent }}", bg = "{{ selection }}" }

  # Select mode
  select_main = { fg = "{{ background }}", bg = "{{ cyan }}", bold = true }
  select_alt  = { fg = "{{ cyan }}", bg = "{{ selection }}" }

  # Unset mode
  unset_main = { fg = "{{ background }}", bg = "{{ orange }}", bold = true }
  unset_alt  = { fg = "{{ orange }}", bg = "{{ selection }}" }

  # : }}}

  # : Status bar {{{

[status]
  # Permissions
  perm_sep   = { fg = "#7282b5" }
  perm_type  = { fg = "{{ accent }}" }
  perm_read  = { fg = "{{ yellow }}" }
  perm_write = { fg = "{{ red }}" }
  perm_exec  = { fg = "{{ green }}" }

  # Progress
  progress_label  = { fg = "{{ bright_foreground }}", bold = true }
  progress_normal = { fg = "{{ green }}", bg = "#63667d" }
  progress_error  = { fg = "{{ yellow }}", bg = "{{ red }}" }

  # : }}}

  # : Pick {{{

[pick]
  border   = { fg = "{{ accent }}" }
  active   = { fg = "{{ magenta }}", bold = true }
  inactive = {}

  # : }}}

  # : Input {{{

[input]
  border   = { fg = "{{ accent }}" }
  title    = {}
  value    = {}
  hint     = { fg = "#7282b5", italic = true }
  selected = { reversed = true }

  # : }}}

  # : Completion {{{

[cmp]
  border = { fg = "{{ accent }}" }

  # : }}}

  # : Tasks {{{

[tasks]
  border  = { fg = "{{ accent }}" }
  title   = {}
  hovered = { fg = "{{ magenta }}", bold = true }

  # : }}}

  # : Which {{{

[which]
  border          = { fg = "{{ accent }}" }
  cand            = { fg = "{{ cyan }}" }
  rest            = { fg = "#8998c9" }
  desc            = { fg = "{{ magenta }}" }
  separator       = "  "
  separator_style = { fg = "#83869c" }

  # : }}}

  # : Help {{{

[help]
  on      = { fg = "{{ cyan }}" }
  run     = { fg = "{{ magenta }}" }
  hovered = { reversed = true, bold = true }
  footer  = { fg = "{{ selection }}", bg = "{{ foreground }}" }

  # : }}}

  # : Spotter {{{

[spot]
  border   = { fg = "{{ accent }}" }
  title    = { fg = "{{ accent }}" }
  tbl_col  = { fg = "{{ cyan }}" }
  tbl_cell = { fg = "{{ magenta }}", bg = "#63667d" }

  # : }}}

  # : Notification {{{

[notify]
  title_info  = { fg = "{{ green }}" }
  title_warn  = { fg = "{{ yellow }}" }
  title_error = { fg = "{{ red }}" }

  # : }}}

  # : File-specific styles {{{

[filetype]
  rules = [
    # Image
    { mime = "**/image/*", fg = "{{ cyan }}" },
    # Media
    { mime = "**/{audio,video}/*", fg = "{{ yellow }}" },
    # Archive
    {
      mime = "**/application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}",
      fg   = "{{ magenta }}"
    },
    # Document
    { mime = "**/application/{pdf,doc,rtf}", fg = "{{ green }}" },
    # Virtual file system
    { mime = "vfs/{absent,stale}", fg = "#8998c9" },
    # Fallback
    { url = "*", fg = "{{ foreground }}" },
    { url = "*/", fg = "{{ accent }}" },
  ]

  # : }}}

[icon]
  dirs  = [
    { name = ".config", text = "", fg = "{{ magenta }}" },
    { name = ".git", text = "", fg = "{{ cyan }}" },
    { name = ".github", text = "", fg = "{{ accent }}" },
    { name = ".npm", text = "", fg = "{{ accent }}" },
    { name = "Desktop", text = "", fg = "{{ cyan }}" },
    { name = "Development", text = "", fg = "{{ cyan }}" },
    { name = "Documents", text = "", fg = "{{ cyan }}" },
    { name = "Downloads", text = "", fg = "{{ cyan }}" },
    { name = "Library", text = "", fg = "{{ cyan }}" },
    { name = "Movies", text = "", fg = "{{ cyan }}" },
    { name = "Music", text = "", fg = "{{ cyan }}" },
    { name = "Pictures", text = "", fg = "{{ cyan }}" },
    { name = "Public", text = "", fg = "{{ cyan }}" },
    { name = "Videos", text = "", fg = "{{ cyan }}" },
  ]
  conds = [
    # Special files
    { if = "orphan", text = "", fg = "{{ foreground }}" },
    { if = "link", text = "", fg = "#7282b5" },
    { if = "block", text = "", fg = "{{ orange }}" },
    { if = "char", text = "", fg = "{{ orange }}" },
    { if = "fifo", text = "", fg = "{{ orange }}" },
    { if = "sock", text = "", fg = "{{ orange }}" },
    { if = "sticky", text = "", fg = "{{ orange }}" },
    { if = "dummy", text = "", fg = "{{ red }}" },

    # Fallback
    { if = "dir & hovered", text = "", fg = "{{ accent }}" },
    { if = "dir", text = "", fg = "{{ accent }}" },
    { if = "exec", text = "", fg = "{{ green }}" },
    { if = "!dir", text = "", fg = "{{ foreground }}" },
  ]
