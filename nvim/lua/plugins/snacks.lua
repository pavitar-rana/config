return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          -- File explorer (<leader>e): show hidden and gitignored files by default
          explorer = {
            hidden = true,
            ignored = true,
          },
          files = {
            -- Show hidden files (like .env) but exclude gitignored dirs like node_modules
            hidden = true,
            ignored = true,
            exclude = { "node_modules", ".venv", ".mypy_cache", ".next" },
          },
        },
      },
    },
  },
}
