# .bashrc

HISTSIZE=-1
HISTFILESIZE=-1

export http_proxy=http://proxy.elvees.com:3128
export https_proxy=$http_proxy
export ftp_proxy=$http_proxy
export no_proxy=10.0.0.0/8,127.0.0.1,192.168.0.0/16,.elvees.com,.elvees-nix.com,localhost

module use /usr/corp/Projects/ipcam-vip1/modules
module use /usr/corp/eltools/modules

# Source global definitions
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]
then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
	for rc in ~/.bashrc.d/*; do
		if [ -f "$rc" ]; then
			. "$rc"
		fi
	done
fi

unset rc
. "$HOME/.cargo/env"
eval "$(fzf --bash)"

# opencode
export PATH=/home/dstepanov/.opencode/bin:$PATH
