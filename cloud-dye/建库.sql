/*==============================================================*/
/* DBMS name:      MySQL 5.0                                    */
/* Created on:     2022/3/4 10:14:31                            */
/*==============================================================*/

drop database if exists cloud_dye_db;
create database cloud_dye_db CHARACTER SET utf8 COLLATE utf8_general_ci;
use cloud_dye_db;

drop table if exists bus_plan;

drop table if exists bus_product;

drop table if exists bus_store;

drop table if exists t_group;

drop table if exists t_info;

drop table if exists t_module;

drop table if exists t_process_def;

drop table if exists t_process_node;

drop table if exists t_rm;

drop table if exists t_role;

drop table if exists t_ur;

drop table if exists t_user;

/*==============================================================*/
/* Table: bus_plan                                              */
/*==============================================================*/
create table bus_plan
(
   plan_id              bigint not null,
   plan_xh              int not null,
   plan_month           char(7) not null comment '计划月份
            格式为：yyyy-MM',
   plan_cus             varchar(100) not null,
   plan_std             varchar(100) not null,
   plan_color           varchar(100) not null,
   plan_num             numeric(10,1) not null comment '计划产量',
   plan_type            int comment '1-白布产品 2-染色产品 3-无底色印花产品 4-有底色印花产品',
   plan_date            datetime comment '计划下达日期',
   plan_person          varchar(50) comment '计划登记人',
   plan_status          bool not null comment '计划状态
            0-未下达，1-下达',
   primary key (plan_id)
);

alter table bus_plan comment '计划表';

/*==============================================================*/
/* Table: bus_product                                           */
/*==============================================================*/
create table bus_product
(
   product_id           numeric(15,0) not null,
   group_id             varchar(22) not null comment '组号规则：yyyyMMdd-HHmmss-SSS-NO',
   product_cus          varchar(50) not null,
   product_std          varchar(100) not null,
   product_color        varchar(50) not null,
   product_level        char(2) not null comment '表示成品质量，取值如下：
            01：一等品
            02：二等品
            03：三等品
            04：等外品',
   product_num          numeric(7,1) not null,
   primary key (product_id)
);

/*==============================================================*/
/* Table: bus_store                                             */
/*==============================================================*/
create table bus_store
(
   store_id             bigint not null,
   product_id           numeric(15,0),
   store_cus            varchar(50) not null,
   store_std            varchar(100) not null,
   store_color          varchar(50) not null,
   store_num            numeric(6,2) not null,
   primary key (store_id)
);

/*==============================================================*/
/* Table: t_group                                               */
/*==============================================================*/
create table t_group
(
   group_id             varchar(22) not null comment '组号规则：yyyyMMdd-HHmmss-SSS-NO',
   plan_id              bigint,
   group_cus            varchar(50) not null comment '格式：客户编号|客户名称',
   group_std            varchar(100) not null comment '格式：规格编号|规格名称',
   group_color          varchar(50) not null comment '格式：花色号编号|花色号名称',
   group_num            numeric(7,1) comment '布匹数量（米）',
   pretreat_num         numeric(7,1),
   dye_num              numeric(7,1),
   print_num            numeric(7,1),
   arrange_num          numeric(7,1),
   check_num            numeric(7,1),
   primary key (group_id)
);

alter table t_group comment '生产组表';

/*==============================================================*/
/* Table: t_info                                                */
/*==============================================================*/
create table t_info
(
   info_id              varchar(50) not null,
   info_type            smallint not null comment '1 客户信息
            2 规格信息
            3 花色号信息',
   info_name            varchar(100) not null,
   info_remark          varchar(200),
   info_status          char(2) not null comment '状态： 00-未确定 22-确定 55-启用 77-禁用 99-逻辑删除',
   primary key (info_id)
);

/*==============================================================*/
/* Table: t_module                                              */
/*==============================================================*/
create table t_module
(
   m_id                 int not null comment '模块编号规则：一级模块编号为两位，二级模块编号为一级模块编号+两位编号，三级模块编号为二级模块编号+两位编号，以此类推。',
   m_pid                int comment '模块编号规则：一级模块编号为两位，二级模块编号为一级模块编号+两位编号，三级模块编号为二级模块编号+两位编号，以此类推。',
   m_name               varchar(20) not null comment '模块名称',
   m_api                varchar(100) comment '模块首地址',
   m_pc_url             varchar(100),
   m_h5_url             varchar(100),
   m_ismenu             smallint not null comment '0 表示pc端和移动端都不做为菜单（二进制00）
            1 表示pc端不是菜单，移动端是菜单（二进制01）
            2 表示pc端是菜单，移动端不是菜单（二进制10）
            3 表示pc端是和移动端都是菜单（二进制11）',
   m_status             char(2) not null comment '状态 00-未确定 22-确定 55-启用 77-禁用 99-逻辑删除',
   primary key (m_id)
);

