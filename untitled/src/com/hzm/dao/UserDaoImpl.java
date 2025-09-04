package com.hzm.dao;

import cn.hutool.db.Db;
import cn.hutool.db.Entity;
import cn.hutool.db.Page;
import cn.hutool.db.PageResult;
import com.hzm.entity.T_user;

import java.sql.SQLException;
import java.util.List;

public class UserDaoImpl implements UserDao {
    @Override
    public T_user findByLoginnameOrTelOrEmail(String username) {
        String sql="select * from t_user where loginname = ? or tel = ? or email = ?";
        //查询
        try {
            List<T_user> result = Db.use().query(sql, T_user.class,username,username,username);
            if(result.size()>0){
                return result.get(0);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;
    }

    @Override
    public PageResult<Entity> selectUsersByPage(int i, int limit) {
        String sql="select * from t_user";
        //Page对象通过传入页码和每页条目数达到分页目的
        try {
            PageResult<Entity> result = Db.use().page(Entity.create("t_user").set("password", " > 1"), new Page(i, limit));
            return result;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}
