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
    pine = "#31748f",
    base = "#000000",
    muted = "#6e6a86",
    subtle = "#908caa",
    love = "#eb6f92",
    foam = "#9ccfd8",
    gold = "#f6c177",
    highlight_low = "#21202e",
    highlight_med = "#403d52",
    surface = "#1f1d2e",
    iris = "#c4a7e7",
    rose = "#ebbcba",
    overlay = "#26233a",
    text = "#e0def4",
    highlight_high = "#524f67"
  },
  decorations = {
    borders = true
  },
  highlights = {
    editor = {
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
      DiagnosticVirtualTextHint = {
        bg = "NONE",
        fg = "#c4a7e7"
      },
      DiagnosticVirtualTextError = {
        bg = "NONE",
        fg = "#eb6f92"
      },
      DiagnosticVirtualTextWarn = {
        bg = "NONE",
        fg = "#f6c177"
      },
      DiagnosticVirtualTextInfo = {
        bg = "NONE",
        fg = "#9ccfd8"
      },
      Title = {
        bold = true,
        fg = "#ebbcba"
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
      WarningMsg = {
        fg = "#f6c177"
      },
      ErrorMsg = {
        fg = "#eb6f92"
      },
      NormalFloat = {
        bg = "#1f1d2e",
        fg = "#e0def4"
      },
      SpellRare = {
        sp = "#c4a7e7",
        undercurl = true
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
      SignColumn = {
        bg = "#000000"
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
      }
    },
    plugins = {
      ["lukas-reineke/indent-blankline.nvim"] = {
        indent_fg = "#21202e",
        scope_fg = "#524f67"
      },
      ["hrsh7th/nvim-cmp"] = {
        menu_fg = "#908caa",
        kind_fg = "#e0def4",
        match_fg = "#ebbcba",
        item_fg = "#e0def4"
      },
      ["folke/which-key.nvim"] = {
        border_fg = "#1f1d2e",
        group_fg = "#908caa",
        key_fg = "#ebbcba",
        bg = "#1f1d2e"
      },
      ["akinsho/bufferline.nvim"] = {
        visible_bg = "#000000",
        separator = "#000000",
        selected_bg = "#000000"
      },
      ["lewis6991/gitsigns.nvim"] = {
        delete_fg = "#eb6f92",
        change_fg = "#ebbcba",
        add_fg = "#9ccfd8"
      },
      ["nvim-telescope/telescope.nvim"] = {
        border = "#524f67",
        fg = "#e0def4",
        bg = "#000000"
      },
      ["ibhagwan/fzf-lua"] = {}
    },
    syntax = {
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
      Number = {
        fg = "#ebbcba"
      },
      ["@markup.strong"] = {
        bold = true,
        fg = "#e0def4"
      },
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
      ["@type.definition"] = {
        link = "Type"
      },
      Bold = {
        bold = true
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
      Type = {
        fg = "#9ccfd8"
      },
      ["@markup.italic"] = {
        italic = true,
        fg = "#e0def4"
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
