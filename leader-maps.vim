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

" Insert a review comment above (,rC) or below (,rc) the current line
"
" The comment is built from 'commentstring' directly instead of toggling it
" with Commentary. With 'formatoptions' containing 'o', `o`/`O` on a comment
" line already inserts the comment leader, so a Commentary toggle would
" uncomment the new line rather than comment it.
function! s:InsertReviewComment(above) abort
  let l:indent = matchstr(getline('.'), '^\s*')
  let l:cms = empty(&commentstring) ? '%s' : &commentstring
  let [l:left, l:right] = split(l:cms, '%s', 1)
  let l:left = substitute(l:left, '\S\zs$', ' ', '')
  let l:right = substitute(l:right, '^\ze\S', ' ', '')
  let l:lnum = a:above ? line('.') - 1 : line('.')
  call append(l:lnum, l:indent . l:left . 'REVIEW: ' . l:right)
  call cursor(l:lnum + 1, strlen(l:indent . l:left . 'REVIEW: ') + 1)
  " A normal-mode cursor cannot rest past the last character, so with no
  " closing marker the cursor is pulled back onto the trailing space and a
  " plain startinsert would type in front of it.
  if empty(l:right)
    startinsert!
  else
    startinsert
  endif
endfunction
nnoremap ,rc <Cmd>call <SID>InsertReviewComment(0)<CR>
nnoremap ,rC <Cmd>call <SID>InsertReviewComment(1)<CR>
