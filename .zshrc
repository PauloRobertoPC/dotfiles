# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# aliases in another file to declutter the zshrc
source ~/.zsh_aliases
export EDITOR="nvim"
export VISUAL="nvim"


# z plugin stuffs
if [[ ! -d ~/.zplug ]]; then
    git clone https://github.com/zplug/zplug ~/.zplug
fi

source ~/.zplug/init.zsh

zplug "zsh-users/zsh-autosuggestions"
zplug "zsh-users/zsh-syntax-highlighting", defer:2
zplug "romkatv/powerlevel10k", as:theme

# Install plugins if there are plugins that have not been installed
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# Then, source plugins and add commands to $PATH
zplug load

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# To customize prompt, run `p10k configure` or edit ~/dotfiles/user/zsh/.p10k.zsh.
[[ ! -f ~/dotfiles/user/zsh/.p10k.zsh ]] || source ~/dotfiles/user/zsh/.p10k.zsh
eval "$(atuin init zsh)"

# Created by `pipx` on 2024-11-16 23:52:02
export PATH="$PATH:/home/pinto/.local/bin"
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/pinto/.lmstudio/bin"

. "$HOME/.atuin/bin/env"
export LIBVIRT_DEFAULT_URI="qemu:///system"
