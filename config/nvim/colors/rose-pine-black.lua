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
    iris = "#c4a7e7",
    highlight_low = "#21202e",
    text = "#e0def4",
    foam = "#9ccfd8",
    muted = "#6e6a86",
    overlay = "#26233a",
    gold = "#f6c177",
    surface = "#1f1d2e",
    subtle = "#908caa",
    love = "#eb6f92",
    pine = "#31748f",
    rose = "#ebbcba",
    highlight_high = "#524f67",
    highlight_med = "#403d52",
    base = "#000000"
  },
  decorations = {
    borders = true
  },
  highlights = {
    syntax = {
      Number = {
        fg = "#ebbcba"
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
      },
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
      ["@attribute.builtin"] = {
        link = "Attribute"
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
      ["@lsp.typemod.parameter.declaration"] = {
        link = "Parameter"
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
      Bold = {
        bold = true
      }
    },
    plugins = {
      ["folke/which-key.nvim"] = {
        bg = "#1f1d2e",
        border_fg = "#1f1d2e",
        group_fg = "#908caa",
        key_fg = "#ebbcba"
      },
      ["nvim-telescope/telescope.nvim"] = {
        fg = "#e0def4",
        border = "#524f67",
        bg = "#000000"
      },
      ["hrsh7th/nvim-cmp"] = {
        item_fg = "#e0def4",
        menu_fg = "#908caa",
        kind_fg = "#e0def4",
        match_fg = "#ebbcba"
      },
      ["lukas-reineke/indent-blankline.nvim"] = {
        scope_fg = "#524f67",
        indent_fg = "#21202e"
      },
      ["lewis6991/gitsigns.nvim"] = {
        delete_fg = "#eb6f92",
        change_fg = "#ebbcba",
        add_fg = "#9ccfd8"
      },
      ["ibhagwan/fzf-lua"] = {},
      ["akinsho/bufferline.nvim"] = {
        separator = "#000000",
        visible_bg = "#000000",
        selected_bg = "#000000"
      }
    },
    editor = {
      NormalFloat = {
        fg = "#e0def4",
        bg = "#1f1d2e"
      },
      Title = {
        fg = "#ebbcba",
        bold = true
      },
      DiagnosticUnderlineWarn = {
        undercurl = true,
        sp = "#f6c177"
      },
      TabLine = {
        fg = "#6e6a86",
        bg = "#1f1d2e"
      },
      WarningMsg = {
        fg = "#f6c177"
      },
      DiffText = {
        fg = "#ebbcba",
        bg = "#403d52"
      },
      DiffDelete = {
        fg = "#eb6f92",
        bg = "#21202e"
      },
      ModeMsg = {
        fg = "#908caa"
      },
      PmenuKindSel = {
        fg = "#9ccfd8",
        bg = "#403d52"
      },
      WinBarNC = {
        fg = "#6e6a86",
        bg = "#000000"
      },
      WinBar = {
        fg = "#908caa",
        bg = "#000000"
      },
      DiagnosticVirtualTextHint = {
        fg = "#c4a7e7",
        bg = "NONE"
      },
      PmenuSbar = {
        bg = "#1f1d2e"
      },
      Pmenu = {
        fg = "#908caa",
        bg = "#1f1d2e"
      },
      DiagnosticVirtualTextError = {
        fg = "#eb6f92",
        bg = "NONE"
      },
      Search = {
        fg = "#000000",
        bg = "#f6c177"
      },
      PmenuSel = {
        fg = "#e0def4",
        bg = "#403d52"
      },
      DiagnosticVirtualTextWarn = {
        fg = "#f6c177",
        bg = "NONE"
      },
      Visual = {
        bg = "#403d52"
      },
      ColorColumn = {
        bg = "#21202e"
      },
      DiagnosticVirtualTextInfo = {
        fg = "#9ccfd8",
        bg = "NONE"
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
      ErrorMsg = {
        fg = "#eb6f92"
      },
      DiagnosticUnderlineHint = {
        undercurl = true,
        sp = "#c4a7e7"
      },
      DiffChange = {
        fg = "#ebbcba",
        bg = "#21202e"
      },
      DiffAdd = {
        fg = "#9ccfd8",
        bg = "#21202e"
      },
      DiagnosticUnderlineInfo = {
        undercurl = true,
        sp = "#9ccfd8"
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
      StatusLine = {
        fg = "#908caa",
        bg = "#1f1d2e"
      },
      Directory = {
        fg = "#9ccfd8"
      },
      PmenuKind = {
        fg = "#9ccfd8",
        bg = "#1f1d2e"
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
      Folded = {
        fg = "#908caa",
        bg = "#1f1d2e"
      },
      TabLineSel = {
        fg = "#e0def4",
        bg = "#403d52"
      },
      TabLineFill = {
        bg = "#000000"
      },
      CursorColumn = {
        bg = "#21202e"
      },
      FoldColumn = {
        fg = "#6e6a86",
        bg = "#000000"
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
      SpellRare = {
        undercurl = true,
        sp = "#c4a7e7"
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
      PmenuThumb = {
        bg = "#524f67"
      },
      Whitespace = {
        fg = "#524f67"
      },
      NormalNC = {
        fg = "#e0def4",
        bg = "#000000"
      },
      Normal = {
        fg = "#e0def4",
        bg = "#000000"
      },
      StatusLineNC = {
        fg = "#6e6a86",
        bg = "#1f1d2e"
      },
      DiagnosticUnderlineError = {
        undercurl = true,
        sp = "#eb6f92"
      },
      SignColumn = {
        bg = "#000000"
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
