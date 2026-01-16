FROM node:12-bullseye
LABEL maintainer="qinyuhangxiaoxiang@gmail.com"

# 使用 Debian 归档源（Stretch 已过期）
# RUN sed -i 's/deb.debian.org/archive.debian.org/g' /etc/apt/sources.list && \
#    sed -i 's/security.debian.org/archive.debian.org/g' /etc/apt/sources.list && \
#    sed -i '/stretch-updates/d' /etc/apt/sources.list

# 安装 zsh 和必要工具
RUN apt-get update && apt-get install -y \
    zsh \
    git \
    curl \
    autojump \
    less \
    man-db \
    sudo \
    ca-certificates \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

ARG USERNAME=node
RUN echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended \
 && git clone https://github.com/zsh-users/zsh-autosuggestions \
    ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions \
 && git clone https://github.com/zsh-users/zsh-syntax-highlighting \
    ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting

# 复制 zshrc 配置
COPY .zshrc.docker /root/.zshrc

WORKDIR /app
ENTRYPOINT ["/bin/zsh"]
