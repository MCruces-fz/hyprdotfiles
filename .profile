#
# ~/.profile 
#
# It's read by greetd at Graphical Session Init and by Login Shells
#

export GOPATH=/opt/go

while read -r d _; do
	case $d in ''|'#'*) continue ;; esac  # avoid blank lines and comments
	case ":$PATH:" in *":$d:"*) ;; *) PATH="$PATH:$d" ;; esac  # add deduplicated
done <<EOF
	$HOME/.local/bin
	$HOME/.cargo/bin       # Rust binaries
	$HOME/.lmstudio/bin    # LM Studio CLI (lms)
	$GOPATH/bin
EOF
unset d
export PATH
