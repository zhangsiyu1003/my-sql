-- 索引

-- 索引(index)是帮助MySQL高效获取数据的数据结构(有序)。
-- 在数据之外，数据库系统还维护着满足特定查找算法的数据结构，这些数据结构以某种方式引用(指向)数据，
-- 这样就可以在这些数据结构上实现高级查找算法，这种数据结构就是索引


-- 索引的优缺点

-- 优势：
-- 1.提高数据检索的效率，降低数据库的IO成本
-- 2.通过索引列对数据进行排序，降低数据排序的成本，降低CPU的消耗

-- 劣势：
-- 1.索引列也是要占用空间的
-- 索引大大提高了查询效率，同时也降低更新表的速度，如对表进行INSERT、UPDATE、DELETE时，效率降低

-- 为什么InnoDB存储引擎选择使用B+tree索引结构？
-- 1.相对于二叉树，层级更少，搜索效率更高
-- 2.对于B-tree，无论是叶子节点还是非叶子节点，都会保存数据，这样导致一页中存储的键值减少，指针跟着减少，
--   要同样保存大量数据，只能增加树的高度，导致性能降低
-- 相对Hash索引，B+tree支持范围匹配及排序操作



-- 索引分类

-- 1.主键索引
-- 针对于表中主键创建的索引。默认自动创建，只能有一个。PRIMARY

-- 2.唯一索引
-- 避免同一个表中某数据列中的值重复。可以有多个。UNIQUE

-- 3.常规索引
-- 快速定位特定数据。可以有多个。

-- 4.全文索引
-- 全文索引查找的数文本中的关键字，而不是比较索引中的值。FULLTEXT


-- 在InnoDB存储引擎中，根据索引的存储形式，又可以分为以下两种：

-- 1.聚集索引(Clustered Index)：
-- 将数据存储与索引放到了一块，索引结构的叶子节点保存了行数据。必须有，而且只有一个

-- 2.二级索引(Secondary Index)：(也叫辅助索引、非聚集索引)
-- 将数据与索引分开存储，索引结构的叶子节点关联的是对应的主键。可以存在多个

-- 聚集索引选取规则：
-- 1.如果存在主键，主键索引就是聚集索引
-- 2.如果不存在主键，将使用第一个唯一(UNIQUE)索引作为聚集索引
-- 3.如果表没有主键，或没有合适的唯一索引，则InnoDB会自动生成一个rowid作为隐藏的聚集索引

-- 回表查询：先走二级索引找到对应的主键值，再根据主键值到聚集索引中拿到这一行的数据。


-- 索引语法：

-- 1.创建索引
-- CREATE [ UNIQUE | FULLTEXT ] INDEX index_name ON table_name (index_ccol_name,...);
-- 一个索引可以关联多个字段。关联一个字段为单列索引，关联多个字段为联合索引或组合索引

-- 查看索引
-- SHOW INDEX FROM table_name;

-- 删除索引
-- DROP INDEX index_name ON table_name;



-- SQL性能分析

-- SQL执行频率
-- MySQL客户端连接成功后，通过show [session|global] status 命令可以提供服务器状态信息。
-- 通过如下指令，可以查看当前数据库的INSERT、UPDATE、DELETE、SELECT的访问频次
SHOW GLOBAL STATUS LIKE 'Com_______';

-- 慢查询日志
-- 慢查询日志记录了所有执行时间超过指定参数(long_query_time，单位秒，默认10秒)的所有SQL语句的日志。
-- MySQL的慢查询的日志默认没有开启，需要在MySQL的配置文件(/ect/my.cnf)中配置如下信息：
-- 开启MySQL的慢查询日志开关
-- slow_query_log = 1
-- 设置慢日志的时间为2秒，SQL语句的执行时间超过2秒就会视为慢查询，记录慢查询日志
-- long_query_time = 2
-- 配置完毕后，通过以下指令重新启动MySQL服务器进行测试，查看慢日志文件中记录的信息：
-- /var/lib/mysql/localhost-slow.log



-- profile
-- show profiles能够在做SQL优化时帮助我们了解时间都耗费到哪里去了
-- 通过have_profiling参数，能看到当前MySQL是否支持profile操作
SELECT @@have_profiling;
-- 默认profiling是关闭的，可以通过set语句在session/global级别开启profiling
SET profiling= 1;
-- 执行一系列的SQL操作，然后通过如下指令查看指令的执行耗时
# 查看每一条SQL的耗时基本情况
show profiles;
# 查看指定query_id的SQL语句各个阶段的耗时情况
# show profile for query query_id;
show profile for query 15;
# 查看指定query_id的SQL语句的CPU使用情况
-- show profile cpu for query query_id;
show profile cpu for query 15;



-- explain执行计划
-- EXPLAIN或者DESC命令获取如何执行SELECT语句的信息，包括在SELECT语句执行过程中表如何连接和链接的顺序
-- 语法：
# 直接在select之前加上关键字exception/desc
-- EXPLAIN SELECT 字段列表 FROM 表名 WHERE 条件;

-- EXPLAIN执行计划中各字段的含义：

-- Id：select查询的序列号，表示查询中执行select子句或者操作表的顺序(Id相同的执行顺序从上到下；Id不同值越大越先执行)

-- select tyoe：表示 SELECT的类型，常见的取值有 SIMPLE(简单表，即不使用表连接或者子查询)、PRIMARY(主查询，即外层的查询)、
-- UNION(UNION 中的第二个或者后面的查询语句)、SUBOUERY(SELECT/WHERE之后包含了子查询)等

-- type：表示连接类型，性能由好到差的连接类型为NULL、system、const、eq ref、ref、range、index、all

-- possible_key：显示可能应用在这张表上的索引，一个或多个

-- key：实际使用的索引，如果为NULL，则没有使用索引

-- key_len：代表索引中使用的字节数，该值为索引字段最大可能长度，并非实际使用长度，在不损失精确性的情况下，长度越短越好

-- rows：MySQL认为必须要查询的行数，在innodb引擎的表中，是一个估计值，可能并不总是准确的

-- filtered：表示返回结果的行数占需读取的行数的百分比，filtered的值越大越好



-- 索引使用

-- 最左前缀法则
-- 如果索引了多列(联合索引)，要遵守最左前缀法则。最左前缀法则指的是查询从索引的最左列开始，并且不跳过索引中的列。
-- 如果跳跃某一列，索引将部分失效(后面的字段索引失效)。

-- 范围查询
-- 联合索引中，出现范围查询(>，<)，范围查询右侧的列索引失效


-- 索引失效情况

-- 索引列运算
-- 不要在索引列上进行运算操作，索引将失效

-- 字符串不加引号
-- 字符串类型的索引使用时不加引号，索引将失效

-- 模糊查询
-- 如果仅仅是尾部模糊匹配，索引不会失效，如果是头部模糊查询，索引失效

-- or连接的条件
-- 用or分割开的条件，如果or前的条件中的列有索引，而后面的列中没有索引，那么涉及的索引都不会被用到

-- 数据分布影响
-- 如果MySQL评估使用索引比全表更慢，则不使用索引

-- SQL提示：
-- SQL提示是优化数据库的一个重要手段，简单来说就是在SQL语句中加入一些人为的提示来达到优化操作的目的。
-- use index 建议使用该索引
-- ignore index 忽略该索引
-- forcce index 必须使用该索引
-- 在from 表名后使用