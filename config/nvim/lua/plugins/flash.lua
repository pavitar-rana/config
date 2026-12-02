return {
  "folke/flash.nvim",
  opts = {
    modes = {
      char = {
        enabled = true,
      },
    },
  },
  keys = {
    { "S", false, mode = { "n", "x", "o" } },
  },
}
