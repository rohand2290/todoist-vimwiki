" todoist-vimwiki.vim - Basic Vim plugin template
" Maintainer: Your Name
" License: MIT

if exists('g:loaded_todoist_vimwiki')
    finish
endif
let g:loaded_todoist_vimwiki = 1

" Plugin configuration
if !exists('g:todoist_vimwiki_enabled')
    let g:todoist_vimwiki_enabled = 1
endif

" Main plugin functionality
function! s:TodoistVimwikiInit()
    if !g:todoist_vimwiki_enabled
        return
    endif
    
    echo "Todoist Vimwiki plugin loaded"
endfunction

" Initialize on startup
call s:TodoistVimwikiInit()

