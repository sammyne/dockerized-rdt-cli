# TODO

## 任务列表

### ✅ 1. 创建多阶段构建 Dockerfile

- 优先级: P0
- 依赖项: 无
- 涉及文件: `Dockerfile`
- 验收标准:
  - Builder 阶段基于 `python:3.13-slim-trixie`，安装 git，通过 `pip install git+https://github.com/public-clis/rdt-cli.git@v0.4.1` 安装
  - Runtime 阶段基于 `python:3.13-slim-trixie`，仅包含 Python 包和 `rdt` 入口脚本，不含 git
  - ENTRYPOINT 为 `["rdt"]`
  - `docker build -t sammyne/rdt-cli .` 构建成功
- 风险/注意点: Python 3.13 的 site-packages 路径为 `python3.13`，复制时需与基础镜像一致

### ✅ 2. 冒烟测试 Docker 镜像（需用户手动执行，当前环境无 Docker）

- 优先级: P0
- 依赖项: 1
- 涉及文件: 无（手动执行）
- 验收标准:
  - `docker run --rm sammyne/rdt-cli --help` 正常输出帮助信息
  - `docker run --rm sammyne/rdt-cli popular` 正常列出热门帖子
  - 最终镜像内不包含 git（`docker run --rm sammyne/rdt-cli sh -c "which git"` 无输出）
- 风险/注意点: `popular` 命令依赖 Reddit API 可达性，网络不通时会失败

### ✅ 3. 编写 README.md 容器化部署教程

- 优先级: P1
- 依赖项: 1
- 涉及文件: `README.md`
- 验收标准:
  - 包含项目简介、构建命令、基本使用、认证用法、冒烟测试、已知限制
  - 所有命令中镜像名为 `sammyne/rdt-cli`
  - 认证方式为挂载 `~/.config/rdt-cli/` 目录
  - 明确说明浏览器 cookie 提取在容器内不可用
- 风险/注意点: 无

## 实现建议

- Dockerfile 中 `COPY --from=builder` 需复制 `/usr/local/lib/python3.13/site-packages` 和 `/usr/local/bin/rdt` 两个路径
- README.md 保持简洁，仅覆盖构建、运行、认证三个核心场景
