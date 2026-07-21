# Docker 部署指南

## 一、新增了哪些文件，为什么需要它们

### Dockerfile — 应用的"制作说明书"

告诉 Docker 怎么制作一个可运行的 Spring Boot 镜像。

```
FROM eclipse-temurin:17-jre    ← 基于 JDK 17 的 JRE 环境
COPY target/*.jar app.jar       ← 把你编译好的 JAR 放进去
ENTRYPOINT ["java", "-jar", ...] ← 容器启动时运行这条命令
```

**为什么需要**：你的应用要跑在容器里，容器需要一个"起点"——这个文件就是起点。没有它，Docker 不知道你的应用是什么、怎么跑。

---

### docker-compose.yml — 服务的"编排清单"

```yaml
services:
  app:
    build: .                ← 用当前目录的 Dockerfile 构建
    container_name: springboot-app
    ports: "8001:8000"      ← 宿主机 8001 → 容器 8000
    environment:             ← 传给容器的环境变量
      - SPRING_PROFILES_ACTIVE=docker
    extra_hosts:             ← 让容器里能访问到宿主机
      - "host.docker.internal:host-gateway"
```

**为什么需要**：Dockerfile 只描述了"怎么做一个镜像"，docker-compose 描述了"这个镜像跑起来的时候长什么样"——端口映射、环境变量、网络配置。没有它，你每次启动要敲一长串 `docker run -p 8001:8000 ...` 几十个参数。

---

### application-docker.yaml — Docker 环境专属配置

```yaml
spring.datasource.url: jdbc:mysql://host.docker.internal:3307/test
spring.data.redis.host: host.docker.internal
```

**为什么需要**：在容器里，`localhost` 指的是容器自己，不是你的电脑。所以数据库和 Redis 的地址要从 `localhost` 改成 `host.docker.internal`（Docker 固定的域名，指向宿主机）。这份配置就是为了 Docker 环境准备的，`dev` 环境不受影响。

---

### .dockerignore — 镜像瘦身清单

告诉 Docker 构建镜像时忽略哪些文件（`.idea`、`*.md`、`logs`），让镜像更小、构建更快。

---

## 二、每一步做了什么

### 1. mvn package -DskipTests

```
这个命令在你的电脑上跑，不在 Docker 里。
```

做了：
- Maven 编译你的 Java 源码
- 运行单元测试（-DskipTests 跳过）
- 把所有代码打包成一个 JAR：target/SpringBootApp-0.0.1-BETA.jar

你需要提前做这一步，因为 Dockerfile 里 COPY target/*.jar 依赖这个 JAR 文件存在。

---

### 2. docker compose build

```
这个命令读 Dockerfile，在你的电脑上构建镜像。
```

Docker 一步步执行 Dockerfile 里的指令：

| 步骤 | 做什么 | 耗时 |
|---|---|---|
| FROM eclipse-temurin:17-jre | 下载 JDK 17 的 JRE 基础镜像 | 第一次几分钟，之后用缓存秒级 |
| WORKDIR /app | 在镜像里创建 /app 目录 | 秒级 |
| COPY target/*.jar app.jar | 把你本地编译好的 JAR 复制到镜像里 | 秒级 |
| EXPOSE 8000 | 标记这个镜像需要 8000 端口 | 秒级 |
| ENTRYPOINT [...] | 设定容器启动命令 | 秒级 |

结果：生成一个名为 springboot-app 的 Docker 镜像，里面包含 JDK 17 + 你的 JAR。

---

### 3. docker compose up -d

```
这个命令读 docker-compose.yml，启动容器。
```

Docker 做这几件事：
1. 检查 springboot-app 镜像是否存在（刚才 build 生成了）
2. 创建容器实例（可以理解为"用镜像开了一个新进程"）
3. 配置端口映射：你本机 8001 -> 容器 8000
4. 设置环境变量 SPRING_PROFILES_ACTIVE=docker，Spring Boot 读到这个变量就会加载 application-docker.yaml
5. 添加 DNS 记录，让容器里的 host.docker.internal 可以访问到你的宿主机
6. 启动容器 -> Spring Boot 启动 -> 连接你宿主机的 MySQL 和 Redis

-d 的意思是"后台运行"，不加的话终端会被日志占满。

---

### 4. docker compose logs -f

查看容器输出的日志，-f 是持续跟踪（类似 tail -f）。

---

## 三、改了代码之后的三步

```bash
.\mvnw.cmd package -DskipTests          # ① 重新编译出新的 JAR
docker compose build             # ② 用新 JAR 重新构建镜像
docker compose up -d             # ③ 替换正在运行的容器
```

**为什么每次都要这三步？**

| 步骤 | 解决什么问题 |
|---|---|
| ① mvn package | 容器里的镜像没有 Maven，也没有你的源码，所以要在外面先编译好 |
| ② docker compose build | 镜像里还是旧的 JAR，需要把新 JAR 替换进去 |
| ③ docker compose up -d | 容器还在跑旧的镜像，需要重启才能用新的 |

看懂之后，这三个命令的本质可以理解为：

```
重新编译程序 -> 重新打包镜像 -> 重启服务
```

跟你在 IDEA 里按 Ctrl+F5 重新跑一样，只不过换成了 Docker 环境。

---

## 常用命令速查

```bash
# 构建镜像（第一次）
docker compose build

# 启动
docker compose up -d

# 查看日志
docker compose logs -f

# 停止（不删容器）
docker compose stop

# 停止 + 删容器
docker compose down

# 强制重新构建（不用缓存）
docker compose build --no-cache

# 一行搞定改代码后重新部署
.\mvnw.cmd package -DskipTests && docker compose build && docker compose up -d
```

## 如果 Docker Hub 连不上（国内常见）

Docker Desktop -> Settings -> Docker Engine -> 加入以下镜像源：

```json
{
  "registry-mirrors": [
    "https://docker.m.daocloud.io",
    "https://dockerproxy.com",
    "https://docker.nju.edu.cn"
  ]
}
```

点 Apply & Restart 重启 Docker。