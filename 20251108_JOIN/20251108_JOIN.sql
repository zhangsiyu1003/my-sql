-- 多表查询
-- 多表关系：
-- 项目开发中，在进行数据库结构设计时，会根据业务需求及业务模块之间的关系，分析并设计表结构，
-- 由于业务直接相互关联，所以各个表结构之间也存在着各种联系，基本上分为三种
-- ①一对多(多对一) ②多对多 ③一对一

-- 一对多
-- 案例：部门(一)与员工(多)的关系
-- 关系：一个部门对应多个员工，一个员工对应一个部门
-- 实现：在多的一方建立外键指向一的一方的主键

-- 多对多
-- 案例：学生与课程的关系
-- 关系：一个学生可以选修多门课程，一门课程也可以供多个学生选择
-- 实现：建立一个中间表，中间表至少包含两个外键，分别关联两方主键
create table student(
    id int auto_increment primary key comment '主键ID',
    name varchar(10) comment '姓名',
    no varchar(10) comment '学号'
)comment '学生表';
insert into student values (NULL,'黛绮丝','2000100101'),(null,'谢逊','2000100102'),(null,'殷天正','2000100103'),(null,'韦一笑','2000100104');

create table course(
    id int auto_increment primary key comment '主键ID',
    name varchar(10) comment '课程名称'
)comment '课程表';
insert into course values (null,'Java'),(null,'PHP'),(null,'MySQL'),(null,'Hadoop');

create table student_course(
    id int auto_increment comment '主键' primary key ,
    studentid int not null comment '学生ID',
    courseid int not null comment '课程ID',
    constraint fk_courseid foreign key (courseid) references course(id),
    constraint fk_studentid foreign key (studentid) references course(id)
)comment '学生课程中间表';
insert into student_course values (null,1,1),(null,1,1),(null,1,3),(null,2,2),(null,2,3),(null,3,4);

-- 一对一
-- 案例：用户与用户详情的关系
-- 关系：一对一经常用于单表拆分，将一张表的基础字段放在一张表中，其他详情字段放在另一张表中，以提升操作效率
-- 实现：在任意一方加入外键，关联另一方的主键，并且设置外键为唯一的(UNIQUE)
create table tb_user(
    id int auto_increment primary key comment '主键ID',
    name varchar(10) comment '姓名',
    age int comment '年龄',
    gender char(1) comment '1；男，2：女',
    phone char(11) comment '手机号'
)comment '用户基本信息表';

create table tb_user_edu(
    id int auto_increment primary key comment '主键ID',
    degree varchar(20) comment '学历',
    major varchar(50) comment '专业',
    primaryschool varchar(50) comment '小学',
    middleschool varchar(50) comment '中学',
    university varchar(50) comment '大学',
    userid int unique comment '用户ID',
    constraint fk_userid foreign key(userid) references tb_user(id)
)comment '用户教育信息表';

insert into tb_user(id, name, age, gender, phone) values
        (null,'黄渤',45,'1','18800001111'),
        (null,'冰冰',35,'2','18800002222'),
        (null,'码云',55,'1','18800008888'),
        (null,'李彦宏',50,'1','18800009999');

insert into tb_user_edu(id, degree, major, primaryschool, middleschool, university, userid) values
        (null,'本科','舞蹈','静安区第一小学','静安区第一中学','北京舞蹈学院',1),
        (null,'硕士','表演','朝阳区第一小学','朝阳区第一中学','北京电影学院',2),
        (null,'本科','英语','杭州市第一小学','杭州市第一中学','杭州师范大学',3),
        (null,'本科','应用数学','阳泉第一小学','阳泉区第一中学','清华大学',4);


