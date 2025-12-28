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

-- Create TodoistSync command
local function create_command()
    if vim.g.todoist_vimwiki_enabled == 0 then
        return
    end
    
    -- Check if command already exists
    local commands = vim.api.nvim_get_commands({})
    if commands["TodoistSync"] then
        return
    end
    
    -- Create the command
    local ok, err = pcall(function()
        vim.api.nvim_create_user_command("TodoistSync", function()
            local sync = require("todoist.vimwiki.sync")
            sync.sync()
        end, {
            desc = "Sync markdown tasks from current file to Todoist",
        })
    end)
    
    if not ok then
        vim.notify("Failed to create TodoistSync command: " .. tostring(err), vim.log.levels.ERROR)
    end
end

-- Main plugin functionality
function M.setup(opts)
    opts = opts or {}
    
    if opts.enabled ~= nil then
        vim.g.todoist_vimwiki_enabled = opts.enabled and 1 or 0
    end
    
    if opts.api_key then
        vim.g.todoist_vimwiki_api_key = opts.api_key
    end
    
    create_command()
    
    vim.notify("Todoist Vimwiki plugin loaded", vim.log.levels.INFO)
end

-- Initialize on startup (for non-lazy.nvim installations)
if vim.g.todoist_vimwiki_enabled ~= 0 then
    create_command()
end

return M

