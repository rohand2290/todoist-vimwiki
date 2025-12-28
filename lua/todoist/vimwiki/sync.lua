-- sync.lua - Todoist sync functionality

local M = {}

-- Parse date from filename (format: YEAR-MM-DD.md)
function M.parse_date_from_filename(filename)
    local basename = vim.fn.fnamemodify(filename, ":t")
    local date_pattern = "(%d%d%d%d%-%d%d%-%d%d)%.md"
    local date = basename:match(date_pattern)
    
    if not date then
        return nil, "Filename must be in format YEAR-MM-DD.md (e.g., 2024-01-15.md)"
    end
    
    return date, nil
end

-- Parse markdown tasks from buffer content
-- Supports: * [ ] task and * [x] completed task
function M.parse_tasks(content)
    local tasks = {}
    local lines = vim.split(content, "\n")
    
    for _, line in ipairs(lines) do
        -- Match markdown task format: * [ ] or * [x]
        local task_match = line:match("^%s*%*%s*%[([%sx])%]%s*(.+)$")
        if task_match then
            local is_completed = task_match == "x"
            local task_text = line:match("^%s*%*%s*%[[%sx]%]%s*(.+)$")
            
            if task_text and not is_completed then
                -- Only sync incomplete tasks
                table.insert(tasks, {
                    content = task_text:gsub("^%s+", ""):gsub("%s+$", ""), -- trim whitespace
                    completed = false,
                })
            end
        end
    end
    
    return tasks
end

-- Create tasks in Todoist via API
function M.sync_to_todoist(api_key, tasks, due_date)
    if not api_key or api_key == "" then
        return false, "Todoist API key not configured. Set g:todoist_vimwiki_api_key"
    end
    
    if #tasks == 0 then
        return true, "No tasks to sync"
    end
    
    local json = require("todoist.vimwiki.json")
    
    local results = {}
    local errors = {}
    
    for _, task in ipairs(tasks) do
        local task_data = {
            content = task.content,
            due_string = due_date,
            due_lang = "en",
            priority = 1,
        }
        
        local json_data = json.encode(task_data)
        
        -- Use vim.system if available (Neovim 0.10+), otherwise fallback to vim.fn.system
        local success_result = false
        local error_msg = nil
        
        if vim.system then
            -- Use vim.system (preferred method)
            local result = vim.system({
                "curl",
                "-s",
                "-X", "POST",
                "https://api.todoist.com/rest/v2/tasks",
                "-H", "Authorization: Bearer " .. api_key,
                "-H", "Content-Type: application/json",
                "-d", json_data,
            }, { text = true }):wait()
            
            if result.code == 0 and result.stdout then
                local success, parsed = pcall(json.decode, result.stdout)
                if success and parsed and parsed.id then
                    success_result = true
                else
                    error_msg = result.stdout or "Failed to parse response"
                end
            else
                error_msg = result.stderr or ("HTTP error: " .. tostring(result.code))
            end
        else
            -- Fallback to vim.fn.system with proper escaping
            -- Write JSON to temp file to avoid shell escaping issues
            local temp_file = vim.fn.tempname()
            local file = io.open(temp_file, "w")
            if file then
                file:write(json_data)
                file:close()
                
                local curl_cmd = string.format(
                    'curl -s -X POST "https://api.todoist.com/rest/v2/tasks" ' ..
                    '-H "Authorization: Bearer %s" ' ..
                    '-H "Content-Type: application/json" ' ..
                    '-d @%s',
                    api_key,
                    temp_file
                )
                
                local result = vim.fn.system(curl_cmd)
                vim.fn.delete(temp_file)
                
                if result and result ~= "" then
                    local success, parsed = pcall(json.decode, result)
                    if success and parsed and parsed.id then
                        success_result = true
                    else
                        error_msg = result
                    end
                else
                    error_msg = "Empty response"
                end
            else
                error_msg = "Failed to create temp file"
            end
        end
        
        if success_result then
            table.insert(results, task.content)
        else
            table.insert(errors, task.content .. ": " .. (error_msg or "Unknown error"))
        end
    end
    
    if #errors > 0 then
        return false, "Some tasks failed to sync:\n" .. table.concat(errors, "\n")
    end
    
    return true, string.format("Successfully synced %d task(s) to Todoist", #results)
end

-- Main sync function
function M.sync()
    local api_key = vim.g.todoist_vimwiki_api_key or os.getenv("TODOIST_API_KEY")
    
    if not api_key or api_key == "" then
        vim.notify("Todoist API key not found. Set g:todoist_vimwiki_api_key or TODOIST_API_KEY env var", vim.log.levels.ERROR)
        return
    end
    
    local filename = vim.api.nvim_buf_get_name(0)
    if filename == "" then
        vim.notify("No file is open", vim.log.levels.ERROR)
        return
    end
    
    -- Parse date from filename
    local date, err = M.parse_date_from_filename(filename)
    if err then
        vim.notify(err, vim.log.levels.ERROR)
        return
    end
    
    -- Get buffer content
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local content = table.concat(lines, "\n")
    
    -- Parse tasks
    local tasks = M.parse_tasks(content)
    
    if #tasks == 0 then
        vim.notify("No incomplete tasks found in file", vim.log.levels.INFO)
        return
    end
    
    -- Show progress
    vim.notify(string.format("Syncing %d task(s) to Todoist for %s...", #tasks, date), vim.log.levels.INFO)
    
    -- Sync to Todoist
    local success, message = M.sync_to_todoist(api_key, tasks, date)
    
    if success then
        vim.notify(message, vim.log.levels.INFO)
    else
        vim.notify(message, vim.log.levels.ERROR)
    end
end

return M

