FROM lscr.io/linuxserver/openssh-server:latest

RUN apk upgrade --no-cache

RUN apk add --no-cache \
    k9s \
    k9s-bash-completion \
    kubectl \
    kubectl-bash-completion \
    ncurses \
    starship \
    starship-bash-completion \
    tmux

RUN mkdir /dotfiles

# kubectl configuration
COPY kubeconfig.yaml /dotfiles/kubeconfig
RUN echo 'export KUBECONFIG="/dotfiles/kubeconfig"' | tee -a /etc/bash/bashrc

# Starship configuration
RUN starship preset -o "/dotfiles/starship.toml" gruvbox-rainbow
RUN sed -i 's//λ/g' "/dotfiles/starship.toml"
RUN sed -i 's//λ/g' "/dotfiles/starship.toml"
RUN echo 'eval "$(starship init bash)"' | tee -a /etc/bash/bashrc
RUN echo 'export STARSHIP_CONFIG="/dotfiles/starship.toml"' | tee -a /etc/bash/bashrc
