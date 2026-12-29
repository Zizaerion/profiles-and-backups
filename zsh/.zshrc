# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
unsetopt beep
bindkey -e
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/nathan/.zshrc'

autoload -Uz compinit promptinit && promptinit 
autoload add-zsh-hook vcs_info
compinit
promptinit
add-zsh-hook precmd vcs_info
line precmd() {print "" }
# End of lines added by compinstall
#
[[ $- != *i* ]] && return

#aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'

#syntax highlighting
#source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

#autosuggestions
#source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

#keybinds
bindkey "^[[H" 	beginning-of-line
bindkey "^[[F" 	end-of-line
bindkey "^[[3~" delete-char

setopt prompt_subst

#setting up the vcs_info_msg_0 variable for use in prompt
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' unstagedstr ' *'
zstyle ':vcs_info:*' stagedstr ' +'
zstyle ':vcs_info:*' formats	'(%b%u%c)'
zstyle ':vcs_info:*' actionformats	'(%b|%a%u%c)'

#Define custom prompt theme
prompt_mytheme_setup() {
	#Declaring some variables
	local _lineup=$'\e[1A'
	local _linedown=$'\e[1B'
	NEWLINE=$'\n'

	#Prompt
	PROMPT="%F{blue}(%f%F{red}%n%F{blue}@%f%F{red}%m%f%F{blue})%f%F{red}-%f%F{blue}(%f%F{red}%T%F{blue}-%f%F{red}%W%f%F{blue})%f%F{red}-%f%F{blue}(%f%F{red}%~%F{blue})%f${NEWLINE}%F{blue}[%f%F{red}%(!.#.$)%f%F{blue}]%f%F{white}>%f "
}

# Add my custom theme to promptsys
prompt_themes+=( mytheme )

#prompt will be set to my custom theme
prompt mytheme

export PATH=/home/nathan/.local/bin:$PATH
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$UID/bus
export XDG_RUNTIME_DIR=/run/user/$UID
