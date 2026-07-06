# CookieShop 蛋糕商城

> 基于 **Spring + Spring MVC + MyBatis（SSM）** 的在线蛋糕商城系统，采用经典 Java Web 分层架构，使用 JSP + Bootstrap/ZUI 作为前端视图层。

## 一、项目简介

CookieShop 是一个功能完整的 B2C 蛋糕电商演示项目，包含商品浏览、分类筛选、购物车、下单结算、订单管理以及管理员后台等模块。项目使用 MyBatis Generator 逆向生成了基础 CRUD 代码，业务逻辑清晰，适合作为 SSM 框架学习的练手项目。

## 二、功能模块

| 模块 | 说明 |
| --- | --- |
| **用户** | 注册、登录、登出；管理员（`name = "管理员"`）登录后跳转后台 |
| **商品** | 商品列表（支持按分类 / 名称 / ID 筛选）、商品详情页 |
| **分类** | 商品分类管理，用于商品归类展示 |
| **购物车** | 加入购物车、购物车列表（分页）、增减商品数量、删除、库存联动 |
| **订单** | 购物车结算（生成订单 + 订单明细并清空购物车）、订单列表（分页）、修改订单状态、订单详情 |
| **统计展示** | 热销榜（销量 Top 6）、新品推荐（最新 4 款） |
| **后台** | 管理员订单后台管理视图 |

## 三、技术栈

| 分类 | 技术 / 组件 |
| --- | --- |
| 核心框架 | Spring（IoC / AOP / 声明式事务） |
| MVC 框架 | Spring MVC（`DispatcherServlet`，请求映射 `*.action`） |
| 持久层 | MyBatis 3.5.2 + MyBatis-Spring 2.0.2 |
| 数据库连接池 | c3p0 0.9.5.4 |
| 数据库 | MySQL（默认库名 `test`） |
| 前端 | JSP、JSTL、Bootstrap、ZUI、jQuery 3.0.0 |
| 视图解析 | `InternalResourceViewResolver`（前缀 `/admin`，后缀 `.jsp`） |
| 工具 | log4j（日志）、fastjson / jackson（JSON）、commons-fileupload（文件上传） |
| 运行环境 | JDK 17、Apache Tomcat 9.0、Servlet API 4.0.1（Java EE 8） |
| 构建方式 | Eclipse Dynamic Web Project（依赖 jar 置于 `WEB-INF/lib`，非 Maven） |

> 项目结构为 **Eclipse 动态 Web 工程**（含 `.project` / `.classpath` / `.settings`），非 Maven/Gradle 工程。

## 四、环境要求

- JDK 17 及以上
- Apache Tomcat 9.0
- MySQL 5.7 / 8.x
- Eclipse（或 IntelliJ IDEA）并安装 Web / Java EE 支持
- （可选）MyBatis Generator 插件，用于根据 `generator.xml` 重新生成代码

## 五、目录结构

```
cookieshop/
├── src/main/java/
│   ├── applicationContext.xml        # Spring 根配置（数据源、事务、Mapper 扫描）
│   ├── spring-mvc.xml                # Spring MVC 配置（扫描、视图解析、拦截器）
│   ├── generator.xml                 # MyBatis Generator 配置
│   ├── log4j.properties              # 日志配置
│   └── com/cookieshop/system/admin/
│       ├── cart/        # 购物车（controller/service/mapper/javaBean）
│       ├── goods/       # 商品
│       ├── order/       # 订单
│       ├── orderitem/   # 订单明细
│       ├── type/        # 商品分类
│       └── user/        # 用户（含登录拦截器 Interceptor）
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── web.xml      # 项目部署描述符
│   │   └── lib/         # 全部依赖 jar 包
│   ├── login.jsp        # 登录页
│   ├── regist.jsp       # 注册页
│   ├── admin/           # 商城前台/后台 JSP 页面
│   │   ├── index.jsp        # 商品首页
│   │   ├── GoodsDetail.jsp  # 商品详情
│   │   ├── myCart.jsp       # 购物车
│   │   ├── myOrder.jsp      # 我的订单
│   │   ├── topSeller.jsp    # 热销榜
│   │   ├── NewCake.jsp      # 新品推荐
│   │   ├── backend.jsp      # 管理员后台
│   │   ├── head.jsp / bottom.jsp  # 公共页头页脚
│   ├── css/  js/  images/  lib/   # 前端静态资源（Bootstrap / ZUI / jQuery）
├── .project / .classpath / .settings/   # Eclipse 工程文件
```

## 六、数据库设计

项目**未提供建表 SQL**，数据库名默认 `test`。请根据以下 DDL 自行创建数据库与数据表（已对保留字 `order` 加反引号）：

