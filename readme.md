## docker build

1. Docker 构建镜像

   ```shell
   docker build -t 镜像名:tag .
   ```

2. Docker 运行容器

   ```shell
   docker run -d -p 6933:6933 --restart unless-stopped --name 容器名 镜像名:tag
   docker run -d -p 6933:6933 -v $(pwd):/app --restart unless-stopped --name 容器名 镜像名:tag

   docker ps --format "{{.Names}}"
   docker stop 容器名
   docker start 容器名

   docker rm 容器名
   docker rmi 镜像名:tag
   ```

## `docker run` 全解析

`docker run` 是 Docker CLI 中用于创建并启动一个新容器的核心命令。它的完整语法如下：

```bash
docker run [OPTIONS] IMAGE [COMMAND] [ARG...]
```

下面是对 **`docker run` 所有常用选项（options）** 的详细说明，按照功能分类整理。虽然 Docker 官方文档会随版本更新而变化，但以下内容适用于当前主流版本（截至 Docker 25.x）。

---

## 🧱 一、容器运行控制

| 选项                       | 说明                                                                     |
| -------------------------- | ------------------------------------------------------------------------ |
| `--name string`            | 为容器指定一个名称（如未指定，Docker 自动生成随机名）                    |
| `-d, --detach`             | 后台运行容器（detached mode）                                            |
| `-it, --interactive --tty` | 交互式运行（`-i` 保持 STDIN 打开，`-t` 分配伪 TTY）                      |
| `--rm`                     | 容器退出后自动删除（不能与 `-d` 同时使用）                               |
| `--restart string`         | 重启策略（`no`、`on-failure[:max-retries]`、`always`、`unless-stopped`） |
| `--stop-signal string`     | 设置停止容器的信号（默认 `SIGTERM`）                                     |
| `--stop-timeout int`       | 容器停止前等待的秒数（默认 10 秒）                                       |
| `--init`                   | 在容器内运行一个 init 进程（处理僵尸进程）                               |

---

## 📦 二、镜像与命令

| 选项                 | 说明                                 |
| -------------------- | ------------------------------------ |
| `IMAGE`              | 要运行的镜像名（如 `nginx:latest`）  |
| `[COMMAND] [ARG...]` | 覆盖镜像默认的 CMD（如 `/bin/bash`） |

---

## 🌐 三、网络设置

| 选项                   | 说明                                                                  |
| ---------------------- | --------------------------------------------------------------------- |
| `--network string`     | 连接容器到指定网络（如 `bridge`、`host`、`none`、自定义网络名）       |
| `-p, --publish list`   | 发布容器端口到主机（格式：`hostPort:containerPort`，如 `-p 8080:80`） |
| `-P, --publish-all`    | 随机映射所有暴露的端口（Dockerfile 中 `EXPOSE` 的端口）               |
| `--dns list`           | 设置容器使用的 DNS 服务器                                             |
| `--hostname string`    | 设置容器主机名（`-h`）                                                |
| `--mac-address string` | 设置容器 MAC 地址                                                     |
| `--ip string`          | 指定容器在自定义网络中的 IPv4 地址                                    |
| `--ip6 string`         | 指定 IPv6 地址（需启用 IPv6 支持）                                    |

---

## 💾 四、存储与卷（Volumes）

| 选项                                 | 说明                                                           |
| ------------------------------------ | -------------------------------------------------------------- |
| `-v, --volume list`                  | 挂载卷或主机目录（格式：`host_path:container_path[:options]`） |
| `--mount type=volume/bind/tmpfs,...` | 更现代、更显式的挂载方式（推荐替代 `-v`）                      |
| `--tmpfs list`                       | 挂载 tmpfs 文件系统到容器（如 `--tmpfs /tmp`）                 |
| `--read-only`                        | 将容器根文件系统设为只读                                       |
| `--storage-opt list`                 | 存储驱动选项（如 `size=120G`，取决于驱动）                     |

---

## 🧑‍💻 五、用户与权限

| 选项                  | 说明                                                                         |
| --------------------- | ---------------------------------------------------------------------------- |
| `-u, --user string`   | 指定容器内运行命令的用户（格式：`uid[:gid]` 或 `user[:group]`）              |
| `--group-add list`    | 添加额外的用户组                                                             |
| `--privileged`        | 赋予容器扩展权限（访问所有设备，慎用！）                                     |
| `--cap-add list`      | 添加 Linux capabilities（如 `NET_ADMIN`, `SYS_TIME`）                        |
| `--cap-drop list`     | 移除 capabilities（增强安全）                                                |
| `--security-opt list` | 安全选项（如 `seccomp=unconfined`, `apparmor=unconfined`, `label:type:...`） |

