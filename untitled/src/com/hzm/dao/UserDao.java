package com.hzm.dao;

import cn.hutool.db.Entity;
import cn.hutool.db.PageResult;
import com.hzm.entity.T_user;

public interface UserDao {
    //1.通过用登录名或者手机或者邮箱查询用户
    T_user findByLoginnameOrTelOrEmail(String username);

    //2.去数据库分页查询
    PageResult<Entity> selectUsersByPage(int i, int limit);
}
