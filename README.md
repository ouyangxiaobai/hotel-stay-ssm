# 酒店预订与入住管理系统

[99源码网 · 项目介绍与原系统资料](https://ym.maptoface.com/archives/59403)

酒店前台先查询房态，再为住客登记预订或办理入住。客房维护与结算使用不同记录，预订并不等同于已经入住。

## 原系统运行截图

图片来自原项目的运行记录。公开仓库只提供空表结构，初始化后不会自动出现图中的业务数据。

**图 1　酒店管理登录入口**

![酒店管理登录入口](docs/1.jpg)

**图 2　房态选择与登记表单**

![房态选择与登记表单](docs/2.jpg)

**图 3　经营数据统计图**

![经营数据统计图](docs/3.jpg)

## 架构与源码导航

WebContent/index.jsp 跳转至 Login/tologin.do。src/com/gx 下的 RoomSet、Predetermine、StayRegister 处理房间、预订与登记，SQL 映射位于 src/com/gx/mapping。

### 关键数据关系

room 记录房间，predetermine 保存预订，stayregister 与 stayregisterdetails 分别保存入住主记录和明细。检查多房登记时，先核对主记录，再逐间比对明细。

## 在本地运行

JDK 8、Maven 3.8、Tomcat 9、MySQL 5.7。Spring MVC 3.1.1.RELEASE、MyBatis 3.3.0、MyBatis-Spring 1.3.0。

### 1. 准备数据库

在 MySQL 客户端中使用独立的测试库，先将 SOURCE 后的路径替换为 [schema.sql](schema.sql) 的绝对路径。脚本共定义 12 张表。

~~~sql
CREATE DATABASE jdglxtds CHARACTER SET utf8mb4;
USE jdglxtds;
SOURCE D:/demo/hotel-stay-ssm/schema.sql;
SHOW TABLES;
~~~

### 2. 配置与启动

在本地副本的 src/jdbc.properties 中填写 username、password，核对 url 与数据库名。不要提交含凭证的文件。在仓库根目录运行 mvn clean package，将 target/hotel.war 放入 Tomcat 的 webapps 后启动。

### 3. 验证入口与排错

访问 http://localhost:8080/hotel/ ，预期跳转至前台登录。若返回 404，核对部署名 hotel 和 *.do 映射。数据库连接失败时，核对 spring-mybatis.xml 引用的 jdbc.properties 是否已复制到 WEB-INF/classes。

### 4. 业务验证建议

在隔离库中按 UserMapper.xml 的查询条件初始化测试员工，再创建房型与房间。分别登记预订和入住，核对房态与明细。无原住客、证件、手机号或消费记录。

## 适用范围

已核对源码入口、数据库表名和配图路径。以上为本地复现步骤，未完成整套系统的编译、数据库导入与联机测试。旧依赖及原有权限逻辑需要进一步审查，仅建议在隔离环境学习。请使用虚构数据，不要开放公网访问。

## 许可

自有代码使用 [MIT](LICENSE)。保留原作者注释，第三方库、界面组件与素材按各自许可使用。
