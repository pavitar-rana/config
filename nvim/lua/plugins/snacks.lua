return {
  {
    "folke/snacks.nvim",
    opts = {
      explorer = {
        -- Show hidden and ignored files (like .env) in the file tree
        hidden = true,
        ignored = true,
      },
      picker = {
        sources = {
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