---

## 📊 六、资源限制（CPU / 内存 / IO）

| 选项                                     | 说明                                                    |
| ---------------------------------------- | ------------------------------------------------------- |
| `-m, --memory bytes`                     | 限制内存使用（如 `512m`, `1g`）                         |
| `--memory-reservation bytes`             | 软内存限制（低于 `--memory`）                           |
| `--memory-swap bytes`                    | 内存 + 交换空间总限制（需配合 `--memory`）              |
| `--memory-swappiness int`                | 控制内存交换倾向（0-100，默认 -1 表示继承主机）         |
| `--oom-kill-disable`                     | 禁用 OOM killer（慎用）                                 |
| `--cpus decimal`                         | 限制 CPU 核心数（如 `--cpus=1.5`）                      |
| `--cpu-shares int`                       | CPU 权重（默认 1024，相对值）                           |
| `--cpuset-cpus string`                   | 绑定 CPU 核心（如 `0-3` 或 `1,3`）                      |
| `--cpuset-mems string`                   | 绑定内存节点（NUMA 架构）                               |
| `--blkio-weight uint16`                  | Block IO 权重（10-1000）                                |
| `--device-read-bps / --device-write-bps` | 限制设备读写带宽（如 `--device-read-bps /dev/sda:1mb`） |

---

## 📝 七、日志与监控

| 选项                             | 说明                                                            |
| -------------------------------- | --------------------------------------------------------------- |
| `--log-driver string`            | 指定日志驱动（如 `json-file`, `syslog`, `journald`, `fluentd`） |
| `--log-opt list`                 | 日志驱动选项（如 `max-size=10m`, `max-file=3`）                 |
| `--health-cmd string`            | 健康检查命令                                                    |
| `--health-interval duration`     | 健康检查间隔（默认 30s）                                        |
| `--health-timeout duration`      | 健康检查超时（默认 30s）                                        |
| `--health-retries int`           | 连续失败多少次才标记为 unhealthy                                |
| `--health-start-period duration` | 容器启动后等待多久开始健康检查                                  |

---

## 🔐 八、安全与隔离

| 选项                 | 说明                                                      |
| -------------------- | --------------------------------------------------------- |
| `--pid string`       | PID 命名空间模式（如 `host` 共享主机 PID）                |
| `--uts string`       | UTS 命名空间（`host` 可共享主机 hostname）                |
| `--ipc string`       | IPC 命名空间（`host` 共享主机 IPC）                       |
| `--userns string`    | 用户命名空间（需 Docker 启用 user namespace remapping）   |
| `--cgroupns string`  | cgroup 命名空间（`host` 或 `private`）                    |
| `--isolation string` | 隔离技术（Windows 用 `process`/`hyperv`，Linux 通常忽略） |

---

## 🌍 九、环境与变量

| 选项                   | 说明                                            |
| ---------------------- | ----------------------------------------------- |
| `-e, --env list`       | 设置环境变量（如 `-e MYSQL_ROOT_PASSWORD=123`） |
| `--env-file list`      | 从文件加载环境变量（每行 `KEY=VALUE`）          |
| `-w, --workdir string` | 设置容器内工作目录                              |

---

## 📎 十、其他实用选项

| 选项                  | 说明                                                        |
| --------------------- | ----------------------------------------------------------- |
| `--entrypoint string` | 覆盖镜像的 ENTRYPOINT                                       |
| `--label list`        | 为容器添加元数据标签（如 `--label env=prod`）               |
| `--platform string`   | 指定平台（如 `linux/amd64`, `linux/arm64`，用于多架构镜像） |
| `--pull string`       | 控制是否拉取镜像（`missing`（默认）, `never`, `always`）    |

---

## ✅ 示例

```bash
# 后台运行 nginx，映射 8080 端口，自动删除
docker run -d -p 8080:80 --rm --name my-nginx nginx

# 交互式运行 Ubuntu 并进入 bash
docker run -it ubuntu /bin/bash

# 挂载本地目录，设置环境变量，限制内存
docker run -v $(pwd):/app -e DEBUG=1 -m 512m alpine:latest top
```

---

## 📚 官方文档参考

- 官方 `docker run` 文档：https://docs.docker.com/engine/reference/run/
- 查看当前 Docker 版本支持的完整选项：
  ```bash
  docker run --help
  ```

> 💡 提示：不同 Docker 版本可能略有差异。建议在使用前运行 `docker version` 确认版本，并结合 `docker run --help` 查看本地支持的选项。

如需某类选项的深入解释（如卷、网络、安全），欢迎继续提问！
