<%--
  Created by IntelliJ IDEA.
  User: zidon
  Date: 2024/11/10
  Time: 18:59
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>广科在线考试系统登录界面</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="./layui/layui/css/layui.css" rel="stylesheet" type="text/css">
  <script src="./layui/layui/layui.js"></script>
  <link rel="icon" href="./imgs/logo.png" type="image/x-icon">
</head>
<body>
<div class="layui-row">
  <div class="layui-col-md8">
    <div class="grid-demo grid-demo-bg1">
      <img src="./imgs/vvfy.png" alt="" style="width: 100%;height: 100vh">
    </div>
  </div>
  <div class="layui-col-md4" style="padding: 50px;padding-top: 100px">
    <div class="grid-demo">
      <div  style="text-align: center;">
        <img src="./imgs/logo.png" alt="" style="width: 25%">
        <h3 style="font-size: 35px;font-weight: 600;">
          广科在线考试系统
        </h3>
      </div>
      <form class="layui-form" style="margin-top: 30px;padding: 10px">
        <div class="demo-login-container">
          <div class="layui-form-item">
            <div class="layui-input-wrap">
              <input type="text" name="username" value="" lay-verify="required|username"
                     placeholder="请输入账号" autocomplete="off" class="layui-input" style="border-radius: 5px;">
            </div>
          </div>
          <div class="layui-form-item">
            <div class="layui-input-wrap">
              <input type="password" name="password" value="" lay-verify="password"
                     placeholder="请输入密码" autocomplete="off" class="layui-input" style="border-radius: 5px">
            </div>
          </div>
          <div class="layui-form-item">
            <input type="checkbox" name="autlog" lay-skin="primary" style="vertical-align: middle">
            <label style="vertical-align: middle;display: inline-block;margin-bottom: -5px">自动登录</label>
            <a href="#forget" style="float: right; margin-top: 7px;color: #0d6efd">忘记密码？</a>
          </div>
          <div class="layui-form-item">
            <button type="submit" class="layui-btn layui-bg-blue layui-btn-fluid" lay-submit lay-filter="demo-login" style="margin-top: 20px">登录</button>
          </div>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
<script>
  layui.use(function() {
    var form = layui.form;
    var layer = layui.layer;
    var util=layui.util;
    var $=layui.jquery;
    // 自定义验证规则
    form.verify({
      // 验证用户名，且为必填项
      username: function (value, elem) {
        if (!new RegExp("^[a-zA-Z0-9_\u4e00-\u9fa5\\s·]+$").test(value)) {
          return '用户名不能有特殊字符';
        }
        if (/(^_)|(__)|(_+$)/.test(value)) {
          return '用户名首尾不能出现下划线';
        }
      },
      // 验证密码，且为必填项
      password: function (value, elem) {
        if (!/^[\S]{6,16}$/.test(value)) {
          return '密码必须为 6 到 16 位的非空字符';
        }
      }
    });
    // 提交事件
    form.on('submit(demo-login)', function(data){
      /*
      layer.alert(JSON.stringify(data.field),{
          title:'最终提交的信息'
      });
      */
      //将登录的信息提交给servlet
      var url="http://localhost:8080/untitled_war_exploded/user/login.do";
      var json={json:JSON.stringify(data.field)};
      console.log(json);
      $.post(url,json,function (data){
        console.log("返回的结果是："+data);
        if(data=="1"){
          //登录成功
          //跳转到主界面
          window.location.href='http://localhost:8080/untitled_war_exploded/jsp/main.jsp';
        }else {
          //给出提示
          layer.msg('用户名或者密码错误',{icon:5});
        }
      });
      return false;
      /*
      var field = data.field;// 获取表单字段值
      // 显示填写结果，仅作演示用
      layer.alert(JSON.stringify(field), {
          title: '登录用户'
      });
      // 此处可执行 Ajax 等操作 //
      // …
      return false; // 阻止默认 form 跳转
      */

    });

  })
</script>
</html>
