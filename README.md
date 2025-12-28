# todoist-vimwiki

A Vim plugin for integrating Todoist with Vimwiki.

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
      -- Optional: Add any configuration here
      vim.g.todoist_vimwiki_enabled = 1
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

Enable/disable the plugin:
```vim
let g:todoist_vimwiki_enabled = 1  " default: 1
```

## Usage

TODO: Add usage instructions

## License

MIT

