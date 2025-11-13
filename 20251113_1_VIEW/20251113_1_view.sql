-- 视图
-- 视图(View)是一种虚拟存在的表。视图中的数据并不在数据库中实际存在，行和列数据来自自定义视图的查询中使用的表，并且是在使用视图是动态生成的
-- 视图只保存了查询的SQL逻辑，不保存查询结果。所以在创建视图时，主要的工作就落在创建这条SQL查询语句上

-- 1.创建
-- CREATE [OR REPLACE] VIEW 视图名称 [(列名列表)] AS SELECT语句 [WITH [CASCADED|GLOBAL] CHECK OPTION]

-- 2.查询
-- 查看创建视图语句：SHOW CREATE VIEW 视图名称;
-- 查看视图数据：SELECT * FROM 视图名称……;

-- 3.修改
-- 方式一：CREATE [OR REPLACE] VIEW 视图名称 [(列名列表)] AS SELECT语句 [WITH [CASCADED|GLOBAL] CHECK OPTION]
-- 方式二：ALTER VIEW 视图名称 [(列名列表)] AS SELECT语句 [WITH [CASCADED|GLOBAL] CHECK OPTION]

-- 4.删除
-- DROP VIEW [IF EXISTS] 视图名称 [,视图名称]


-- 视图的检查选项
-- 当使用WITH CHECK OPTION子句创建视图时，MySQL会通过视图检查正在更改的每个行，例如插入、更新、删除，以使其符合视图的定义
-- MySQL允许基于另一个视图创建视图，它还会检查依赖视图中的规则以保持一致性。
-- 为了确定检查的范围，mysql提供了两个选项：CASCADED和LOCAL。默认值为CASCADED


-- 视图的更新
-- 要使视图更新，视图中的行之间必须存在一对一的关系
-- 如果视图包含以下任何一项，则该视图不可更新
-- 1.聚合函数或窗口函数(sum(),min(),max(),count()等)
-- 2.DISTINCT
-- 3.GROUP BY
-- 4.HAVING
-- UNION或UNION ALL


-- 视图的作用

-- 1.操作简单
-- 视图不仅可以简化用户对数据的理解，也可以简化他们的操作。那些被经常使用的查询可以被定义为视图，从而使得用户不必为以后的操作每次指定全部的条件

-- 2.安全
-- 数据库可以授权，但不能授权到数据库特定行和特定列上。通过视图，用户只能查询和修改他们所能见到的数据

-- 3.数据独立
-- 视图可以帮助用户屏蔽真实表结构变化带来的影响 