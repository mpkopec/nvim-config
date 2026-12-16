" Fast saving
nnoremap ,w :write<cr>
nnoremap ,wa :wall<cr>
nnoremap ,d :Bdelete<cr>
nnoremap ,dd :Bdelete!<cr>
" memo: exit
nnoremap ,e :quit<cr>
nnoremap ,wd :write<cr>:bdelete<cr>
nnoremap ,we :wq<cr>
nnoremap ,ee :qa<cr>
nnoremap ,wee :wall<cr>:mksession! ~/.vim_session<cr>:qall!<cr>
nnoremap ,wqa :wqall!<cr>

" Session save (windows, buffers, window positions)
nnoremap ,q :mksession! ~/.vim_session<cr>
nnoremap ,qe :mksession! ~/.vim_session<cr>:quit<cr>
nnoremap ,qee :mksession! ~/.vim_session<cr>:qall!<cr>

" Edit and source vimrc
" memo: vim edit
nnoremap ,ve :edit $MYVIMRC<cr>
" memo: vim vertical split
nnoremap ,vv :vsplit $MYVIMRC<cr>
" memo: vim load
nnoremap ,vl :source $MYVIMRC<cr>

" Disable highlight when ,<cr> is pressed
nnoremap <silent> ,<cr> :noh<cr>

" Switch CWD to the directory of the open buffer
nnoremap ,cd :cd %:p:h<cr>:pwd<cr>

" To open a new empty buffer
" This replaces :tabnew which I used to bind to this mapping
nnoremap ,T :enew<cr>

" Move to the next buffer
nnoremap ,l :bnext<CR>

" Move to the previous buffer
nnoremap ,j :bprevious<CR>

" Terminal opening
nnoremap ,zh :split<CR>:terminal<CR>
nnoremap ,zv :vsplit<CR>:terminal<CR>
nnoremap ,zz :terminal<CR>

" Copy whole file to clipboard
" memo: Ctrl-A
nnoremap ,ca mmggVG"+y`m

" Insert a review comment above the current line
nnoremap ,rc OREVIEW:<Esc><Plug>CommentaryLineA<Space>