alter table t_module comment '模块功能表';

/*==============================================================*/
/* Table: t_process_def                                         */
/*==============================================================*/
create table t_process_def
(
   pd_id                int not null,
   pd_pid               int,
   pd_name              varchar(50),
   pd_cls               smallint comment '1 表示生产流程
            2 表示成品流程
            3 表示成品包流程',
   primary key (pd_id)
);

/*==============================================================*/
/* Table: t_process_node                                        */
/*==============================================================*/
create table t_process_node
(
   pn_id                varchar(50) not null,
   product_id           numeric(15,0),
   pd_id                int,
   store_id             bigint,
   group_id             varchar(22) comment '组号规则：yyyyMMdd-HHmmss-SSS-NO',
   pn_date              datetime not null,
   pn_per               varchar(50) not null,
   pn_curr              bool not null comment '0 非当前流程
            1 是当前流程',
   pn_status            smallint not null comment '0 表示未确定
            1 表示已确定 ',
   primary key (pn_id)
);

/*==============================================================*/
/* Table: t_rm                                                  */
/*==============================================================*/
create table t_rm
(
   m_id                 int not null comment '模块编号规则：一级模块编号为两位，二级模块编号为一级模块编号+两位编号，三级模块编号为二级模块编号+两位编号，以此类推。',
   ro_id                int not null,
   primary key (m_id, ro_id)
);

/*==============================================================*/
/* Table: t_role                                                */
/*==============================================================*/
create table t_role
(
   ro_id                int not null,
   ro_name              varchar(50) not null,
   ro_remark            varchar(200),
   ro_status            char(2) not null comment '状态 00-未确定 22-确定 55-启用 77-禁用 99-逻辑删除',
   primary key (ro_id)
);

/*==============================================================*/
/* Table: t_ur                                                  */
/*==============================================================*/
create table t_ur
(
   u_id                 varchar(20) not null,
   ro_id                int not null,
   primary key (u_id, ro_id)
);

/*==============================================================*/
/* Table: t_user                                                */
/*==============================================================*/
create table t_user
(
   u_id                 varchar(20) not null,
   u_name               varchar(20) not null,
   u_pwd                varchar(20) not null,
   u_status             char(2) not null comment '状态 00-未确定 22-确定 55-启用 77-禁用 99-逻辑删除',
   primary key (u_id)
);

alter table t_user comment '用户表';

alter table bus_product add constraint FK_Reference_13 foreign key (group_id)
      references t_group (group_id) on delete restrict on update restrict;

alter table bus_store add constraint FK_Relationship_10 foreign key (product_id)
      references bus_product (product_id) on delete restrict on update restrict;

alter table t_group add constraint FK_Relationship_9 foreign key (plan_id)
      references bus_plan (plan_id) on delete restrict on update restrict;

alter table t_module add constraint FK_Relationship_18 foreign key (m_pid)
      references t_module (m_id) on delete restrict on update restrict;

alter table t_process_def add constraint FK_Relationship_14 foreign key (pd_pid)
      references t_process_def (pd_id) on delete restrict on update restrict;

alter table t_process_node add constraint FK_Relationship_13 foreign key (pd_id)
      references t_process_def (pd_id) on delete restrict on update restrict;

alter table t_process_node add constraint FK_Relationship_16 foreign key (group_id)
      references t_group (group_id) on delete restrict on update restrict;

alter table t_process_node add constraint FK_Relationship_17 foreign key (product_id)
      references bus_product (product_id) on delete restrict on update restrict;

alter table t_process_node add constraint FK_Relationship_20 foreign key (store_id)
      references bus_store (store_id) on delete restrict on update restrict;

alter table t_rm add constraint FK_FK_RM_REL_MODU foreign key (ro_id)
      references t_role (ro_id) on delete restrict on update restrict;

alter table t_rm add constraint FK_FK_RM_REL_ROLE foreign key (m_id)
      references t_module (m_id) on delete restrict on update restrict;

alter table t_ur add constraint FK_FK_UR_REL_ROLE foreign key (u_id)
      references t_user (u_id) on delete restrict on update restrict;

alter table t_ur add constraint FK_FK_UR_REL_USER foreign key (ro_id)
      references t_role (ro_id) on delete restrict on update restrict;

