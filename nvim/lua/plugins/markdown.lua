-- Tune LazyVim's markdown extra for freeform note-taking / Zettelkasten use
-- (as opposed to strict README/docs linting), and wire up obsidian.nvim.

local vault = vim.fn.expand("~/Library/Mobile Documents/iCloud~md~obsidian/Documents/The Forge")

-- obsidian.nvim has no concept of weekly notes; this mirrors the vault's own
-- 777 - Daily Notes/<ISO year>/Weeks/Week <NN>.md convention (Mon-Sun weeks).
local function open_this_week()
  local iso_year = os.date("%G")
  local iso_week = os.date("%V")
  local week_dir = vault .. "/777 - Daily Notes/" .. iso_year .. "/Weeks"
  local week_path = week_dir .. "/Week " .. iso_week .. ".md"

  if vim.fn.filereadable(week_path) == 0 then
    vim.fn.mkdir(week_dir, "p")

    local now = os.time()
    local wday = tonumber(os.date("%u", now)) -- 1 = Monday .. 7 = Sunday
    local monday = now - (wday - 1) * 86400
    local sunday = monday + 6 * 86400
    local date_range = os.date("%b %d", monday) .. " → " .. os.date("%b %d", sunday)

    local template_path = vault .. "/500 - Template/Week.md"
    local lines = vim.fn.filereadable(template_path) == 1 and vim.fn.readfile(template_path) or {}
    for i, line in ipairs(lines) do
      if line:match("^# Week") then
        lines[i] = "# Week " .. iso_week .. " — " .. iso_year
      elseif line:match("^%*%*Year:%*%*") then
        lines[i] = "**Year:** " .. iso_year .. "  "
      elseif line:match("^%*%*Week #:%*%*") then
        lines[i] = "**Week #:** " .. iso_week .. "/54  "
      elseif line:match("^%*%*Dates:%*%*") then
        lines[i] = "**Dates:** " .. date_range .. "  "
      end
    end
    vim.fn.writefile(lines, week_path)
  end

  vim.cmd("edit " .. vim.fn.fnameescape(week_path))
end

return {
  -- Stop markdownlint-cli2 from spamming every line with MD013/MD022/MD032/etc
  -- diagnostics, and stop conform from silently rewriting notes on save.
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        markdown = {},
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        ["markdown"] = { "prettier" },
        ["markdown.mdx"] = { "prettier" },
      },
    },
  },

  -- Better inline styling + softer visuals for prose
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = function(_, opts)
      opts.code = vim.tbl_deep_extend("force", opts.code or {}, {
        sign = false,
        width = "block",
        right_pad = 1,
      })
      opts.heading = vim.tbl_deep_extend("force", opts.heading or {}, {
        sign = false,
      })
      -- keep our subtle inline-code color from before
      vim.defer_fn(function()
        local subtle_fg = "#94e2d5"
        vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "NONE", fg = subtle_fg })
        vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "NONE", fg = subtle_fg })
      end, 10)
      return opts
    end,
  },

  -- Zettelkasten workflow: wikilinks, backlinks, note creation/rename, tags
  -- Using the actively-maintained community fork (epwalsh/obsidian.nvim has
  -- gone quiet) since it adds a snacks.nvim picker backend, matching LazyVim's
  -- default picker instead of requiring telescope/fzf-lua/mini.pick as well.
  {
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    -- also load when opening a file inside the vault directly
    event = {
      "BufReadPre " .. vault .. "/**.md",
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      workspaces = {
        {
          name = "The Forge",
          path = vault,
        },
      },
      -- completion is provided by the built-in obsidian-ls LSP server now
      picker = {
        name = "snacks.picker",
      },
      -- keep obsidian's own markdown rendering out of the way of render-markdown.nvim
      ui = { enable = false },
      -- match vault convention: new permanent notes land in "600 - Full Notes"
      notes_subdir = "600 - Full Notes",
      new_notes_location = "notes_subdir",
      -- daily notes nest as 777 - Daily Notes/YYYY/MM - MonthName/YYYYMMDD.md;
      -- date_format's "/" characters become path segments (only the final
      -- component is used as the note id), so this reproduces that nesting.
      daily_notes = {
        folder = "777 - Daily Notes",
        date_format = "%Y/%m - %B/%Y%m%d",
        template = "Daily.md",
      },
      templates = {
        folder = "500 - Template",
        date_format = "%Y-%m-%d",
        time_format = "%H:%M",
      },
      -- title keeps spaces (matches existing "Title Case.md" filenames)
      note_id_func = function(title)
        return title or tostring(os.time())
      end,
      -- this vault writes plain-text `Status:`/`Tags:` headers, not YAML frontmatter
      frontmatter = { enabled = false },
      legacy_commands = false,
    },
    keys = {
      { "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Obsidian: Quick Switch" },
      { "<leader>of", "<cmd>Obsidian search<cr>", desc = "Obsidian: Search" },
      { "gf", "<cmd>Obsidian follow_link<cr>", desc = "Obsidian: Follow Link", ft = "markdown" },
      { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Obsidian: Backlinks" },
      { "<leader>on", "<cmd>Obsidian new<cr>", desc = "Obsidian: New Note" },
      { "<leader>or", "<cmd>Obsidian rename<cr>", desc = "Obsidian: Rename Note" },
      { "<leader>ot", "<cmd>Obsidian tags<cr>", desc = "Obsidian: Tags" },
      { "<leader>od", "<cmd>Obsidian today<cr>", desc = "Obsidian: Today's Daily Note" },
      { "<leader>ow", open_this_week, desc = "Obsidian: This Week's Note" },
    },
  },
}
