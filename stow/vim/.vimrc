" ======================================
" .vimrc - My personal vim configuration
" ======================================
"
" Author: Joan Miquel Torres <joanmi@bitifet.net>
" Source: https://github.com/bitifet/dotfiles
" Credits:
"    * "Vim recipes" (Bram Moolenar)
"    * Other contributions credits in its own script heading.
" Other credits:
"    (Syntax files & plugins included in my personal git home repo)
"    * Markdown: https://github.com/tpope/vim-markdown.git
"

"mapclear
let g:dotfiles_launch_cwd = getcwd()
autocmd!

set nocompatible
"set verbose=9

so ~/.vim/vimrc_files/editor.vim

so ~/.vim/vimrc_files/plugins.vim
so ~/.vim/vimrc_files/colors.vim
so ~/.vim/vimrc_files/addons.vim
so ~/.vim/vimrc_files/display.vim
so ~/.vim/vimrc_files/folding.vim
so ~/.vim/vimrc_files/navigation.vim
so ~/.vim/vimrc_files/filesystem.vim
so ~/.vim/vimrc_files/screen.vim
so ~/.vim/vimrc_files/csv.vim
so ~/.vim/vimrc_files/git.vim
so ~/.vim/vimrc_files/mappings.vim
so ~/.vim/vimrc_files/formatting.vim
so ~/.vim/vimrc_files/netrw.vim
so ~/.vim/vimrc_files/misc.vim

so ~/.vim/vimrc_files/python.vim
so ~/.vim/vimrc_files/emoji.vim

so ~/.vim/vimrc_files/hilight.vim
so ~/.vim/vimrc_files/ai.vim

" Update help files tags:
:helptags ~/.vim/doc
