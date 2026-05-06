# 需求

## 目标与背景

将 [rdt-cli](https://github.com/public-clis/rdt-cli)（Python ≥ 3.10 的 Reddit 终端客户端）打包为 Docker 镜像，使其成为一个即开即用的 CLI 容器。同时在 README.md 中提供完整的容器化部署教程。

本仓库本身不包含应用源码，仅负责 Docker 打包与文档。镜像名称为 `sammyne/rdt-cli`。

## 功能需求列表

### 核心功能

- **Dockerfile**：多阶段构建，将 rdt-cli 从 GitHub 源码安装并打包为最小运行镜像
  - Builder 阶段：基于 `python:3.13-slim-trixie`（Debian Trixie），安装 `git`，通过 `pip install git+https://github.com/public-clis/rdt-cli.git@v0.4.1` 安装固定版本
  - Runtime 阶段：基于 `python:3.13-slim-trixie`，仅复制 Python 包和 `rdt` 入口脚本，不含 `git`
  - `ENTRYPOINT` 设为 `["rdt"]`，容器即 CLI 的直接替代品
- **README.md**：容器化部署教程，包含：
  - 项目简介
  - 构建镜像命令（`docker build -t sammyne/rdt-cli .`）
  - 基本使用示例（无需认证的命令）
  - 认证使用方式（挂载 `~/.config/rdt-cli/` 目录）
  - 冒烟测试命令

### 扩展功能

- 无（保持最小化，仅做 Docker 打包和文档）

## 非功能需求

- **镜像体积**：使用 `slim` 基础镜像 + 多阶段构建，最终镜像不含 git 等构建工具
- **安全**：不在镜像中嵌入任何认证凭据；认证通过运行时挂载宿主机目录实现
- **兼容性**：基础镜像为 `python:3.13-slim-trixie`（Debian Trixie + Python 3.13），满足上游 `requires-python = ">=3.10"` 要求
- **可维护性**：Dockerfile 结构简洁，注释清晰
- **测试要求**：通过 `docker run --rm sammyne/rdt-cli --help` 和 `docker run --rm sammyne/rdt-cli popular` 进行冒烟测试

## 边界与不做事项

- 不修改 rdt-cli 的源码
- 不实现浏览器 cookie 提取（容器内无法访问宿主机浏览器，此为已知限制）
- 不提供 docker-compose 编排（单容器 CLI 工具无需编排）
- 不发布到任何镜像仓库

## 假设与约束

- **技术假设**：上游 `v0.4.1` tag 持续可用且可通过 pip 安装
- **资源约束**：仅涉及 Dockerfile 和 README.md 两个文件
- **环境约束**：用户需自行安装 Docker；认证需在宿主机上先完成 `rdt auth` 配置

---
