# todoist-vimwiki

A Neovim plugin (written in Lua) for integrating Todoist with Vimwiki.

## Installation

### NvChad (Recommended)

NvChad uses `lazy.nvim` as its plugin manager. To install this plugin locally:

1. Create a plugins file for this plugin:
```bash
mkdir -p ~/.config/nvim/lua/plugins
```

2. Create `~/.config/nvim/lua/plugins/todoist-vimwiki.lua`:
```lua
return {
  {
    dir = "/Users/rohandeshpande/todoist-vimwiki",  -- Update this path to your actual plugin location
    name = "todoist-vimwiki",
    config = function()
      -- Load and setup the plugin
      local todoist = require("todoist.vimwiki")
      todoist.setup({
        enabled = true,
        api_key = "your-api-key-here",  -- Get it from: https://todoist.com/app/settings/integrations
      })
    end,
  },
}
```

3. Restart Neovim. Lazy.nvim will automatically load the plugin.

**Alternative: If you want to use it from a git repository:**
```lua
return {
  {
    "your-username/todoist-vimwiki",
    -- or use a local path:
    -- dir = "~/path/to/todoist-vimwiki",
    config = function()
      vim.g.todoist_vimwiki_enabled = 1
    end,
  },
}
```

### Using vim-plug

```vim
Plug 'your-username/todoist-vimwiki'
```

### Manual Installation

1. Clone this repository:
```bash
git clone https://github.com/your-username/todoist-vimwiki.git ~/.vim/pack/plugins/start/todoist-vimwiki
```

2. Restart Vim or run `:source ~/.vimrc`

## Configuration

### Enable/disable the plugin:
```lua
vim.g.todoist_vimwiki_enabled = 1  -- default: 1
```

Or in Vimscript:
```vim
let g:todoist_vimwiki_enabled = 1  " default: 1
```

### Todoist API Key

You need to configure your Todoist API key. You can do this in two ways:

**Option 1: Set as a variable (recommended for NvChad)**
```lua
vim.g.todoist_vimwiki_api_key = "your-api-key-here"
```

**Option 2: Set as environment variable**
```bash
export TODOIST_API_KEY="your-api-key-here"
```

To get your Todoist API key:
1. Go to https://todoist.com/app/settings/integrations
2. Scroll down to "API token"
3. Copy your token

## Usage

### TodoistSync Command

The plugin provides a `:TodoistSync` command that syncs markdown tasks from the current file to Todoist.

**Requirements:**
- The file must be named in the format `YEAR-MM-DD.md` (e.g., `2024-01-15.md`)
- The file should contain markdown task lists using the format:
  ```markdown
  * [ ] Task 1
  * [ ] Task 2
  * [x] Completed task (won't be synced)
  ```

**Usage:**
1. Open a markdown file with the date format (e.g., `2024-01-15.md`)
2. Ensure the file contains markdown tasks in the format `- [ ] task description`
3. Run `:TodoistSync`
4. The plugin will:
   - Parse the date from the filename
   - Extract all incomplete tasks (those with `- [ ]`)
   - Create tasks in Todoist with the due date set to the date from the filename

**Example:**
```markdown
# 2024-01-15

* [ ] Review project proposal
* [ ] Call client about requirements
* [x] Finish weekly report (already completed, won't sync)
```

Running `:TodoistSync` will create two tasks in Todoist, both due on 2024-01-15.

## License

MIT

