require("xeno").setup({
  background = "#000000",
  accent = "#ebbcba",
  properties = {
    contrast = 0.0,
    variation = 0.0,
    chroma = 0.0,
    lightness = 0.0,
  },
  transparent = false,
  foreground = "#e0def4",
  red = "#eb6f92",
  green = "#31748f",
  yellow = "#f6c177",
  orange = "#ebbcba",
  blue = "#9ccfd8",
  purple = "#c4a7e7",
  cyan = "#9ccfd8",
  _custom_colors = {
    highlight_med = "#403d52",
    iris = "#c4a7e7",
    rose = "#ebbcba",
    pine = "#31748f",
    foam = "#9ccfd8",
    text = "#e0def4",
    muted = "#6e6a86",
    subtle = "#908caa",
    gold = "#f6c177",
    base = "#000000",
    highlight_high = "#524f67",
    surface = "#1f1d2e",
    love = "#eb6f92",
    overlay = "#26233a",
    highlight_low = "#21202e"
  },
  decorations = {
    borders = true
  },
  highlights = {
    editor = {
      WarningMsg = {
        fg = "#f6c177"
      },
      DiagnosticVirtualTextHint = {
        fg = "#c4a7e7",
        bg = "NONE"
      },
      ErrorMsg = {
        fg = "#eb6f92"
      },
      DiagnosticVirtualTextError = {
        fg = "#eb6f92",
        bg = "NONE"
      },
      DiagnosticVirtualTextWarn = {
        fg = "#f6c177",
        bg = "NONE"
      },
      DiagnosticVirtualTextInfo = {
        fg = "#9ccfd8",
        bg = "NONE"
      },
      DiagnosticUnderlineHint = {
        undercurl = true,
        sp = "#c4a7e7"
      },
      DiagnosticUnderlineError = {
        undercurl = true,
        sp = "#eb6f92"
      },
      DiagnosticUnderlineWarn = {
        undercurl = true,
        sp = "#f6c177"
      },
      DiagnosticUnderlineInfo = {
        undercurl = true,
        sp = "#9ccfd8"
      },
      Title = {
        fg = "#ebbcba",
        bold = true
      },
      TabLineSel = {
        fg = "#e0def4",
        bg = "#403d52"
      },
      TabLineFill = {
        bg = "#000000"
      },
      TabLine = {
        fg = "#6e6a86",
        bg = "#1f1d2e"
      },
      WinBarNC = {
        fg = "#6e6a86",
        bg = "#000000"
      },
      WinBar = {
        fg = "#908caa",
        bg = "#000000"
      },
      StatusLineNC = {
        fg = "#6e6a86",
        bg = "#1f1d2e"
      },
      StatusLine = {
        fg = "#908caa",
        bg = "#1f1d2e"
      },
      PmenuKindSel = {
        fg = "#9ccfd8",
        bg = "#403d52"
      },
      PmenuKind = {
        fg = "#9ccfd8",
        bg = "#1f1d2e"
      },
      PmenuThumb = {
        bg = "#524f67"
      },
      PmenuSbar = {
        bg = "#1f1d2e"
      },
      PmenuSel = {
        fg = "#e0def4",
        bg = "#403d52"
      },
      Pmenu = {
        fg = "#908caa",
        bg = "#1f1d2e"
      },
      WinSeparator = {
        fg = "#6e6a86"
      },
      MatchParen = {
        fg = "#31748f",
        bold = true
      },
      VisualNOS = {
        bg = "#403d52"
      },
      Visual = {
        bg = "#403d52"
      },
      ColorColumn = {
        bg = "#21202e"
      },
      CursorColumn = {
        bg = "#21202e"
      },
      CursorLine = {
        bg = "#000000"
      },
      CursorLineNr = {
        fg = "#e0def4",
        bg = "#000000",
        bold = true
      },
      LineNr = {
        fg = "#6e6a86",
        bg = "#000000"
      },
      EndOfBuffer = {
        fg = "#000000",
        bg = "#000000"
      },
      FloatTitle = {
        fg = "#ebbcba",
        bg = "#1f1d2e"
      },
      FloatBorder = {
        fg = "#524f67",
        bg = "#1f1d2e"
      },
      SpellRare = {
        undercurl = true,
        sp = "#c4a7e7"
      },
      NormalNC = {
        fg = "#e0def4",
        bg = "#000000"
      },
      SpellLocal = {
        undercurl = true,
        sp = "#9ccfd8"
      },
      SpellCap = {
        undercurl = true,
        sp = "#f6c177"
      },
      SpellBad = {
        undercurl = true,
        sp = "#eb6f92"
      },
      DiffText = {
        fg = "#ebbcba",
        bg = "#403d52"
      },
      DiffDelete = {
        fg = "#eb6f92",
        bg = "#21202e"
      },
      DiffChange = {
        fg = "#ebbcba",
        bg = "#21202e"
      },
      DiffAdd = {
        fg = "#9ccfd8",
        bg = "#21202e"
      },
      DiagnosticOk = {
        fg = "#31748f"
      },
      DiagnosticHint = {
        fg = "#c4a7e7"
      },
      DiagnosticInfo = {
        fg = "#9ccfd8"
      },
      DiagnosticWarn = {
        fg = "#f6c177"
      },
      DiagnosticError = {
        fg = "#eb6f92"
      },
      Question = {
        fg = "#9ccfd8"
      },
      MoreMsg = {
        fg = "#9ccfd8"
      },
      ModeMsg = {
        fg = "#908caa"
      },
      Directory = {
        fg = "#9ccfd8"
      },
      Whitespace = {
        fg = "#524f67"
      },
      SpecialKey = {
        fg = "#524f67"
      },
      NonText = {
        fg = "#524f67"
      },
      Substitute = {
        fg = "#000000",
        bg = "#eb6f92"
      },
      CurSearch = {
        fg = "#000000",
        bg = "#ebbcba"
      },
      IncSearch = {
        fg = "#000000",
        bg = "#ebbcba"
      },
      Search = {
        fg = "#000000",
        bg = "#f6c177"
      },
      SignColumn = {
        bg = "#000000"
      },
      FoldColumn = {
        fg = "#6e6a86",
        bg = "#000000"
      },
      Folded = {
        fg = "#908caa",
        bg = "#1f1d2e"
      },
      NormalFloat = {
        fg = "#e0def4",
        bg = "#1f1d2e"
      },
      Normal = {
        fg = "#e0def4",
        bg = "#000000"
      }
    },
    plugins = {
      ["lewis6991/gitsigns.nvim"] = {
        delete_fg = "#eb6f92",
        change_fg = "#ebbcba",
        add_fg = "#9ccfd8"
      },
      ["akinsho/bufferline.nvim"] = {
        selected_bg = "#000000",
        separator = "#000000",
        visible_bg = "#000000"
      },
      ["folke/which-key.nvim"] = {
        bg = "#1f1d2e",
        key_fg = "#ebbcba",
        group_fg = "#908caa",
        border_fg = "#1f1d2e"
      },
      ["nvim-telescope/telescope.nvim"] = {
        fg = "#e0def4",
        bg = "#000000",
        border = "#524f67"
      },
      ["hrsh7th/nvim-cmp"] = {
        kind_fg = "#e0def4",
        match_fg = "#ebbcba",
        item_fg = "#e0def4",
        menu_fg = "#908caa"
      },
      ["ibhagwan/fzf-lua"] = {},
      ["lukas-reineke/indent-blankline.nvim"] = {
        scope_fg = "#524f67",
        indent_fg = "#21202e"
      }
    },
    syntax = {
      ["@lsp.type.type"] = {
        link = "@type"
      },
      ["@type"] = {
        link = "Type"
      },
      ["@lsp.type.method"] = {
        link = "@function.method"
      },
      ["@function.method"] = {
        link = "Function"
      },
      ["@lsp.type.function"] = {
        link = "@function"
      },
      ["@function"] = {
        link = "Function"
      },
      ["@lsp.type.property"] = {
        link = "@property"
      },
      ["@lsp.type.variable"] = {
        link = "@variable"
      },
      ["@variable"] = {
        link = "Variable"
      },
      Italic = {
        italic = true
      },
      Underlined = {
        fg = "#9ccfd8",
        underline = true
      },
      Debug = {
        fg = "#eb6f92"
      },
      Label = {
        fg = "#c4a7e7"
      },
      Macro = {
        fg = "#ebbcba"
      },
      Define = {
        fg = "#31748f"
      },
      PreProc = {
        fg = "#31748f"
      },
      StorageClass = {
        fg = "#31748f"
      },
      Structure = {
        fg = "#f6c177"
      },
      Delimiter = {
        fg = "#908caa"
      },
      SpecialChar = {
        fg = "#31748f"
      },
      Special = {
        fg = "#ebbcba"
      },
      Identifier = {
        fg = "#e0def4"
      },
      ["@module.builtin"] = {
        fg = "#c4a7e7"
      },
      ["@module"] = {
        fg = "#c4a7e7"
      },
      ["@property.declaration"] = {
        link = "Property"
      },
      Property = {
        fg = "#9ccfd8"
      },
      ["@field"] = {
        link = "Property"
      },
      ["@diff.delta"] = {
        fg = "#ebbcba"
      },
      ["@diff.minus"] = {
        fg = "#eb6f92"
      },
      ["@diff.plus"] = {
        fg = "#9ccfd8"
      },
      ["@markup.list"] = {
        fg = "#31748f"
      },
      ["@markup.italic"] = {
        fg = "#e0def4",
        italic = true
      },
      ["@markup.strong"] = {
        fg = "#e0def4",
        bold = true
      },
      ["@markup.raw"] = {
        fg = "#f6c177"
      },
      ["@markup.link"] = {
        fg = "#9ccfd8",
        underline = true
      },
      ["@markup.heading"] = {
        fg = "#ebbcba",
        bold = true
      },
      ["@comment.note"] = {
        fg = "#9ccfd8",
        bold = true
      },
      ["@comment.warning"] = {
        fg = "#f6c177",
        bold = true
      },
      ["@comment.error"] = {
        fg = "#eb6f92",
        bold = true
      },
      ["@comment.todo"] = {
        fg = "#f6c177",
        bold = true
      },
      ["@comment"] = {
        link = "Comment"
      },
      Comment = {
        fg = "#6e6a86",
        italic = true
      },
      Number = {
        fg = "#ebbcba"
      },
      Attribute = {
        fg = "#f6c177"
      },
      ["@attribute"] = {
        link = "Attribute"
      },
      ["@tag.delimiter"] = {
        link = "Punctuation"
      },
      Punctuation = {
        fg = "#908caa"
      },
      ["@tag.attribute"] = {
        fg = "#c4a7e7"
      },
      ["@tag.builtin"] = {
        fg = "#9ccfd8"
      },
      ["@tag"] = {
        link = "Tag"
      },
      Tag = {
        fg = "#9ccfd8"
      },
      ["@punctuation.delimiter"] = {
        link = "Punctuation"
      },
      ["@punctuation.bracket"] = {
        link = "Punctuation"
      },
      ["@punctuation"] = {
        link = "Punctuation"
      },
      ["@operator"] = {
        link = "Operator"
      },
      Operator = {
        fg = "#9ccfd8"
      },
      ["@constructor"] = {
        link = "Constructor"
      },
      Constructor = {
        fg = "#9ccfd8"
      },
      ["@variable.member"] = {
        fg = "#e0def4"
      },
      Bold = {
        bold = true
      },
      Parameter = {
        fg = "#c4a7e7"
      },
      ["@parameter"] = {
        link = "Parameter"
      },
      ["@variable.builtin"] = {
        fg = "#c4a7e7"
      },
      Variable = {
        fg = "#e0def4"
      },
      ["@constant.builtin"] = {
        fg = "#31748f"
      },
      ["@constant"] = {
        link = "Constant"
      },
      Constant = {
        fg = "#f6c177"
      },
      ["@boolean"] = {
        link = "Boolean"
      },
      Boolean = {
        fg = "#ebbcba"
      },
      ["@number"] = {
        link = "Number"
      },
      ["@string.regex"] = {
        fg = "#9ccfd8"
      },
      ["@string.escape"] = {
        fg = "#31748f"
      },
      ["@string"] = {
        link = "String"
      },
      String = {
        fg = "#f6c177"
      },
      ["@type.definition"] = {
        link = "Type"
      },
      Type = {
        fg = "#9ccfd8"
      },
      ["@type.builtin"] = {
        fg = "#c4a7e7"
      },
      ["@function.macro"] = {
        link = "Function"
      },
      Function = {
        fg = "#ebbcba"
      },
      ["@function.builtin"] = {
        link = "Function"
      },
      ["@keyword.import"] = {
        fg = "#9ccfd8"
      },
      ["@keyword.operator"] = {
        link = "Operator"
      },
      ["@keyword.repeat"] = {
        link = "Conditional"
      },
      Conditional = {
        fg = "#9ccfd8"
      },
      ["@keyword.conditional"] = {
        link = "Conditional"
      },
      ["@keyword.function"] = {
        link = "Keyword"
      },
      Keyword = {
        fg = "#31748f"
      },
      ["@keyword.return"] = {
        link = "Keyword"
      },
      ["@attribute.builtin"] = {
        link = "Attribute"
      },
      ["@lsp.typemod.parameter.declaration"] = {
        link = "Parameter"
      },
      ["@lsp.typemod.property.declaration"] = {
        link = "@property"
      },
      ["@property"] = {
        link = "Property"
      },
      ["@lsp.mod.declaration"] = {
        clear = true
      },
      ["@lsp.type.parameter"] = {
        link = "@variable.parameter"
      },
      ["@variable.parameter"] = {
        link = "Parameter"
      },
      ["@lsp.type.keyword"] = {
        link = "@keyword"
      },
      ["@keyword"] = {
        link = "Keyword"
      }
    }
  },
  integrations = {
    ghostty = {
      enabled = false,
      update_config = true
    }
  },
})
vim.g.colors_name = "rose-pine-black"
