return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    event_handlers = {
      {
        event = "file_opened",
        handler = function()
          -- Close neo-tree when a file is opened
          require("neo-tree.command").execute({ action = "close" })
        end,
      },
    },
  },
}
