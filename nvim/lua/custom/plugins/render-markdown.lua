return {
  "MeanderingProgrammer/render-markdown.nvim",
  lazy = true,
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons"
  },
  opts = {
    heading = {
      icons = { "󰎤 ", "󰎧 ", "󰎪 ", "󰎭 ", "󰎰 ", "󰎳 " },
    },
    code = {
      style = "full",
      position = "left",
      width = "block",
      left_pad = 2,
      right_pad = 2,
    },
    pipe_table = {
      style = "full",
      cell = "padded",
      padding = 1,
    },
  },
  config = function(_, opts)
    -- Highlights compatibles con tokyonight-night
    local colors = {
      h1_bg = "#1a1b2e", -- azul muy oscuro
      h2_bg = "#1a2e1a", -- verde muy oscuro
      h3_bg = "#2e2a1a", -- amarillo muy oscuro
      h4_bg = "#2e1a2e", -- morado muy oscuro
      h5_bg = "#1a2e2e", -- cyan muy oscuro
      h6_bg = "#2e1a1a", -- rojo muy oscuro
      code_bg = "#1a1b26", -- fondo base tokyonight
    }
    vim.api.nvim_set_hl(0, "RenderMarkdownH1Bg", { bg = colors.h1_bg })
    vim.api.nvim_set_hl(0, "RenderMarkdownH2Bg", { bg = colors.h2_bg })
    vim.api.nvim_set_hl(0, "RenderMarkdownH3Bg", { bg = colors.h3_bg })
    vim.api.nvim_set_hl(0, "RenderMarkdownH4Bg", { bg = colors.h4_bg })
    vim.api.nvim_set_hl(0, "RenderMarkdownH5Bg", { bg = colors.h5_bg })
    vim.api.nvim_set_hl(0, "RenderMarkdownH6Bg", { bg = colors.h6_bg })
    vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "#1e2030" })
    vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "#1e2030" })
    vim.api.nvim_set_hl(0, "RenderMarkdownTableHead", { fg = "#7aa2f7", bold = true })
    vim.api.nvim_set_hl(0, "RenderMarkdownTableRow", { fg = "#a9b1d6" })

    require("render-markdown").setup(opts)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "markdown",
      callback = function()
        vim.opt_local.conceallevel = 2
      end,
    })
  end,
}
