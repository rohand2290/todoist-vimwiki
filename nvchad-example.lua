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
      
      -- Optional: Add custom keybindings
      -- vim.keymap.set("n", "<leader>tw", function()
      --   -- Your custom function here
      -- end, { desc = "Todoist Vimwiki" })
    end,
  },
}

