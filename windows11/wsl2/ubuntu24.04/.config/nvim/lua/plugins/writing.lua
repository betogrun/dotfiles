-- Writing prose in Markdown (blog posts). The lang.markdown extra (lazyvim.json) brings
-- render-markdown, markdown-preview, marksman and markdownlint; Markdown buffer options
-- (no spell, linebreak, no autoformat) live in config/autocmds.lua.
return {
  -- Paste an image from the clipboard into the buffer. Where it goes and what gets inserted
  -- is set per repo in a .img-clip.lua at the repo root.
  {
    "HakonHarnes/img-clip.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "<leader>ip", "<cmd>PasteImage<cr>", desc = "Paste Image" },
    },
  },
  { "folke/which-key.nvim", opts = { spec = { { "<leader>i", group = "image" } } } },

  -- Zen mode (<leader>uz): a narrower column suits prose.
  {
    "folke/snacks.nvim",
    opts = { zen = { win = { width = 90 } } },
  },
}
