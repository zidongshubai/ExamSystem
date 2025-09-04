package com.hzm.controller;

import cn.hutool.json.JSONObject;
import com.hzm.entity.T_user;
import com.hzm.service.UserService;
import com.hzm.service.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user/*")
public class UserController extends HttpServlet {
    private UserService userService = new UserServiceImpl();
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //处理中文乱码问题
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        response.setContentType("text/html;charset=utf-8");
        //判断用户操作
        String uri =request.getRequestURI();
        //1.登录功能
        if (uri.endsWith("login.do")) {
            login(request, response);
        }
        if(uri.endsWith("selectUser.do")){
            selectUsers(request, response);
        }
    }

    //分页查询用户
    private void selectUsers(HttpServletRequest request, HttpServletResponse response) throws IOException {
        //2.用户数据查询
        //layui自动封装了两个参数，这两个分页参数可以直接获取
        int page=Integer.parseInt(request.getParameter("page"));
        int limit=Integer.parseInt(request.getParameter("limit"));
        System.out.println("page=="+page+",limit=="+limit);
        //去service层完成业务处理
        String json=userService.selectUserByPage(page,limit);
        //将最终的数据返回给浏览器客户端
        response.getWriter().append(json);
    }

    //1.登录功能
    private void login(HttpServletRequest request, HttpServletResponse response) throws IOException {
        //获取提交的信息
        String json= request.getParameter("json");
        //解析出json的数据
        JSONObject obj=new JSONObject(json);
        String username=obj.getStr("username");
        String password=obj.getStr("password");
        System.out.println("json=="+json+"，用户名："+username+"，密码："+password);
        //完成用户登录功能
        T_user user=userService.login(username,password);
        if(user!=null){
            //登录成功
            //将用户信息保存到session中给主界面使用
            HttpSession session= request.getSession();
            session.setAttribute("user",user);
            //跳转到主界面
            response.getWriter().append("1");
            //response.sendRedirect("main.jsp");
            return;
        }
        //密码或用户名不正确则返回给登录界面
        response.getWriter().append("0");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }


}