```sql
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET utf8mb4;
USE `test`;

-- 商品分类
CREATE TABLE `type` (
  `id`   INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 商品
CREATE TABLE `goods` (
  `id`      INT PRIMARY KEY AUTO_INCREMENT,
  `name`    VARCHAR(100),
  `cover`   VARCHAR(255),
  `image1`  VARCHAR(255),
  `image2`  VARCHAR(255),
  `price`   FLOAT,
  `intro`   VARCHAR(500),
  `stock`   INT,
  `type_id` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 用户
CREATE TABLE `user` (
  `id`         INT PRIMARY KEY AUTO_INCREMENT,
  `username`   VARCHAR(50),
  `email`      VARCHAR(100),
  `password`   VARCHAR(50),
  `name`       VARCHAR(50),
  `phone`      VARCHAR(20),
  `address`    VARCHAR(255),
  `isadmin`    VARCHAR(10) DEFAULT '1',
  `isvalidate` VARCHAR(10) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 购物车
CREATE TABLE `cart` (
  `id`         INT PRIMARY KEY AUTO_INCREMENT,
  `good_id`    VARCHAR(20),
  `user_name`  VARCHAR(50),
  `intro`      VARCHAR(500),
  `amount`     INT,
  `price`      FLOAT,
  `total_price` FLOAT,
  `cover`      VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单（order 为 MySQL 保留字，需用反引号）
CREATE TABLE `order` (
  `id`       VARCHAR(50) PRIMARY KEY,
  `total`    FLOAT,
  `amount`   INT,
  `status`   INT,
  `paytype`  INT,
  `name`     VARCHAR(50),
  `phone`    VARCHAR(20),
  `address`  VARCHAR(255),
  `datetime` VARCHAR(50),
  `user_id`  INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单明细
CREATE TABLE `orderitem` (
  `id`       INT PRIMARY KEY AUTO_INCREMENT,
  `price`    FLOAT,
  `amount`   INT,
  `goods_id` INT,
  `order_id` VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
```

## 七、部署步骤

1. **准备数据库**
   - 安装并启动 MySQL；
   - 执行上方 DDL 创建 `test` 库及数据表；
   - 按需向 `type`、`goods` 等表插入测试数据。

2. **导入工程**
   - 用 Eclipse：`File → Import → Existing Projects into Workspace`，选择 `cookieshop` 目录；
   - 用 IDEA：以 Eclipse 工程方式导入，并配置为 Web 模块（Facets 添加 Web，关联 `src/main/webapp` 为 Web 根目录）。

3. **配置数据源**
   - 打开 `src/main/java/applicationContext.xml`，确认 MySQL 连接信息与本机一致：
     ```xml
     <property name="jdbcUrl" value="jdbc:mysql://localhost:3306/test?characterEncoding=utf-8"/>
     <property name="user" value="root"/>
     <property name="password" value="345209"/>
     ```
   - 如使用 MySQL 8.x 驱动，建议将 driverClass 改为 `com.mysql.cj.jdbc.Driver` 并补充 `&useSSL=false&serverTimezone=Asia/Shanghai`。

4. **部署运行**
   - 将项目 Add 到 Tomcat 9.0 Server；
   - 启动 Tomcat，访问 `http://localhost:8080/cookieshop/`；
   - 默认进入登录页 `login.jsp`，注册 / 登录后即可使用。

## 八、使用说明

| 操作 | 入口 / 说明 |
| --- | --- |
| 注册 | `regist.jsp` 填写用户名、邮箱、密码等信息 |
| 登录 | `login.jsp`；账号为 `name = "管理员"` 的用户登录后进入后台 |
| 浏览商品 | 首页 `index.jsp`，可按分类、名称检索 |
| 加入购物车 | 商品详情 / 列表点击「加入购物车」，库存自动减 1 |
| 结算 | `myCart.jsp` 填写收货信息并选择支付方式提交，生成订单 |
| 我的订单 | `myOrder.jsp` 查看历史订单 |
| 热销 / 新品 | 顶部导航「热销榜」「新品推荐」 |

## 九、已知问题与注意事项

> 以下内容为分析源码后发现的**潜在问题**，部署或二次开发时请留意：

1. **`order` 表保留字问题（重点）**
   `OrderMapper.xml` 中由 MyBatis Generator 生成的标准 CRUD 语句（如 `selectByExample`、`deleteByExample`、`insert`、`updateBy*`）直接使用 `from order`，而 **`order` 是 MySQL 保留字**，运行时会抛出 SQL 语法错误。自定义查询（如 `findOrderList`）已用反引号 `` `order` `` 规避，但生成的方法未处理。
   **建议**：将所有生成语句中的 `from order` / `into order` / `delete from order` / `update order` 改为 `` `from `order`` ` 等，或将表重命名为 `orders` 并同步更新实体与 Mapper。

2. **字段类型不一致**
   `cart.good_id` 为 `VARCHAR`，而 `goods.id` / `orderitem.goods_id` 为 `INT`，代码通过 `c.good_id = g.id` 做隐式类型转换关联，存在性能与正确性隐患，建议统一为 `INT`。

3. **敏感信息硬编码**
   数据库账号密码明文写在 `applicationContext.xml` 中（`root / 345209`），生产环境应改为外部配置或使用密文。

4. **JDBC 驱动版本**
   配置使用旧版驱动类 `com.mysql.jdbc.Driver`（对应 5.x），`WEB-INF/lib` 中同时存在 5.1.13 / 8.0.33 / 8.2.0 多个版本的 mysql-connector，建议仅保留与目标 MySQL 匹配的版本，避免冲突。

5. **实体类误用注解**
   `Goods`、`User` 实体类被标注了 `@Controller` 注解（应为 `@Component` 或不标注），虽不影响运行，但不符合分层规范，建议移除。

6. **非 Maven 工程**
   依赖以 jar 形式放在 `WEB-INF/lib`，迁移到新机器时请确保该目录完整，或自行改造为 Maven 管理依赖。

## 十、License

本项目为学习 / 演示用途，请遵循相关开源协议使用。