-- 多表查询
-- 指从多张表中查询数据
create table dept(
                     id int auto_increment comment 'ID' primary key,
                     name varchar(50) not null comment '部门名称'
)comment '部门表';
insert into dept (id, name) values (1,'研发部'),(2,'市场部'),(3,'财务部'),(4,'销售部'),(5,'总经办'),(6,'人事部');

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
        (2,'张无忌',20,'项目经理',12500,'2005-12-05',2,1),
        (3,'杨逍',33,'开发',8400,'2000-11-03',2,1),
        (4,'韦一笑',48,'开发',11000,'2002-02-05',2,1),
        (5,'常遇春',43,'开发',10500,'2004-09-07',3,1),
        (6,'小昭',19,'程序员鼓励师',6600,'2004-10-12',2,1),
        (7,'灭绝',60,'财务总监',8500,'2002-09-12',1,3),
        (8,'周芷若',19,'会计',48000,'2006-06-12',7,3),
        (9,'丁敏君',23,'出纳',5250,'2009-05-13',7,3),
        (10,'赵敏',20,'市场部总监',12500,'2004-10-12',1,2),
        (11,'鹿杖客',56,'职员',3750,'2006-10-03',10,2),
        (12,'鹤笔翁',19,'职员',3750,'2007-05-09',10,2),
        (13,'方东白',19,'职员',5500,'2009-02-12',10,2),
        (14,'张三丰',88,'销售总监',14000,'2004-10-12',1,4),
        (15,'俞莲舟',38,'销售',4600,'2004-10-12',14,4),
        (16,'宋远桥',40,'销售',4600,'2004-10-12',14,4),
        (17,'陈友谅',42,null,2000,'2011-10-12',1,null);

alter table emp add constraint fk_emp_dept_id foreign key (dept_id) references dept(id);

select * from emp;
select * from emp,dept; -- 笛卡尔积
-- 笛卡尔积：在数学中两个集合 集合A和集合B的所有组合情况(多表查询时要消除无效的笛卡尔积)
select * from emp,dept where emp.dept_id = dept.id;

-- 多表查询分类
-- 连接查询
--      内连接：相当于查询AB的交集部分
--      外连接：
--          左外连接：查询左表所有数据，以及两张表交集部分数据
--          右外连接：查询右表所有数据，以及两张表交集部分数据
--      自连接：当前表与自身的连接查询，自连接必须使用表别名
--  子查询

-- 内连接
-- 内连接查询的是两张表交集的部分
-- 语法：
--  ①隐式内连接：SELECT 字段列表 FROM 表1,表2 WHERE 条件...;
--  ②显式内连接：SELECT 字段列表 FROM [INNER] JOIN 表2 ON 连接条件...;

-- 案例：
-- 1.查询每一个员工的姓名及关联的部门的名称(隐式内连接实现)
-- 表结构：emp,dept
-- 连接条件：emp.dept_id = dept.id
select emp.name , dept.name from emp,dept where emp.dept_id = dept.id;
-- 为两张表起别名：起别名后就不能再使用表名限定字段
select e.name , d.name from emp e,dept d where e.dept_id = d.id;

-- 2.查询每一个员工的姓名及关联的部门的名称(显式内连接实现)
-- 表结构：emp,dept
-- 连接条件：emp.dept_id = dept.id
select e.name,d.name from emp e inner join dept d on e.dept_id = d.id;
select e.name,d.name from emp e join dept d on e.dept_id = d.id;



-- 外连接
-- 语法：
--  左外连接：
--      SELECT 字段列表 FROM LEFT [OUTER] JOIN 表2 ON 条件...;
--      相当于查询表1(左表)的所有数据，包含表1和表2交集部分的数据
--  右外连接：
--      SELECT 字段列表 FROM RIGHT [OUTER] JOIN 表2 ON 条件...;
--      相当于查询表2(右表)的所有数据，包含表1和表2交集部分的数据

-- 案例
-- 1.查询emp表的所有数据，和对应的部门信息(左外连接)
-- 表结构：emp,dept
-- 连接条件：emp.dept_id = dept.id
select e.*,d.name from emp e left outer join dept d on e.dept_id = d.id;
-- 1.查询dept表的所有数据，和对应的员工信息(右外连接)
-- 表结构：emp,dept
-- 连接条件：emp.dept_id = dept.id
select d.*,e.* from emp e right outer join dept d on e.dept_id = d.id;
-- 有外连接通常改成左外连接使用
select d.*,e.* from dept d left outer join emp e on e.dept_id = d.id;


-- 自连接
-- 语法：SELECT 字段列表 FROM 表A 别名A JOIN 表A 别名B ON 条件...;
-- 自连接查询，可以说内连接查询，，也可以是外连接查询
-- 案例：
-- 1.查询员工及其所属领导的名字
-- 表结构：emp
select a.name,b.name from emp a,emp b where a.managerid = b.id;

-- 2.查询所有员工emp及其领导的名字emp，如果员工没有领导也需要查询出来
select a.name '员工',b.name '领导' from emp a left outer join emp b on a.managerid = b.id;


