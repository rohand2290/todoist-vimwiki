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
      -- Plugin configuration
      vim.g.todoist_vimwiki_enabled = 1
      
      -- Set your Todoist API key
      -- Get it from: https://todoist.com/app/settings/integrations
      vim.g.todoist_vimwiki_api_key = "your-api-key-here"
      
      -- Optional: Add custom keybindings
      vim.keymap.set("n", "<leader>tw", function()
        vim.cmd("TodoistSync")
      end, { desc = "Sync tasks to Todoist" })
    end,
  },
}

