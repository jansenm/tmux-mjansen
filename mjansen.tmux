#!/usr/bin/env bash
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

function load-scripts() {
    true
}

function main() {
    ###
    ### Setup 
    ###

    # 1. Eliminate the escape-sequence delay that causes lag in interactive TUIs
    set -g escape-time 0

    # 2. Prevent OpenCode from breaking your cursor layout via terminal passthrough
    set -g allow-passthrough on

    # 3. Enable focus events so background panes restore their state
    set -g focus-events on

    # 4. Enforce aggressive-resize to align OpenCode's dynamic layouts properly
    setw -g aggressive-resize on

    # Message styling
    set -g message-style 'bg=#00e68a fg=#000000 bold'
    set -g mouse on

    tmux set-option -g status on
    tmux set-option -g status-interval 2
    tmux set-option -g status-position bottom

    tmux setw -g base-index 1
    tmux setw -g pane-base-index 1
    tmux set -g base-index 1
    tmux set -g base-index 1
    tmux set -g renumber-windows on
    load-scripts

    tmux bind-key -T root -N "Move window to the left"  C-S-Left  swap-window -t -1 -d
    tmux bind-key -T root -N "Move window to the right" C-S-Right swap-window -t +1 -d

    tmux bind-key -T root -N "MJansen Space"   C-Space  "switch-client -T mjansen"

    ###
    ### WAYLAND COPY
    ###
    # set -s copy-command 'wl-copy'
    # bind P paste-buffer
    # bind-key -T copy-mode-vi v send-keys -X begin-selection
    # bind-key -T copy-mode-vi V send-keys -X rectangle-toggle
    # unbind -T copy-mode-vi Enter
    # bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'wl-copy'
    # bind-key -T copy-mode-vi Enter send-keys -X copy-pipe-and-cancel 'wl-copy'
    # bind-key -T copy-mode-vi MouseDragEnd1Pane send-keys -X copy-pipe-and-cancel 'wl-copy'

    ###
    ### SCREEN COMPATIBILITY
    ###
    tmux bind-key -T mjansen -N "Enter command line mode" : command-prompt

    # Windows
    tmux bind-key -T mjansen -N "Switch to previous window" C-Space "last-window"
    tmux bind-key -T mjansen -N "Create a new window" C-c "new-window"
    tmux bind-key -T mjansen -N "Create a new window" c   "new-window"
    tmux bind-key -T mjansen -N "Destroy active window" C-k confirm-before -p "kill-window #W? (y/n)" kill-window
    tmux bind-key -T mjansen -N "Destroy active window" k   confirm-before -p "kill-window #W? (y/n)" kill-window
    tmux bind-key -T mjansen -N "Present a list of all windows for selection." , choose-tree -Zw
    tmux bind-key -T mjansen -N "Prompt for a window name or number to switch to." \' command-prompt -p index "select-window -t ':%%'"
    tmux bind-key -T mjansen -N "Refresh active window" C-l  refresh-client
    tmux bind-key -T mjansen -N "Refresh active window" l    refresh-client
    tmux bind-key -T mjansen -N "Rename active window" A command-prompt -I "#W" "rename-window -- '%%'"
    tmux bind-key -T mjansen -N "Send the command character to window" a "send-prefix"
    tmux bind-key -T mjansen -N "Show number and title of active window" i display-message
    tmux bind-key -T mjansen -N "Switch to previous window" C-a "last-window"
    tmux bind-key -T mjansen -N "Switch to the next window" C-n "next-window"
    tmux bind-key -T mjansen -N "Switch to the next window" n   "next-window"
    tmux bind-key -T mjansen -N "Switch to the previous window" C-p "previous-window"
    tmux bind-key -T mjansen -N "Switch to window 0" 0 select-window -t :=0
    tmux bind-key -T mjansen -N "Switch to window 1" 1 select-window -t :=1
    tmux bind-key -T mjansen -N "Switch to window 2" 2 select-window -t :=2
    tmux bind-key -T mjansen -N "Switch to window 3" 3 select-window -t :=3
    tmux bind-key -T mjansen -N "Switch to window 5" 4 select-window -t :=4
    tmux bind-key -T mjansen -N "Switch to window 5" 5 select-window -t :=5
    tmux bind-key -T mjansen -N "Switch to window 6" 6 select-window -t :=6
    tmux bind-key -T mjansen -N "Switch to window 7" 7 select-window -t :=7
    tmux bind-key -T mjansen -N "Switch to window 8" 8 select-window -t :=8
    tmux bind-key -T mjansen -N "Switch to window 9" 9 select-window -t :=9

    # Panes
    tmux bind-key -T mjansen -N "Split the active pane horizontally" % split-window -h -c "#{pane_current_path}"
    tmux bind-key -T mjansen -N "Focus the next pane" -r Tab "select-pane -t :.+"
    tmux bind-key -T mjansen -N "Kill the active pane" x confirm-before -p "kill-pane #P? (y/n)" kill-pane


    # Help
    tmux bind-key -T mjansen -N "Show key bindings" ? list-keys 

    ###
    ### Personal bindings
    ###
    tmux bind-key -T mjansen -N "Reload Configuration" r source-file ~/.tmux.conf \; display-message "Config reloaded..."

    # Fous Panes by C-Cursor
    tmux bind-key -T mjansen -N "Focus the right pane" C-Right select-pane -R
    tmux bind-key -T mjansen -N "Focus the left pane"  C-Left select-pane -L
    tmux bind-key -T mjansen -N "Focus the upper pane" C-Up select-pane -U
    tmux bind-key -T mjansen -N "Focus the lower pane" C-Down select-pane -D

    tmux bind-key -T mjansen -N "Split window horzontically" \| split-window -h -c "#{pane_current_path}"
    tmux bind-key -T mjansen -N "Split window vertically" _  split-window -c "#{pane_current_path}"

    tmux bind-key -T mjansen -N "Zoom the active pane" z resize-pane -Z

    tmux bind-key -T mjansen -N "Show buffers" \# list-buffers
    tmux bind-key -T mjansen -N "Choose buffer to paste from list" \= choose-buffer -Z
    tmux bind-key -T mjansen -N "Enter copy-mode" ] copy-mode
    tmux bind-key -T mjansen -N "Enter copy-mode" b copy-mode
    tmux bind-key -T mjansen -N "Synchronize panes" a set-window-option synchronize-panes

    tmux bind-key -T mjansen -N "Show livebook menu"          P run -b "source $CURRENT_DIR/scripts/livebook.sh"

    tmux bind-key -T mjansen -N "Choose a window from list"   w   choose-tree -Zw
    tmux bind-key -T mjansen -N "Choose a window from list"   C-w choose-tree -Zw
    tmux bind-key -T mjansen -N "Choose a session from list"  s   choose-tree -Zs
    tmux bind-key -T mjansen -N "Choose a session from list"  C-s choose-tree -Zs

    tmux bind-key -T mjansen -N "Select a window for join-pane" j choose-window -F "#{window_index}: #{window_name}" "join-pane -h -t %%"
    tmux bind-key -T mjansen -N "Select a window for join-pane" J choose-window -F "#{window_index}: #{window_name}" "join-pane -v -t %%"


    # set inactive/active window styles
    tmux set -g window-style 'fg=colour247,bg=colour236'
    tmux set -g window-active-style 'fg=colour250,bg=black'

    # pane border
    tmux set -g pane-border-style bg=colour235
    tmux set -g pane-border-style fg=colour238
    tmux set -g pane-active-border-style bg=colour236
    tmux set -g pane-active-border-style fg=colour51

    is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
    | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|l?n?vim?x?|fzf|mc)(diff)?$'"
    tmux if-shell -b '[ "$(echo "$tmux_version >= 3.0" | bc)" = 1 ]' \
      "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\\\'  'select-pane -l'"

    # Plugins
    tmux bind-key -T mjansen -N "open playbook" p  run-shell "$HOME/.tmux/plugins/tome/tome-open-playbook"
    tmux bind-key -T mjansen -N "extract key"   tab run-shell ~/".tmux/plugins/extrakto/scripts/open.sh \"#{pane_id}\""
    tmux bind-key -T mjansen -N "fzf"           C-f run-shell  "$HOME/.tmux/plugins/tmux-fzf/main.sh"

    tmux bind-key -T mjansen -N "floax window" C-y run-shell "$HOME/.tmux/plugins/tmux-floax/scripts/floax.sh"
    tmux bind-key -T mjansen -N "floax menu"   y   run-shell "$HOME/.tmux/plugins/tmux-floax/scripts/menu.sh"

    tmux bind-key -T mjansen -N "Editor Menü"  C-d display-menu -T "#[align=centre]Dotfiles" -x C -y C \
          "alias"               a  "display-popup -w90% -h90% -E 'vim ~/.alias'" \
          "bashrc"              b  "display-popup -w90% -h90% -E 'vim ~/.bashrc'" \
          "bash_profile"        p  "display-popup -w90% -h90% -E 'vim ~/.bash_profile'" \
          "tmux.conf"           t  "display-popup -w90% -h90% -E 'vim ~/.tmux.conf'" \
          "vimrc"               v  "display-popup -w90% -h90% -E 'vim ~/.vim/vimrc'" \
          "Exit"                q  ""

}
main