-- 联合查询-union,union all
-- 对于union查询，就是把多次查询的结果合并起来，形成一个新的查询结果集
-- 语法：SELECT 字段列表 FROM 表A...
--      UNION [ALL]
--      SELECT 字段列表 FROM 表B...;
-- 案例：将薪资低于5000的员工和年龄大于50的员工全部查询出来
select * from emp where salary <= 5000
union all
select * from emp where age > 50;
-- 删掉all即可去重
select * from emp where salary <= 5000
union
select * from emp where age > 50;
-- 对于联合查询的多张表的列数必须保持一致，字段类型也需要保持一致
-- union all会将全部的数据之间合并在一起，union会对合并后的数据去重


-- 子查询
-- 概念：SQL语句中嵌套SELECT语句，称为嵌套查询，又称子查询
-- SELECT * FROM t1 WHERE column1 = (SELECT column1 FROM t2);
-- 子查询外部的语句可以是INSERT/UPDATE/DELETE/SELECT的任何一个
-- 根据子查询结果不同，分为：
--      标量子查询：子查询结果为单个值
--      列子查询：子查询结果为一列
--      行子查询：子查询结果为一行
--      表子查询：子查询结果为多行多列
-- 根据子查询的位置，分为：WHERE之后、FROM之后、SELECT之后

-- 标量子查询
-- 子查询返回的结果是单个值(数字、字符串、日期等)，最简单的形式，这种子查询称为标量子查询
-- 常用的操作符： = <> > >= < <=
-- 案例：
-- 1.查询“销售部”的所有员工信息
-- a.查询"销售部"的部门ID
select id from dept where name = '销售部';
-- b.根据销售部的ID查询员工信息
select * from emp where dept_id = 4;

select * from emp where dept_id = (select id from dept where name = '销售部');

-- 2.查询在“方东白”之后入职的员工信息
-- a.查询房东白的入职信息
select entrydate from emp where name = '方东白';
-- b.查询指定日期后入职的员工信息
select * from emp where entrydate > '2009-02-12';

select * from emp where entrydate > (select entrydate from emp where name = '方东白');


-- 列子查询
-- 子查询返回的结果是一列(可以是多行)，这种子查询成为列子查询
-- 常用的操作符：IN、NOT IN、ANY、SOME、ALL
-- IN       在指定的集合范围之内，多选一
-- NOT IN   不在指定的集合范围之内
-- ANY      子查询返回结果中，有任意一个满足即可
-- SOME     与ANY等同，使用SOME的地方都可以使用ANY
-- ALL      子查询返回列表的所有值都必须满足
-- 案例：
-- 1.查询“销售部”和“市场部”的所有员工信息
-- a.查询‘销售部’和‘市场部’的部门ID
select id from dept where name = '销售部' or name = '市场部';
-- b.根据部门ID查询员工信息
select * from emp where dept_id in (2,4);

select * from emp where dept_id in (select id from dept where name = '销售部' or name = '市场部');

-- 2.查询比财务部所有人工资都高的员工
-- a.查询所有财务部人员工资
select id from dept where name = '财务部';
select salary from emp where dept_id = (select id from dept where name = '财务部');
-- b.比财务部所有人工资都高的员工信息
select * from emp where salary > all(select salary from emp where dept_id = (select id from dept where name = '财务部'));

-- 3.查询比研发部其中任意一人工资高的员工信息
-- a.查询所有研发部人员工资
select id from dept where name = '研发部';
select salary from emp where dept_id = (select id from dept where name = '研发部');
-- b.比研发部任意一人工资高的员工信息
select * from emp where salary > any(select salary from emp where dept_id = (select id from dept where name = '研发部'));
select * from emp where salary > some(select salary from emp where dept_id = (select id from dept where name = '研发部'));


-- 行子查询
-- 子查询返回的结果是一行(可以是多列)，这种子查询称为行子查询
-- 常用的操作符：=、<>、IN、NOT IN
-- 案例：
-- 1.查询与‘张无忌’的薪资及直属领导相同的员工信息
-- a.查询张无忌的薪资及直属领导
select salary,managerid from emp where name = '张无忌';
-- b.查询与张无忌的薪资及直属领导相同的员工信息
select * from emp where (salary,managerid) = (select salary,managerid from emp where name = '张无忌');


