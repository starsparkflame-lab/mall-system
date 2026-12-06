# 零食商城系统（mall-system）

基于 **Spring Boot + MyBatis-Plus + Vue 2** 的前后台分离商城，包含**前台商城**与**后台管理**两套界面。

支持商品分类、商品管理、秒杀专区、购物车、订单、优惠券、用户与商家管理、评论与文件上传。

## 技术栈

| 层 | 技术 |
|---|---|
| 后端 | Java 8 · Spring Boot 2.2.2 · MyBatis-Plus 2.1.1 · MySQL 8 · Druid |
| 后台管理 | Vue 2 · Element UI |
| 前台商城 | Vue 2 · Vue Router · vue-resource · Swiper |

## 目录结构

```
mall-system/
├── 1-启动后端.bat              Windows 一键启动
├── 2-启动后台管理.bat
├── 3-启动前台商城.bat
├── db/
│   └── springbootr3e34gsk.sql  数据库脚本（建表 + 初始数据）
├── pom.xml                     Maven 配置
├── package.json                前端依赖
└── src/main/
    ├── java/                   后端源码
    │   └── com/...
    │       ├── controller/     接口层
    │       ├── service/        业务层
    │       ├── dao/            数据访问
    │       ├── entity/         实体
    │       └── utils/          工具类
    └── resources/
        ├── admin/admin/        后台管理前端（Vue 源码）
        ├── front/front/        前台商城前端（Vue 源码）
        ├── mapper/             MyBatis XML
        └── static/             静态资源
```

## 快速启动

### 1. 导入数据库

```bash
mysql -u root -p < db/springbootr3e34gsk.sql
```

数据库名：`springbootr3e34gsk`

### 2. 修改数据库连接

编辑 `src/main/resources/application.yml`：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/springbootr3e34gsk?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
    username: root
    password: 你的密码
```

### 3. 启动后端

```bash
mvn spring-boot:run
```

默认端口 `8088`，接口前缀 `/springbootr3e34gsk`。

### 4. 启动前端

**后台管理**

```bash
cd src/main/resources/admin/admin
npm install
npm run serve
```

**前台商城**

```bash
cd src/main/resources/front/front
npm install
npm run serve
```

或者直接用打包好的 `dist/` 目录配合 Nginx 部署。

## 默认账号

| 角色 | 账号 | 密码 |
|---|---|---|
| 管理员 | `admin` | `admin` |
| 用户 | `用户名1` ~ `用户名6` | `123456` |

**部署到生产环境前必须修改。**

## 核心功能

### 前台商城

- 商品浏览、分类筛选、品牌筛选
- 商品详情、规格选择、加入购物车
- 秒杀专区
- 下单、地址管理、订单查询
- 优惠券领取与使用
- 收藏、评论

### 后台管理

- 商品管理（上架 / 下架 / 库存）
- 分类管理、品牌管理
- 订单管理（发货 / 退款）
- 用户管理、商家管理
- 秒杀活动配置
- 优惠券配置
- 数据统计

## 数据表

| 表 | 说明 |
|---|---|
| `users` | 管理员账号 |
| `yonghu` | 前台用户 |
| `shangjia` | 商家 |
| `lingshifenlei` | 零食分类 |
| `lingshixinxi` | 零食商品信息 |
| `pinpai` | 品牌 |
| `miaoshazhuanqu` | 秒杀专区 |
| `orders` | 订单 |
| `cart` | 购物车 |
| `address` | 收货地址 |
| `coupon` / `mycoupon` | 优惠券 / 用户优惠券 |
| `storeup` | 收藏 |
| `chat` / `discuss*` | 聊天 / 评论 |
| `config` | 系统配置 |
| `token` | 登录令牌 |

## 部署建议

- 后端用 `mvn package` 打成 jar，配合 systemd 常驻
- 前端 `npm run build` 后由 Nginx 托管
- 数据库连接信息通过环境变量注入，不要写死在配置文件里
- 首次部署后立即修改 `admin` 默认密码

---

`src/main/java/`
