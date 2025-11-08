-- 事务

-- 事务是一组操作的集合，它是一个不可分割的工作单位，事务会把所有的操作作为一个整体向系统提交或撤销操作请求，
-- 即这些操作要么同时成功，要么同时失败

-- 默认MySQL的事务是自动提交的，也就是说，当执行一条DML语句，MySQL会自动隐式的提交事务


-- 事务操作
-- 数据准备
create table account(
                        id int auto_increment primary key comment '主键ID',
                        name varchar(10) comment '姓名',
                        money int comment '余额'
)comment '账户表';
insert into account (id,name, money) values (null,'张三',2000),(null,'李四',2000);

-- 恢复数据
update account set money = 2000 where name = '张三' or name = '李四';


-- 方式一
select @@autocommit;
set @@autocommit = 0;
set @@autocommit = 1;

-- 转账操作(张三给李四转账1000)
-- 1.查询张三余额
select money from account where name = '张三';
-- 2.将张三账户余额-1000
update account set money = ( money - 1000 ) where name = '张三';
-- 3.将李四账户余额+1000
update account set money = ( money + 1000 ) where name = '李四';

-- 提交事务
commit ;
-- 回滚事务
rollback ;

-- 方式二
-- 开启事务
start transaction ;
-- 转账操作(张三给李四转账1000)
-- 1.查询张三余额
select money from account where name = '张三';
-- 2.将张三账户余额-1000
update account set money = ( money - 1000 ) where name = '张三';
-- 3.将李四账户余额+1000
update account set money = ( money + 1000 ) where name = '李四';
-- 提交事务
commit ;
-- 回滚事务
rollback ;


-- 事务的四大特性(ACID)
-- 原子性(Atomicity)：事务是不可分割的最小操作单元，要么全部成功要么全部失败
-- 一致性(Consistency)：事务完成时，必须使所有的数据都保持一致状态
-- 隔离型(Isolation)：数据库系统提供的隔离机制，保证事务在不受外部并发操作影响的环境下运行
-- 持久性(Durability)：事务一旦提交或回滚，它对数据库中的数据的改变就是永久的

-- 并发事务问题
-- 1.脏读：一个事务读到另一个事务还没有提交的数据
-- 2.不可重复读：一个事务先后读取同一条数据，但两次读取的数据不同，称之为不可重复读
-- 3.幻读：一个事务按照条件查询数据时，没有对应的数据行，但是在插入数据时，又发现这行数据已经存在，好像出现了“幻影”

-- 事务隔离级别
-- 隔离级别             脏读      不可重复读       幻读
-- Read uncommitted     ✓          ✓            ✓
-- Read committed       ✕          ✓            ✓
-- Repeatable Read(默认) ✕          ✕            ✓
-- Serializable         ✕          ✕            ✕

-- 查看事务隔离级别
select @@transaction_Isolation;
-- 设置事务的隔离级别
-- SET [SESSION | GLOBAL] TRANSACTION ISOLATION LEVEL {READ UNCOMMITTED | READ COMMITTED | REPEATABLE READ | SERIALIZABLE};

-- 注意：事务的隔离级别越高，数据越安全，但是性能越低