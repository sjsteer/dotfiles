# uv. Login shells put this first again in .zprofile.
typeset -U path PATH   # no duplicate entries
export PATH="$HOME/.local/bin:$PATH"
