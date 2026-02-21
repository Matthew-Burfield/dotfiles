return {
  "vuki656/package-info.nvim",
  event = "BufRead package.json",
  requires = "MunifTanjim/nui.nvim",
  config = function()
    require("package-info").setup()
  end,
}
