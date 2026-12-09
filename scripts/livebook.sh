#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# tmux display-menu -T "#[align=centre fg=green]Tools" -x R -y P \
#     "" \
#     "-#[nodim]Track: $track_name" "" "run -b 'printf \"%s\" $quoted_track_name | pbcopy'" \
#     "-#[nodim]Artist: $artist"    "" "" \
#     "-#[nodim]Album: $album"      "" "" \
#     "" \
#     "Copy URL"         c "run -b 'printf \"%s\" $id | pbcopy'" \
#     "Open Spotify"     o "run -b 'source \"$CURRENT_DIR/spotify.sh\" && open_spotify'" \
#     "Play/Pause"       p "run -b 'source \"$CURRENT_DIR/spotify.sh\" && toggle_play_pause'" \
#     "Previous"         b "run -b 'source \"$CURRENT_DIR/spotify.sh\" && previous_track'" \
#     "Next"             n "run -b 'source \"$CURRENT_DIR/spotify.sh\" && next_track'" \
#     "$repeating_label" r "run -b 'source \"$CURRENT_DIR/spotify.sh\" && toggle_repeat $is_repeat_on'" \
#     "$shuffling_label" s "run -b 'source \"$CURRENT_DIR/spotify.sh\" && toggle_shuffle $is_shuffle_on'" \
#     "" \
#     "Close menu"       q "" \


export LIVEBOOK_HOME="$HOME/Documents/livebooks/"

tmux display-menu -T "#[align=centre fg=green]Tools" -x P -y P \
    "" \
    "#[fg=white]Livebook"         l "new-window livebook server --port 8088 --home '$LIVEBOOK_HOME' --name 'live@tuxedo-xps.local' '$LIVEBOOK_HOME'" \
    "" \
    "#[fg=white]Close menu"       q "" \

true
