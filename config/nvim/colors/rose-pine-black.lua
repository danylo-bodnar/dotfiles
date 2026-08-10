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
    overlay = "#26233a",
    rose = "#ebbcba",
    base = "#000000",
    highlight_med = "#403d52",
    iris = "#c4a7e7",
    highlight_low = "#21202e",
    pine = "#31748f",
    gold = "#f6c177",
    muted = "#6e6a86",
    love = "#eb6f92",
    text = "#e0def4",
    subtle = "#908caa",
    foam = "#9ccfd8",
    highlight_high = "#524f67",
    surface = "#1f1d2e"
  },
  decorations = {
    borders = true
  },
  highlights = {
    plugins = {
      ["ibhagwan/fzf-lua"] = {},
      ["nvim-telescope/telescope.nvim"] = {
        fg = "#e0def4",
        bg = "#000000",
        border = "#524f67"
      },
      ["lewis6991/gitsigns.nvim"] = {
        add_fg = "#9ccfd8",
        delete_fg = "#eb6f92",
        change_fg = "#ebbcba"
      },
      ["akinsho/bufferline.nvim"] = {
        separator = "#000000",
        visible_bg = "#000000",
        selected_bg = "#000000"
      },
      ["folke/which-key.nvim"] = {
        key_fg = "#ebbcba",
        bg = "#1f1d2e",
        border_fg = "#1f1d2e",
        group_fg = "#908caa"
      },
      ["lukas-reineke/indent-blankline.nvim"] = {
        indent_fg = "#21202e",
        scope_fg = "#524f67"
      },
      ["hrsh7th/nvim-cmp"] = {
        match_fg = "#ebbcba",
        item_fg = "#e0def4",
        menu_fg = "#908caa",
        kind_fg = "#e0def4"
      }
    },
    syntax = {
      ["@markup.raw"] = {
        fg = "#f6c177"
      },
      ["@markup.link"] = {
        underline = true,
        fg = "#9ccfd8"
      },
      ["@markup.heading"] = {
        bold = true,
        fg = "#ebbcba"
      },
      ["@comment.note"] = {
        bold = true,
        fg = "#9ccfd8"
      },
      ["@comment.warning"] = {
        bold = true,
        fg = "#f6c177"
      },
      ["@comment.error"] = {
        bold = true,
        fg = "#eb6f92"
      },
      ["@comment.todo"] = {
        bold = true,
        fg = "#f6c177"
      },
      ["@comment"] = {
        link = "Comment"
      },
      Comment = {
        italic = true,
        fg = "#6e6a86"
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
      Bold = {
        bold = true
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
      ["@type.definition"] = {
        link = "Type"
      },
      Underlined = {
        underline = true,
        fg = "#9ccfd8"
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
        italic = true,
        fg = "#e0def4"
      },
      ["@markup.strong"] = {
        bold = true,
        fg = "#e0def4"
      }
    },
    editor = {
      MatchParen = {
        bold = true,
        fg = "#31748f"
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
        bold = true,
        fg = "#e0def4",
        bg = "#000000"
      },
      LineNr = {
        bg = "#000000",
        fg = "#6e6a86"
      },
      EndOfBuffer = {
        bg = "#000000",
        fg = "#000000"
      },
      FloatTitle = {
        bg = "#1f1d2e",
        fg = "#ebbcba"
      },
      FloatBorder = {
        bg = "#1f1d2e",
        fg = "#524f67"
      },
      NormalNC = {
        bg = "#000000",
        fg = "#e0def4"
      },
      Normal = {
        bg = "#000000",
        fg = "#e0def4"
      },
      NormalFloat = {
        bg = "#1f1d2e",
        fg = "#e0def4"
      },
      Title = {
        bold = true,
        fg = "#ebbcba"
      },
      WinSeparator = {
        fg = "#6e6a86"
      },
      DiagnosticError = {
        fg = "#eb6f92"
      },
      DiagnosticHint = {
        fg = "#c4a7e7"
      },
      SpecialKey = {
        fg = "#524f67"
      },
      WarningMsg = {
        fg = "#f6c177"
      },
      DiagnosticUnderlineHint = {
        undercurl = true,
        sp = "#c4a7e7"
      },
      SpellRare = {
        undercurl = true,
        sp = "#c4a7e7"
      },
      SignColumn = {
        bg = "#000000"
      },
      DiagnosticUnderlineWarn = {
        undercurl = true,
        sp = "#f6c177"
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
        bg = "#403d52",
        fg = "#ebbcba"
      },
      DiffDelete = {
        bg = "#21202e",
        fg = "#eb6f92"
      },
      DiffChange = {
        bg = "#21202e",
        fg = "#ebbcba"
      },
      DiffAdd = {
        bg = "#21202e",
        fg = "#9ccfd8"
      },
      DiagnosticUnderlineInfo = {
        undercurl = true,
        sp = "#9ccfd8"
      },
      DiagnosticOk = {
        fg = "#31748f"
      },
      DiagnosticVirtualTextHint = {
        bg = "NONE",
        fg = "#c4a7e7"
      },
      DiagnosticInfo = {
        fg = "#9ccfd8"
      },
      DiagnosticWarn = {
        fg = "#f6c177"
      },
      DiagnosticVirtualTextError = {
        bg = "NONE",
        fg = "#eb6f92"
      },
      Question = {
        fg = "#9ccfd8"
      },
      MoreMsg = {
        fg = "#9ccfd8"
      },
      DiagnosticVirtualTextWarn = {
        bg = "NONE",
        fg = "#f6c177"
      },
      Directory = {
        fg = "#9ccfd8"
      },
      Whitespace = {
        fg = "#524f67"
      },
      DiagnosticVirtualTextInfo = {
        bg = "NONE",
        fg = "#9ccfd8"
      },
      NonText = {
        fg = "#524f67"
      },
      Substitute = {
        bg = "#eb6f92",
        fg = "#000000"
      },
      CurSearch = {
        bg = "#ebbcba",
        fg = "#000000"
      },
      IncSearch = {
        bg = "#ebbcba",
        fg = "#000000"
      },
      Search = {
        bg = "#f6c177",
        fg = "#000000"
      },
      DiagnosticUnderlineError = {
        undercurl = true,
        sp = "#eb6f92"
      },
      FoldColumn = {
        bg = "#000000",
        fg = "#6e6a86"
      },
      Folded = {
        bg = "#1f1d2e",
        fg = "#908caa"
      },
      TabLineSel = {
        bg = "#403d52",
        fg = "#e0def4"
      },
      TabLineFill = {
        bg = "#000000"
      },
      TabLine = {
        bg = "#1f1d2e",
        fg = "#6e6a86"
      },
      WinBarNC = {
        bg = "#000000",
        fg = "#6e6a86"
      },
      WinBar = {
        bg = "#000000",
        fg = "#908caa"
      },
      StatusLineNC = {
        bg = "#1f1d2e",
        fg = "#6e6a86"
      },
      StatusLine = {
        bg = "#1f1d2e",
        fg = "#908caa"
      },
      PmenuKindSel = {
        bg = "#403d52",
        fg = "#9ccfd8"
      },
      PmenuKind = {
        bg = "#1f1d2e",
        fg = "#9ccfd8"
      },
      PmenuThumb = {
        bg = "#524f67"
      },
      PmenuSbar = {
        bg = "#1f1d2e"
      },
      PmenuSel = {
        bg = "#403d52",
        fg = "#e0def4"
      },
      Pmenu = {
        bg = "#1f1d2e",
        fg = "#908caa"
      },
      ModeMsg = {
        fg = "#908caa"
      },
      ErrorMsg = {
        fg = "#eb6f92"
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
