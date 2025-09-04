package com.hzm.service;

import com.hzm.entity.T_user;

public interface UserService {
    //1.登录功能
    T_user login(String username, String password);

    //2.分页查询
    String selectUserByPage(int page, int limit);
}
