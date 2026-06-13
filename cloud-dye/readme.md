# 1 服务端应用初始搭建

## 1.1 建立数据库

在目录`规范提交文档\1. 数据库设计及初始化脚本`下，有两个sql脚本文件：建库.sql 和 初始数据.sql，使用 Navicat 或 SQLyog 在 mysql环境下依次执行这两个脚本，应用的数据库即建立。

## 1.2 安装启动redis（可直接前台运行[redis-server.exe](..%2F..%2F..%2F..%2FRedis-3.2.100-Windows-32%2FRedis-3.2.100-Windows-32%2FRedis%2Fredis-server.exe)）

## 1.3 应用导入

**在集成开发工具IDE（如：Idea）中，导入项目`cloud-dye、cloud-dye-pc、cloud-dye-h5`（新建空白文件夹后导入三个项目）**

**在dye-common模块中（cloud-dye/dye-common/src/main/resources/application-common.yml）修改数据库连接配置，示例如下：**

spring:

&emsp;&emsp;datasource:

&emsp;&emsp;&emsp;&emsp;driver-class-name: com.mysql.cj.jdbc.Driver

&emsp;&emsp;&emsp;&emsp;url: jdbc:mysql://localhost:3306/cloud_dye_db

&emsp;&emsp;&emsp;&emsp;username: 数据库用户名

&emsp;&emsp;&emsp;&emsp;password: 数据库密码


## 2.4 应用启动

按顺序启动以下模块：

dye-eureka

dye-gateway

dye-service-base

dye-service-security

dye-service-info

dye-service-plan

dye-service-process

dye-service-report





# 2 PC前端应用初始搭建

## 2.1 开发环境准备

请安装以下开发工具（未详述的可在网上找相关资料）

* 安装前端开发环境Node.js（node.js 18+即可）

  下载地址：http://nodejs.cn/download/current/

* ***<font color="red">以管理员身份进入命令窗口</font>***

* 为npm配置国内镜像

  在命令窗口执行命令：npm config set registry https://registry.npmmirror.com

* 命令执行完毕后，可用如下命令检测

  npm config get registry

* 安装yarn

  在命令窗口执行命令：npm install -g yarn

* 为yarn配置国内镜像

  在命令窗口执行命令：yarn config set registry https://registry.npmmirror.com

* 命令执行完毕后，可用如下命令检测

  yarn config get registry

## 2.2 安装应用依赖

在命令窗口，进入PC前端应用目录`cloud-dye-pc`下，执行命令：yarn install，安装依赖。

## 2.3  通过IDE打开编辑PC前端应用

打开VScode等IDE，打开目录`cloud-dye-pc`

## 2.4  启动 PC 前端

进入 PC 前端目录

启动开发服务器 ： yarn dev （若无法自动跳转网页，可访问 http://localhost:3001）




# 3 用户名密码

管理员：

用户名：admin

密码：admin

测试人员：

用户名：test

密码：test

# tips：

① jdk 17+

② maven 3.5+

③导入项目后先配置 jdk 和 maven 仓库