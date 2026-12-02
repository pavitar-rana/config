return {
  -- Tell LazyVim to use vesper (so it persists across restarts)
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "vesper" },
  },
  {
    "datsfilipe/vesper.nvim",
    name = "vesper",
    priority = 1000,
    config = function()
      require("vesper").setup({
        styles = {
          comments = {}, -- No italic
          keywords = {}, -- No italic
        },
      })
      vim.cmd.colorscheme("vesper")

      -- Remove italics from all highlight groups (catches any missed by theme)
      -- Also fix markdown inline code & code blocks (remove harsh grey background)
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "*",
        callback = function()
          local groups = vim.api.nvim_get_hl(0, {})
          for name, opts in pairs(groups) do
            if opts and opts.italic then
              vim.api.nvim_set_hl(0, name, vim.tbl_extend("force", opts, { italic = false }))
            end
          end

          -- Markdown: cleaner inline code & code blocks (no grey box, distinct fg)
          local subtle_fg = "#94e2d5" -- soft cyan
          vim.api.nvim_set_hl(0, "@markup.raw", { bg = "NONE", fg = subtle_fg })
          vim.api.nvim_set_hl(0, "@markup.raw.block", { bg = "NONE", fg = subtle_fg })
          vim.api.nvim_set_hl(0, "markdownCode", { bg = "NONE", fg = subtle_fg })
          vim.api.nvim_set_hl(0, "markdownCodeBlock", { bg = "NONE", fg = subtle_fg })
          -- render-markdown.nvim: no grey box, distinct soft cyan
          vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "NONE", fg = subtle_fg })
          vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "NONE", fg = subtle_fg })
        end,
      })

      -- Re-apply when opening markdown (render-markdown may load after colorscheme)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function()
          local subtle_fg = "#94e2d5"
          vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "NONE", fg = subtle_fg })
          vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "NONE", fg = subtle_fg })
        end,
      })
    end,
  },
}
