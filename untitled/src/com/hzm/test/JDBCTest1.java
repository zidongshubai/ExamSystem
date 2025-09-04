package com.hzm.test;

import cn.hutool.db.Db;
import cn.hutool.db.Entity;
import cn.hutool.db.Page;
import cn.hutool.db.PageResult;
import org.junit.jupiter.api.Test;

import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class JDBCTest1 {
    //查询所有数据
    @Test
    public void selectAll() throws SQLException {
        //user为表名
        List<Entity> list=Db.use().findAll("t_user");
        //遍历查询数据
        list.forEach(System.out::println);
    }
    //条件查询
    @Test
    public void select1() throws SQLException {
        //以下是sql语句：？表示占位符
        String sql="select * from t_user where loginname < ?";
        //查询
        List<Entity> result = Db.use().query(sql, "2021120322411");
        //遍历查询数据
        result.forEach(System.out::println);
    }
    //模糊查询
    @Test
    public void select2() throws SQLException {
        //查询出名字带有文的
        String sql="select * from t_user where username like ?";
        //查询
        List<Entity> result = Db.use().query(sql, "%文%");
        //遍历查询数据
        result.forEach(System.out::println);
    }
    //登录sql语句
    @Test
    public void select3() throws SQLException {
        String sql="select * from t_user where loginname = ? or tel = ? or email = ?";
        //查询
        List<Entity> result = Db.use().query(sql, "2021120322411","2021120322411","2021120322411");
        result.forEach(System.out::println);
    }
    //分页查询
    @Test
    public void select4() throws SQLException {
        //查询
        String sql="select * from t_user";
        //Page对象通过传入页码和每页条目数达到分页目的
        PageResult<Entity> result = Db.use().page(Entity.create("t_user").set("password", " > 1"), new Page(1, 10));
        System.out.println("数据的总记录数："+result.getTotal());
        result.forEach(System.out::println);
    }
    //新增
    @Test
    public void insert() throws SQLException {
        String sql="INSERT INTO `hzm01`.`t_user`( `loginname`,`username`,`password`,`email`,`tel`,`sex`,`headImg`,`createTime`,`type`) VALUES (?,?,?,?,?,?,?,?,?)";
        int i=Db.use().execute(sql, "2021120322409", "老吴", "537276","72634189qq.com","13622572178",1,"狗头1683261157865.jpeg",new Date(),1);
        System.out.println(i==0?"失败":"成功");
    }
    //修改
    @Test
    public void update() throws SQLException {
        String sql="update t_user set password = ? where loginname = ?";
        int i=Db.use().execute(sql, "000000","2021120322409");
        System.out.println(i==0?"失败":"成功");
    }
    //删除
    @Test
    public void delete() throws SQLException {
        String sql="delete from t_user where loginname = ?";
        int i=Db.use().execute(sql,"2021120322409");
        System.out.println(i==0?"失败":"成功");
    }
}
