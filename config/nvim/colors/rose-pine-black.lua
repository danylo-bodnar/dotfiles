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
    muted = "#6e6a86",
    gold = "#f6c177",
    pine = "#31748f",
    subtle = "#908caa",
    surface = "#1f1d2e",
    overlay = "#26233a",
    highlight_med = "#403d52",
    rose = "#ebbcba",
    base = "#000000",
    highlight_high = "#524f67",
    iris = "#c4a7e7",
    highlight_low = "#21202e",
    text = "#e0def4",
    foam = "#9ccfd8",
    love = "#eb6f92"
  },
  decorations = {
    borders = true
  },
  highlights = {
    editor = {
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
      NormalNC = {
        fg = "#e0def4",
        bg = "#000000"
      },
      Normal = {
        fg = "#e0def4",
        bg = "#000000"
      },
      WarningMsg = {
        fg = "#f6c177"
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
        sp = "#c4a7e7",
        undercurl = true
      },
      DiagnosticUnderlineError = {
        sp = "#eb6f92",
        undercurl = true
      },
      DiagnosticUnderlineWarn = {
        sp = "#f6c177",
        undercurl = true
      },
      DiagnosticUnderlineInfo = {
        sp = "#9ccfd8",
        undercurl = true
      },
      ErrorMsg = {
        fg = "#eb6f92"
      },
      Title = {
        bold = true,
        fg = "#ebbcba"
      },
      SpellRare = {
        sp = "#c4a7e7",
        undercurl = true
      },
      DiagnosticVirtualTextHint = {
        fg = "#c4a7e7",
        bg = "NONE"
      },
      NormalFloat = {
        fg = "#e0def4",
        bg = "#1f1d2e"
      },
      SpellLocal = {
        sp = "#9ccfd8",
        undercurl = true
      },
      SpellCap = {
        sp = "#f6c177",
        undercurl = true
      },
      SpellBad = {
        sp = "#eb6f92",
        undercurl = true
      },
      DiffText = {
        fg = "#ebbcba",
        bg = "#403d52"
      }
    },
    plugins = {
      ["nvim-telescope/telescope.nvim"] = {
        fg = "#e0def4",
        border = "#524f67",
        bg = "#000000"
      },
      ["akinsho/bufferline.nvim"] = {
        visible_bg = "#000000",
        selected_bg = "#000000",
        separator = "#000000"
      },
      ["folke/which-key.nvim"] = {
        border_fg = "#1f1d2e",
        group_fg = "#908caa",
        key_fg = "#ebbcba",
        bg = "#1f1d2e"
      },
      ["hrsh7th/nvim-cmp"] = {
        menu_fg = "#908caa",
        kind_fg = "#e0def4",
        match_fg = "#ebbcba",
        item_fg = "#e0def4"
      },
      ["lewis6991/gitsigns.nvim"] = {
        delete_fg = "#eb6f92",
        change_fg = "#ebbcba",
        add_fg = "#9ccfd8"
      },
      ["lukas-reineke/indent-blankline.nvim"] = {
        indent_fg = "#21202e",
        scope_fg = "#524f67"
      }
    },
    syntax = {
      ["@comment.todo"] = {
        bold = true,
        fg = "#f6c177"
      },
      ["@parameter"] = {
        link = "Parameter"
      },
      Parameter = {
        fg = "#c4a7e7"
      },
      ["@lsp.typemod.parameter.declaration"] = {
        link = "Parameter"
      },
      ["@variable.member"] = {
        link = "Property"
      },
      ["@diff.minus"] = {
        fg = "#eb6f92"
      },
      ["@constructor"] = {
        link = "Constructor"
      },
      Operator = {
        fg = "#9ccfd8"
      },
      ["@property.declaration"] = {
        link = "Property"
      },
      ["@tag.attribute"] = {
        fg = "#c4a7e7"
      },
      Punctuation = {
        fg = "#908caa"
      },
      ["@comment"] = {
        link = "Comment"
      },
      ["@constant.builtin"] = {
        fg = "#31748f"
      },
      ["@attribute.builtin"] = {
        link = "Attribute"
      },
      Constant = {
        fg = "#f6c177"
      },
      ["@attribute"] = {
        link = "Attribute"
      },
      ["@tag.delimiter"] = {
        link = "Punctuation"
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
      ["@lsp.typemod.property.declaration"] = {
        link = "@property"
      },
      ["@property"] = {
        link = "Property"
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
      Property = {
        fg = "#9ccfd8"
      },
      ["@module.builtin"] = {
        fg = "#c4a7e7"
      },
      ["@module"] = {
        fg = "#c4a7e7"
      },
      ["@tag.builtin"] = {
        fg = "#9ccfd8"
      },
      ["@field"] = {
        link = "Property"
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
      ["@markup.strong"] = {
        bold = true,
        fg = "#e0def4"
      },
      ["@markup.raw"] = {
        fg = "#f6c177"
      },
      Constructor = {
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
      ["@variable.builtin"] = {
        fg = "#c4a7e7"
      },
      Variable = {
        fg = "#e0def4"
      },
      Comment = {
        fg = "#6e6a86",
        italic = true
      },
      ["@constant"] = {
        link = "Constant"
      },
      Attribute = {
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
      ["@tag"] = {
        link = "Tag"
      },
      ["@diff.delta"] = {
        fg = "#ebbcba"
      },
      Number = {
        fg = "#ebbcba"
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
      ["@markup.link"] = {
        underline = true,
        fg = "#9ccfd8"
      },
      Bold = {
        bold = true
      }
    }
  },
})
vim.g.colors_name = "rose-pine-black"
