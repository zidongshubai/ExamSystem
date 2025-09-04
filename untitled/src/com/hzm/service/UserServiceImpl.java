package com.hzm.service;

import cn.hutool.db.Entity;
import cn.hutool.db.PageResult;
import cn.hutool.json.JSONObject;
import com.hzm.dao.UserDao;
import com.hzm.dao.UserDaoImpl;
import com.hzm.entity.T_user;

public class UserServiceImpl implements UserService {
    private UserDao userDao=new UserDaoImpl();

    //处理代码的业务逻辑
    @Override
    public T_user login(String username, String password) {
        //1.去数据库查询是否有这个用户
        T_user tUser=userDao.findByLoginnameOrTelOrEmail(username);
        //2.判断用户是否存在
        if(tUser!=null){
            //说明用户存在
            //判断密码是否正确
            if(password.equals(tUser.getPassword())){
                //说明密码正确
                return tUser;
            }
        }
        return null;
    }

    @Override
    public String selectUserByPage(int page, int limit) {
        //1.去数据库分页查询数据,去dao层查询出数据
        PageResult<Entity> result=userDao.selectUsersByPage(page-1,limit);
        //将查询到的结果封装成json数据
        JSONObject json=new JSONObject();
        json.putOnce("code",0);
        json.putOnce("msg","");
        json.putOnce("count",result.getTotal());
        json.putOnce("data",result);
        //将添加好的json对象的数据封装成jsonString
        String jsonString=json.toString();
        return jsonString;
    }
}
