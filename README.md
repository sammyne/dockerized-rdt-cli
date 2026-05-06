# dockerized-rdt-cli

[rdt-cli](https://github.com/public-clis/rdt-cli) 的 Docker 封装 — 一个用于浏览帖子、阅读内容和搜索 Reddit 的终端 CLI 工具。

## 构建

```bash
docker build -t sammyne/rdt-cli .
```

## 快速开始

```bash
# 查看帮助
docker run --rm sammyne/rdt-cli --help

# 浏览热门帖子（无需认证）
docker run --rm sammyne/rdt-cli popular

# 浏览指定 subreddit
docker run --rm sammyne/rdt-cli sub golang

# 搜索 Reddit
docker run --rm sammyne/rdt-cli search "docker best practices"
```

## 认证使用

rdt-cli 将认证配置存储在 `~/.config/rdt-cli/`。如需使用需要认证的功能，请将该目录从宿主机挂载到容器中：

```bash
docker run --rm -v ~/.config/rdt-cli:/root/.config/rdt-cli sammyne/rdt-cli <command>
```

> **注意：** 浏览器 Cookie 提取（`--browser`）在容器内不可用。请先在宿主机上完成认证，然后挂载配置目录。

## 冒烟测试

```bash
docker run --rm sammyne/rdt-cli --help       # 应输出使用说明
docker run --rm sammyne/rdt-cli popular      # 应列出热门帖子
```

## 限制

- 容器内无法提取浏览器 Cookie（无法访问宿主机浏览器）。
- 认证必须在宿主机上配置，然后挂载到容器中使用。
