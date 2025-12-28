-- todoist-vimwiki.lua - Basic Neovim plugin template
-- Maintainer: Your Name
-- License: MIT

-- Prevent double loading
if vim.g.loaded_todoist_vimwiki then
    return
end
vim.g.loaded_todoist_vimwiki = 1

-- Plugin configuration
if vim.g.todoist_vimwiki_enabled == nil then
    vim.g.todoist_vimwiki_enabled = 1
end

-- Main plugin module
local M = {}

-- Main plugin functionality
function M.setup()
    if vim.g.todoist_vimwiki_enabled == 0 then
        return
    end
    
    -- Create TodoistSync command
    vim.api.nvim_create_user_command("TodoistSync", function()
        local sync = require("todoist.vimwiki.sync")
        sync.sync()
    end, {
        desc = "Sync markdown tasks from current file to Todoist",
    })
    
    vim.notify("Todoist Vimwiki plugin loaded", vim.log.levels.INFO)
end

-- Initialize on startup
M.setup()

return M