-- 表子查询
-- 表子查询返回的结果是多行多列
-- 常用的操作符：IN
-- 案例：
-- 1.查询与‘鹿杖客’，‘宋远桥’的职位和薪资相同的员工信息
-- a.查询‘鹿杖客’，‘宋远桥’的职位和薪资
select job,salary from emp where name = '鹿杖客' or name = '宋远桥';
-- b.查询与‘鹿杖客’，‘宋远桥’的职位和薪资相同的员工信息
select * from emp where (job,salary) in (select job,salary from emp where name = '鹿杖客' or name = '宋远桥');
-- 2.查询入职日期是‘2006-01-01’之后的员工信息，及其部门信息
-- a.入职日期是2006-01-01之后的员工信息
select * from emp where entrydate > '2006-01-01';
-- b.查询这部分员工对应的部门信息
select * from (select * from emp where entrydate > '2006-01-01') e left outer join dept d on e.dept_id = d.id;


-- 多表查询案例

create table salgrade(
    grade int,
    losal int,
    hisal int
)comment '薪资等级表';

insert into salgrade values(1,0,3000);
insert into salgrade values(2,3001,5000);
insert into salgrade values(3,5001,8000);
insert into salgrade values(4,8001,10000);
insert into salgrade values(5,10001,15000);
insert into salgrade values(6,15001,20000);
insert into salgrade values(7,20001,25000);
insert into salgrade values(8,25001,30000);

-- 根据需求完成SQL语句的编写
-- 1.查询员工的姓名、年龄、职位、部门信息(隐式内连接)
select e.name,e.age,e.job,d.name from emp e,dept d where e.dept_id = d.id;
-- 2.查询年龄小于30岁的员工姓名、年龄、职位、部门信息(显式内连接)
select e.name,e.age,e.job,d.name from emp e inner join dept d on e.dept_id = d.id where e.age < 30 ;
-- 3.查询有员工的部门ID、部门名称(内连接) distinct去重
select distinct d.id,d.name from emp e,dept d where e.dept_id = d.id;
-- 4.查询所有年龄大于40岁的员工，及其归属的部门名称，如果员工没有分配的部门，也要展示出(外连接)
select e.*,d.name from emp e left outer join dept d on e.dept_id = d.id where e.age > 40;
-- 5.查询所有员工的工资等级
select e.*,s.grade from emp e,salgrade s where e.salary >= s.losal and e.salary <= s.hisal;
select e.*,s.grade from emp e,salgrade s where e.salary between s.losal and s.hisal;
-- 6.查询‘研发部’所有员工的信息及工资等级
# select id from dept where name = '研发部';
# select * from emp where dept_id = (select id from dept where name = '研发部');
# select e.*, s.grade
# from (select * from emp where dept_id = (select id from dept where name = '研发部')) e,
#      salgrade s
# where e.salary >= s.losal
#   and e.salary <= s.hisal;

select e.*, s.grade
from emp e,
     dept d,
     salgrade s
where (e.dept_id = d.id)
  and (e.salary between s.losal and s.hisal)
  and (d.name = '研发部');
-- 7.查询‘研发部’员工的平均薪资
select avg(e.salary) from emp e,dept d where (e.dept_id = d.id) and (d.name = '研发部');
-- 8.查询工资比‘灭绝’高的员工信息
select salary from emp where name = '灭绝';
select * from emp e where e.salary > ( select salary from emp where name = '灭绝' );
-- 9.查询比平均工资高的员工信息
select avg(salary) from emp;
select * from emp e where e.salary > ( select avg(salary) from emp );
-- 10.查询低于本部门平均薪资的员工信息
select avg(salary) from emp where dept_id = 1;
# select *,(select avg(salary) from emp where dept_id = e.dept_id) '平均' from emp e where e.salary < ( select avg(salary) from emp where dept_id = e.dept_id );
select * from emp e where e.salary < ( select avg(salary) from emp where dept_id = e.dept_id );
-- 11.查询所有部门的信息，并统计部门的员工人数
select d.id,d.name,(select count(*) from emp e where e.dept_id = d.id) '人数' from dept d;
-- 12.查询所有学生的选课情况，展示出学生名称、学号、课程名称
select s.name,s.no,c.name from student s,student_course sc,course c where s.id = sc.studentid and sc.courseid = c.id;