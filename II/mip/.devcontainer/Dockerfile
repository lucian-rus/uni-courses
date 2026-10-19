FROM ubuntu:24.04

# install base tools
RUN apt-get update && apt-get install -y \
    curl \
    gdb \
    git \
    default-jre \
    openjdk-25-jdk 

# # configure zshrc
# RUN echo 'export PS1="%B%F{cyan}%n @ %~ %% %f%b"' >> ~/.zshrc \
#     && chsh -s /usr/bin/zsh