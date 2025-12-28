-- Example NvChad plugin configuration
-- Copy this file to: ~/.config/nvim/lua/plugins/todoist-vimwiki.lua

return {
  {
    -- For local development, use the dir option with absolute path
    dir = "/Users/rohandeshpande/todoist-vimwiki",
    name = "todoist-vimwiki",
    
    -- Optional: Lazy loading configuration
    -- event = "VeryLazy",  -- Load on first use
    -- cmd = "TodoistCommand",  -- Load when command is called
    
    config = function()
      -- Load and setup the plugin
      local todoist = require("todoist.vimwiki")
      
      -- Plugin configuration
      todoist.setup({
        enabled = true,
        api_key = "your-api-key-here",  -- Get it from: https://todoist.com/app/settings/integrations
      })
      
      -- Optional: Add custom keybindings
      vim.keymap.set("n", "<leader>tw", function()
        vim.cmd("TodoistSync")
      end, { desc = "Sync tasks to Todoist" })
    end,
  },
}

