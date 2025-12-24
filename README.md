# 小程序开发用 docker 镜像
小程序需要使用node.js v12，现在在新版的macOS26下甚至都无法成功安装，
使用Docker来运行则可以避免这些问题。

默认用户使用zsh和oh-my-zsh

## 构建方式

```shell
docker build . -t dev_mini
```

## 使用方式
### zsh使用方式:
```shell
cd PATH_TO_MINI_PROGRAM_REPO

docker run -it --rm -v $PWD:/work/${PWD##*/}_docker -v $HOME/.ssh:/root/.ssh -v $HOME/.zshrc:/root/.zshrc -v $HOME/.zsh_history:/root/.zsh_history -v $HOME/.oh-my-zsh:/root/.oh-my-zsh --network=host -w /work/${PWD##*/}_docker --entrypoint /bin/zsh dev_mini
```

### bash使用方式
```shell
cd PATH_TO_MINI_PROGRAM_REPO

docker run -it --rm -v $PWD:/work/${PWD##*/}_docker -v $HOME/.ssh:/root/.ssh -v $HOME/.bashrc:/root/.bashrc -v $HOME/.bash_history:/root/.bash_history --network=host -w /work/${PWD##*/}_docker --entrypoint /bin/bash dev_mini
```

### 直接配置alias
在zshrc或者bashrc可以配置alias，方便使用。
```shell
alias dev_mini='docker run -it --rm -v $PWD:/work/${PWD##*/}_docker -v $HOME/.ssh:/root/.ssh -v $HOME/.zshrc:/root/.zshrc -v $HOME/.zsh_history:/root/.zsh_history -v $HOME/.oh-my-zsh:/root/.oh-my-zsh --network=host -w /work/${PWD##*/}_docker --entrypoint /bin/zsh dev_mini'
```

> **注意**: alias 中必须使用**单引号** `'...'`，这样 `$PWD` 和 `${PWD##*/}` 会在每次运行时才展开，而不是定义时展开。
