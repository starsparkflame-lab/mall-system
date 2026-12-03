# 零食商城系统（mall-system）

基于 **Spring Boot 2.2.2 + MyBatis-Plus + Vue 2** 的前后端分离零食商城，包含**前台商城**与**后台管理**两套界面，
支持商品分类、商品管理、秒杀专区、购物车、订单、优惠券、用户/商家管理、评论与文件上传。

> 在线演示：<https://shop.starblaze.cc.cd>（前台） · <https://shop.starblaze.cc.cd/admin/>（后台，账号 `admin` / `admin`）

---

## 一、技术栈

| 层 | 技术 |
|---|---|
| 后端 | Spring Boot 2.2.2、MyBatis-Plus 2.1.1、MySQL 8、Druid |
| 前台商城 | Vue 2、Vue Router、vue-resource、Element UI、Swiper |
| 后台管理 | Vue 2、Element UI、ECharts、Vue CLI 4 |
| 构建 | Maven、npm |

## 二、目录结构

```
mall-system/
├── pom.xml
├── docs/                                    项目文档
│   ├── springbootr3e34gsk数据库文档.doc      数据库设计说明
│   └── springboot开发文档.docx               开发说明
├── 1-启动后端.bat                             Windows 一键启动后端
├── 2-启动后台管理.bat                         Windows 一键启动后台管理
├── 3-启动前台商城.bat                         Windows 一键启动前台商城
├── db/springbootr3e34gsk.sql                建库脚本（18 张表，含演示数据）
└── src/main/
    ├── java/com/.../                          controller / service / mapper / entity
    └── resources/
        ├── application.yml                    端口 8088、context-path /springbootr3e34gsk
        ├── mapper/*.xml                       MyBatis 映射
        ├── static/upload/                     49 张演示图片
        ├── admin/admin/                       后台管理前端（独立 Vue 工程）
        └── front/front/                       前台商城前端（独立 Vue 工程）
```

## 三、快速启动

### 1. 环境

- JDK 8
- Maven 3.6+
- Node.js 16 / 18 / 20 + npm
- MySQL 8

### 2. 建库导数据

```bash
mysql -uroot -p123456 -e "CREATE DATABASE springbootr3e34gsk DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_general_ci;"
mysql -uroot -p123456 springbootr3e34gsk < db/springbootr3e34gsk.sql
```

### 3. 改配置

`src/main/resources/application.yml`：

```yaml
server:
  port: 8088
  servlet:
    context-path: /springbootr3e34gsk
spring:
  datasource:
    url: jdbc:mysql://127.0.0.1:3306/springbootr3e34gsk?useUnicode=true&characterEncoding=utf-8&serverTimezone=GMT%2B8&useSSL=false
    username: root
    password: 123456
```

### 4. 启动后端

```bash
mvn -DskipTests clean package
java -jar target/springbootr3e34gsk-0.0.1-SNAPSHOT.jar
```
接口根路径：`http://localhost:8088/springbootr3e34gsk/`

### 5. 启动前台商城

```bash
cd src/main/resources/front/front
npm install --legacy-peer-deps
set NODE_OPTIONS=--openssl-legacy-provider   # Windows；Linux/macOS 用 export
npm run serve      # http://localhost:8082
npm run build      # 产物 dist/
```

### 6. 启动后台管理

```bash
cd src/main/resources/admin/admin
npm install --legacy-peer-deps
set NODE_OPTIONS=--openssl-legacy-provider
npm run serve      # http://localhost:8081
npm run build
```

> Node 18+ 必须加 `--openssl-legacy-provider`，否则 webpack4 会报 `ERR_OSSL_EVP_UNSUPPORTED`。

### 7. 默认账号

| 端 | 账号 | 密码 |
|---|---|---|
| 后台管理 | `admin` | `admin` |
| 前台用户 | 见 `yonghu` 表 | — |

## 四、功能一览

**前台**：首页轮播 · 零食分类 · 商品列表/详情 · 秒杀专区 · 购物车 · 下单与地址 · 优惠券 · 我的订单 · 收藏 · 评论 · 个人中心

**后台**：数据看板（ECharts）· 用户管理 · 商家管理 · 零食分类 · 零食信息 · 秒杀专区 · 轮播图 · 订单管理 · 评论管理 · 优惠券 · 系统公告 · 留言板 · 文件上传

## 五、部署到服务器（Nginx 示例）

```nginx
server {
    listen 80;
    server_name shop.example.com;

    root /opt/mall/front-dist;          # 前台 build 产物
    index index.html;
    client_max_body_size 300m;

    location ^~ /springbootr3e34gsk/ {  # 必须 ^~，否则会被静态资源正则抢走
        proxy_pass http://127.0.0.1:8088;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }

    location ^~ /admin/ {               # 后台 build 产物
        root /opt/mall;
        try_files $uri $uri/ /admin/index.html;
    }

    location ~* \.(?:css|js|jpg|png|woff2?)$ {
        expires 30d;
        add_header Cache-Control "public, max-age=2592000, immutable";
    }

    location / { try_files $uri $uri/ /index.html; }
}
```

## 六、说明

- 本项目为学习/课程作品，演示数据中的账号密码仅用于本地测试。
- `db/springbootr3e34gsk.sql` 里 `users` 表密码为明文，仅为兼容原始代码，生产环境请改为加密存储。
- 上传文件默认落在 `static/upload/`，生产建议改到独立目录并用 Nginx 直出。
