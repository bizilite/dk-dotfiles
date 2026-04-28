let s:black = [ '#000000', 0 ]
let s:red = [ '#ff0000', 9 ]
let s:yellow = [ '#ffff00', 11 ]
let s:white = [ '#ffffff', 15 ]

if lightline#colorscheme#background() ==# 'light'
  let [s:black, s:white] = [s:white, s:black]
  let [s:red, s:yellow] = [s:yellow, s:red]
endif

let s:p = {'normal': {}, 'inactive': {}, 'insert': {}, 'replace': {}, 'visual': {}, 'tabline': {}}
let s:p.normal.left = [ [ s:white, s:black ], [ s:black, s:white ] ]
let s:p.normal.middle = [ [ s:black, s:white ] ]   
let s:p.normal.right = [ [ s:white, s:black ], [ s:white, s:black ] ]
let s:p.normal.error = [ [ s:black, s:red ] ]
let s:p.normal.warning = [ [ s:black, s:yellow ] ]
let s:p.inactive.left =  [ [ s:white, s:black ], [ s:white, s:black ] ]
let s:p.inactive.middle = [ [ s:white, s:black ] ]
let s:p.inactive.right = [ [ s:white, s:black ], [ s:white, s:black ] ]
let s:p.insert.left = [ [ s:white, s:black], [ s:black, s:white ] ]
let s:p.insert.right = copy(s:p.insert.left)
let s:p.replace.left = [ [ s:white, s:black ], [ s:white, s:black ] ]
let s:p.replace.right = copy(s:p.replace.left)
let s:p.visual.left = [ [ s:white, s:black ], [ s:black, s:white ] ]
let s:p.visual.right = copy(s:p.visual.left)
let s:p.tabline.left = [ [ s:black, s:white ] ]
let s:p.tabline.tabsel = copy(s:p.normal.right)
let s:p.tabline.middle = [ [ s:white, s:black ] ]
let s:p.tabline.right = copy(s:p.normal.right)

let g:lightline#colorscheme#white#palette = lightline#colorscheme#flatten(s:p)
