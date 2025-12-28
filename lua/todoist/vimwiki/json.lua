-- json.lua - Simple JSON encoder/decoder
-- For Neovim, we can use vim.json if available, otherwise fallback to a simple implementation

local M = {}

-- Use vim.json if available (Neovim 0.7+)
if vim.json then
    function M.encode(data)
        return vim.json.encode(data)
    end
    
    function M.decode(json_string)
        return vim.json.decode(json_string)
    end
else
    -- Fallback: Use a simple implementation or require external library
    -- For now, we'll use vim.fn.json_encode/decode
    function M.encode(data)
        return vim.fn.json_encode(data)
    end
    
    function M.decode(json_string)
        local ok, result = pcall(vim.fn.json_decode, json_string)
        if ok then
            return result
        else
            error("Failed to decode JSON: " .. tostring(result))
        end
    end
end

return M

