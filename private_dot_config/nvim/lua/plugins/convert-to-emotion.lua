return {
  {
    "nvim-lua/plenary.nvim",
    lazy = true,
    init = function()
      vim.api.nvim_create_user_command("ConvertToEmotion", function()
        local current_file = vim.fn.expand("%:p")
        local dir = "/home/matt/Development/flaik-scripts"
        local cmd = {
          "pnpm",
          "exec",
          "ts-node",
          "convertStylesToEmotion.ts",
          current_file,
        }
        local env = { NODE_OPTIONS = "--loader ts-node/esm" }

        vim.fn.jobstart(cmd, {
          stdout_buffered = true,
          env = env,
          cwd = dir,
          on_stdout = function(_, data)
            for _, line in ipairs(data) do
              if line ~= "" then
                vim.notify(line, vim.log.levels.INFO)
              end
            end
            local output_file = (current_file:gsub("%.ts$", ".emotion.ts"))
            if vim.fn.filereadable(output_file) == 1 then
              vim.cmd("edit " .. output_file)
            end
          end,
          on_stderr = function(_, data)
            for _, line in ipairs(data) do
              if line ~= "" then
                vim.notify(line, vim.log.levels.ERROR)
              end
            end
          end,
        })
      end, { desc = "Convert current styles.ts file to emotion css exports" })

      vim.keymap.set("n", "<leader>ce", ":ConvertToEmotion<CR>", { desc = "Convert to Emotion CSS" })
    end,
  },
}
