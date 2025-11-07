-- 函数

-- 一、字符串函数
-- 1.CONCAT(s1,s2,……,sn) 字符串拼接，将s1,s2,……,sn拼接成一个字符串
select concat('Hello','World');
-- 2.LOWER(str) 将字符串str全部转为小写
select lower('Hello');
-- 3.UPPER(str) 将字符串str全部转为大写
select upper('Hello');
-- 4.LPAD(str,n,pad) 左填充，用字符串pad对str左边进行填充，整个字符串达到n长度
select lpad('01',5,'-');
-- 5.RPAD(str,n,pad) 右填充，用字符串pad对str右边进行填充，整个字符串达到n长度
select rpad('01',5,'-');
-- 6.TRIM(str) 去掉字符串头部和尾部的空格
select trim('  Hello World  ')
-- 7.SUBSTRING(str,start,len) 字符串截取，返回字符串才从start开始的len长度的子串(索引从1开始)
select substring('Hello World',1,3);

-- 案例：由于业务需求变更，企业员工的工号，统一为5位数，目前不足5位数的全部在前面补0。比如:1号员工的工号应该为00001
update emp set workno = lpad(workno,5,'0');


-- 二、数值函数
-- 1.CEIL(x) 向上取整
select ceil(1.1);
-- 2.FLOOR(x) 向下取整
select floor(1.9);
-- 3.MOD(x,y) 返回 x/y 的模
select mod(5,4);
-- 4.RAND() 返回(0,1]的随机数
select rand();
-- 5.ROUND
select round(2.345,2);

-- 案例：生成6位随机验证码
select lpad(round(rand() * 1000000,0),6,0);


-- 日期函数
-- 1.CURDATE() 返回当前日期
select curdate();
-- 2.CURTIME() 返回当前时间
select curtime();
-- 3.NOW() 返回当前日期和时间
select now();
-- 4.YEAR(date) 获取指定date的年份
select year(now());
-- 5.MONTH(date) 获取指定date的月份
select month(now());
-- 6.DAY(date) 获取指定date的日期
select day(now());
-- 7.DATE_ADD(date,INTERVAL expr type） 返回日期/时间值加上一个时间间隔expr后的值
select date_add(now(),interval 70 day);
-- 8.DATEDIFF(date1,date2) 返回起始时间date1和date2之间的天数(date1-date2)
select datediff('2025-11-07','2025-1-1');

-- 查询所有员工的入职天数，并根据入职天数降序排序
select name,datediff(now(),emp.entrydate) as 'entrydays' from emp order by entrydays desc;


-- 流程函数
-- IF
select if(true,'OK','ERROR');
-- IFNULL
select ifnull('ok','default');
select ifnull('','default');
select ifnull(null,'default');
-- case when then else end
-- 需求：查询员工表中的姓名和工作城市(北京/上海 ---> 一线城市，其他 ---> 二线城市)
select
    name,
    (case workaddress when '北京' then '一线城市' when '上海' then '一线城市' else '二线城市' end) as '工作地址'
from emp;




-- 案例:统计班级各个学员的成绩，规则如下：
-- >= 85 优秀
-- >= 60 及格
-- 其他 不及格
create table score(
    id int comment 'ID',
    name varchar(20) comment '姓名',
    math int comment '数学',
    english int comment '英语',
    chinese int comment '语文'
)comment '学员成绩表';
insert into score(id,name,math,english,chinese) values(1,'Tom',67,88,95),(2,'Rose',23,66,98),(3,'Jack',56,98,76);
select
    id,
    name,
    (case when math >= 85 then '优秀' when math >= 60 then '及格' else '不及格' end) as '数学',
    (case when english >= 85 then '优秀' when english >= 60 then '及格' else '不及格' end) as '英语' ,
    (case when chinese >= 85 then '优秀' when chinese >= 60 then '及格' else '不及格' end) as '语文'
from score;