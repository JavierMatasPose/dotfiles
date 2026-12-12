return {
  "epwalsh/obsidian.nvim",
  version = "*", -- recomendado para usar la última versión estable
  lazy = true,
  ft = "markdown",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  keys = {
    { "<leader>on", "<cmd>ObsidianNew<cr>", desc = "Crear [O]bsidian [N]uevo" },
    { "<leader>os", "<cmd>ObsidianSearch<cr>", desc = "Buscar [O]bsidian [S]earch" },
    { "<leader>ot", "<cmd>ObsidianTags<cr>", desc = "Buscar [O]bsidian [T]ags" },
    { "<leader>ob", "<cmd>ObsidianBacklinks<cr>", desc = "Ver [O]bsidian [B]acklinks" },
    { "<leader>oo", "<cmd>ObsidianOpen<cr>", desc = "Abrir nota en [O]bsidian [O]pen" },
    { "<leader>oi", "<cmd>ObsidianTemplate<cr>", desc = "Insertar [O]bsidian [I]nserción" },
  },
  opts = {
    workspaces = {
      {
        name = "obsidian",
        path = "/home/jmatas/obsidian",
      },
    },
    notes_subdir = "3 - Zettelkasten",
    
    -- Desactivar COMPLETAMENTE los mapeos intrusivos por defecto de obsidian.nvim
    mappings = {},
  },
  config = function(_, opts)
    require("obsidian").setup(opts)

    -- Configurar mapeos seguros exclusivamente para archivos Markdown (.md)
    -- Esto garantiza que no altere tu configuración para otros lenguajes o buffers.
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "markdown",
      callback = function()
        -- Enter (<CR>) seguirá el WikiLink/Markdown Link si el cursor está encima;
        -- si no, mantendrá su comportamiento original en Neovim.
        vim.keymap.set("n", "<CR>", function()
          if require("obsidian").util.cursor_on_markdown_link() then
            return "<cmd>ObsidianFollowLink<CR>"
          else
            return "<CR>"
          end
        end, { buffer = true, expr = true, silent = true, desc = "Seguir enlace en Markdown" })

        -- Alternar checkboxes de forma segura con <leader>ch
        vim.keymap.set("n", "<leader>ch", "<cmd>ObsidianToggleCheckbox<CR>", { buffer = true, silent = true, desc = "Alternar Casilla" })
      end,
    })
  end,
}
