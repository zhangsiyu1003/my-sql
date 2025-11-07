-- 约束
-- 约束是作用在表中字段上的规则，用于限制存储在表中的数据
-- 目的：保证数据库中数据的正确性、有效性、完整性
-- 分类：
-- 1.非空约束   限制该字段的数据不能为null                 NOT NULL
-- 2.唯一约束   保证该字段的所有数据都是唯一的              UNIQUE
-- 3.主键约束   主键是一行数据的唯一标识，要求非空且唯一      PRIMARY KEY
-- 4.默认约束   保存数据时，如果未指定该字段的值，则采用默认值 DEFAULT
-- 5.检查约束(8.0.16)版本之后   保证字段值满足某一个条件     CHECK
-- 6.外键约束   用来让两张表的数据之间建立连接，保证数据的一致性和完整性    FOREIGN KEY
-- 注意：1.约束是作用于表中字段上的，可以在创建表/修改表的时候添加约束
--      2.一个字段可以添加多个约束，多个约束直接用空格隔开


-- 案例：根据要求完成表结构的创建
-- 字段名      字段含义        字段类型        约束条件                约束关键字
--  id       ID唯一标识         int       主键，且自动增长     PRIMARY KEY，AUTO_INCREMENT
-- name         姓名        varchar(10)  不为空，并且唯一          NOT NULL，UNIQUE
-- age          年龄           int      大于0，且小于等于120            CHECK
-- status       状态          char(1)  如果没有指定该值，默认为1         DEFAULT
-- gender       性别          char(1)           无

create table user(
    id int primary key auto_increment comment '主键',
    name varchar(10) NOT NULL UNIQUE comment '姓名',
    age int check ( age > 0 && age <= 120 ) comment '年龄',
    status char(1) default '1' comment '状态',
    gender char(1) comment '性别'
)comment '用户表';

-- 插入数据
insert into user (name, age, status, gender) values ('Tom1',19,'1','男'),('Tom2',25,'0','男');
insert into user (name, age, status, gender) values ('Tom3',19,'1','男');

insert into user (name, age, status, gender) values ('Tom4',80,'1','男');
insert into user (name, age, status, gender) values ('Tom5',-1,'1','男');

insert into user (name, age, gender) values ('Tom5',120,'男');


-- 外键约束
-- 外键用来让两张表的数据之间建立连接，从而保证数据的一致性和完整性
-- 准备数据
create table dept(
    id int auto_increment comment 'ID' primary key,
    name varchar(50) not null comment '部门名称'
)comment '部门表';
insert into dept (id, name) values (1,'研发部'),(2,'市场部'),(3,'财务部'),(4,'销售部'),(5,'总经办');

create table emp(
    id int auto_increment comment 'ID' primary key,
    name varchar(50) not null comment '姓名',
    age int comment '年龄',
    job varchar(20) comment '职位',
    salary int comment '薪资',
    entrydate date comment '入职时间',
    managerid int comment '直属领导ID',
    dept_id int comment '部门ID'
)comment '员工表';
insert into emp(id, name, age, job, salary, entrydate, managerid, dept_id) values
            (1,'金庸',66,'总裁',20000,'2000-01-01',null,5),
            (2,'张无忌',20,'项目经理',12500,'2005-12-05',1,1),
            (3,'杨逍',33,'开发',8400,'2000-11-03',2,1),
            (4,'韦一笑',48,'开发',11000,'2002-02-05',2,1),
            (5,'常遇春',43,'开发',10500,'2004-09-07',3,1),
            (6,'小昭',19,'程序员鼓励师',6600,'2004-10-12',2,1);
-- 当前两张表未建立外键关联，只是逻辑存在关联。
-- 添加外键
alter table emp add constraint fk_emp_dept_id foreign key (dept_id) references dept(id);

-- 删除外键
alter table emp drop foreign key fk_emp_dept_id;

-- 外键的删除和更新行为
-- 1.NO ACTION 当在父表中删除/更新对应记录时，首先检查改记录是否有对应外键，如果有则不允许删除(与RESTRICT一致)
-- 2.RESTRICT 当在父表中删除/更新对应记录时，首先检查改记录是否有对应外键，如果有则不允许删除(与RESTRICT一致)
-- 3.CASCADE 当在父表中删除/更新对应记录时，首先检查改记录是否有对应外键，如果有则也删除/更新外键在子表中的记录
-- 4.SET NULL 当在父表中删除对应记录时，首先检查改记录是否有对应外键，如果有则设置子表中该外键的值为null
-- 5.SET DEFAULT 父表有变更时，子表将外键设置成一个默认的值(innodb不支持)
alter table emp add constraint fk_emp_dept_id foreign key (dept_id) references dept(id) on update cascade on delete cascade;