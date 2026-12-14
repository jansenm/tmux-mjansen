# Tmux Plugin Manager
#  CTRL-I   => install
#  CTRL-U   => update
set -g @plugin 'tmux-plugins/tpm'

# Sensible tmux defaults
set -g @plugin 'tmux-plugins/tmux-sensible'

# A theme
set -g @plugin "janoamaral/tokyo-night-tmux"

# Nice status bar
set -g @plugin 'erikw/tmux-powerline'

# Seemlessly navigate between tmux and vim panes
#  CTRL-[hjkl]
set -g @vim_navigator_mapping_prev ""  # removes the C-\ binding
set -g @plugin 'christoomey/vim-tmux-navigator'


# Floating Window in tmux
set -g @floax-bind 'C-Y'
set -g @floax-bind-menu 'y'
set -g @plugin 'omerxx/tmux-floax'

# Integration with fzf
set -g @plugin 'sainnhe/tmux-fzf'

# Playbook Plugin (VIM Plugin too)
set -g @plugin 'laktak/tome'

# Extract Text from Terminal
# set -g @extrakto_key 'tab'
set -g @plugin 'laktak/extrakto'

# Improved help page
set -g @plugin 'james1236/tmux-cheatsheet'

