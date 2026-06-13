delete from t_rm;
delete from t_ur;


delete from t_module where m_pid is not null;
delete from t_module;

insert into t_module values(1000,null,'安全管理','无','无','无',2,'55');
insert into t_module values(1005,1000,'用户登录','/security/login','/security/login','/security/login',0,'55');
insert into t_module values(1010,1000,'主界面','/security/home','/security/home','/security/home',0,'55');
insert into t_module values(1015,1000,'用户管理','/security/user','/security/user','/security/user',2,'55');
insert into t_module values(1020,1000,'角色管理','/security/role','/security/role','/security/role',2,'55');
insert into t_module values(1025,1000,'密码修改','/security/password','/security/password','/security/password',3,'55');

insert into t_module values(1500,null,'基础信息管理','无','无','无',2,'55');
insert into t_module values(1505,1500,'客户信息维护','/info/customer','/info/customer','/info/customer',2,'55');
insert into t_module values(1510,1500,'花色号维护','/info/color','/info/color','/info/color',2,'55');
insert into t_module values(1515,1500,'产品规格维护','/info/standard','/info/standard','/info/standard',2,'55');


insert into t_module values(2000,null,'计划管理','无','无','无',2,'55');
insert into t_module values(2005,2000,'计划维护','/plan/manager','/plan/manager','/plan/manager',2,'55');

insert into t_module values(2500,null,'生产过程管理','无','无','无',3,'55');
insert into t_module values(2505,2500,'坯布准备','/process/rawcloth','/process/rawcloth','/process/rawcloth',2,'55');
insert into t_module values(2510,2500,'前处理','/process/pretreatment','/process/pretreatment','/process/pretreatment',3,'55');
insert into t_module values(2515,2500,'染色','/process/dye','/process/dye','/process/dye',3,'55');
insert into t_module values(2520,2500,'印花','/process/print','/process/print','/process/print',3,'55');
insert into t_module values(2525,2500,'整理','/process/arrange','/process/arrange','/process/arrange',3,'55');
insert into t_module values(2530,2500,'质量检验','/process/check','/process/check','/process/check',2,'55');
insert into t_module values(2535,2500,'成品包装','/process/pkg','/process/pkg','/process/pkg',2,'55');
insert into t_module values(2540,2500,'成品入库','/process/store','/process/store','/process/store',3,'55');
insert into t_module values(2545,2500,'成品出库','/process/out','/process/out','/process/out',3,'55');

insert into t_module values(3000,null,'统计查询','无','无','无',2,'55');
insert into t_module values(3005,3000,'计划查询','/query/plan','/query/plan','/query/plan',2,'55');
insert into t_module values(3010,3000,'生产查询','/query/producing','/query/producing','/query/producing',2,'55');
insert into t_module values(3015,3000,'车间日报','/query/workshop','/query/workshop','/query/workshop',2,'55');
insert into t_module values(3020,3000,'全厂日报','/query/company','/query/company','/query/company',2,'55');

delete from t_role;
insert into t_role values(1,'管理员角色','安全管理、基础信息管理','55');
insert into t_role values(2,'开发测试角色','仅供开发测试使用（具有全功能）','55');
insert into t_role values(3,'计划科角色','生产计划管理','55');
insert into t_role values(4,'坯布车间角色','坯布准备','55');
insert into t_role values(5,'前处理车间角色','前处理','55');
insert into t_role values(6,'印花车间角色','印花','55');
insert into t_role values(7,'染色车间角色','染色','55');
insert into t_role values(8,'整理车间角色','整理','55');
insert into t_role values(9,'质监科角色','质量检验','55');
insert into t_role values(10,'成品库角色','成品入库','55');
insert into t_role values(11,'车间领导角色','查询统计各车间生产数据和计划数据','55');
insert into t_role values(12,'厂领导角色','不受限制的统计查询','55');

delete from t_user;
insert into t_user values('admin','admin','admin','55');
insert into t_user values('test','test','test','55');
insert into t_user values('u1','u1','u1','55');


insert into t_rm(ro_id,m_id)  values(1,1005);
insert into t_rm(ro_id,m_id)  values(1,1010);
insert into t_rm(ro_id,m_id)  values(1,1015);
insert into t_rm(ro_id,m_id)  values(1,1020);
insert into t_rm(ro_id,m_id)  values(1,1025);
-- insert into t_rm(ro_id,m_id)  values(1,1030);

insert into t_rm(ro_id,m_id)  values(2,1005);
insert into t_rm(ro_id,m_id)  values(2,1010);
insert into t_rm(ro_id,m_id)  values(2,1015);
insert into t_rm(ro_id,m_id)  values(2,1020);
insert into t_rm(ro_id,m_id)  values(2,1025);
-- insert into t_rm(ro_id,m_id)  values(2,1030);
insert into t_rm(ro_id,m_id)  values(2,1505);
insert into t_rm(ro_id,m_id)  values(2,1510);
insert into t_rm(ro_id,m_id)  values(2,1515);
insert into t_rm(ro_id,m_id)  values(2,2005);
insert into t_rm(ro_id,m_id)  values(2,2505);
insert into t_rm(ro_id,m_id)  values(2,2510);
insert into t_rm(ro_id,m_id)  values(2,2515);
insert into t_rm(ro_id,m_id)  values(2,2520);
insert into t_rm(ro_id,m_id)  values(2,2525);
insert into t_rm(ro_id,m_id)  values(2,2530);
insert into t_rm(ro_id,m_id)  values(2,3005);
insert into t_rm(ro_id,m_id)  values(2,3010);
insert into t_rm(ro_id,m_id)  values(2,3015);
insert into t_rm(ro_id,m_id)  values(2,3020);


insert into t_ur values('admin',1);
insert into t_ur values('test',2);
insert into t_ur values('u1',3);

--  流程定义表
insert into t_process_def(pd_id,pd_pid,pd_name,pd_cls) 
values
	(1000,null,'待投坯',1),
	(1010,1000,'已投坯',1),
	(1020,1010,'已前处理',1),
	(1030,1020,'已染色',1),
	(1040,1030,'已印花',1),
	(1050,1040,'已整理',1),
	(1060,1050,'质检中',1),
	(1070,1060,'已质检',1);

insert into t_process_def(pd_id,pd_pid,pd_name,pd_cls) 
values
	(2010,null,'质检中',2),
	(2020,2010,'已质检',2),
	(2030,2020,'打包中',2),
	(2040,2030,'已打包',2);

insert into t_process_def(pd_id,pd_pid,pd_name,pd_cls) 
values	
	(3010,null,'已打包',3),
	(3020,3010,'已入库',3),
	(3030,1020,'已出库',3);
	
	
	




