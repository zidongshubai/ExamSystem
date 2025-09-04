<%--
  Created by IntelliJ IDEA.
  User: Administrator
  Date: 2024/10/12
  Time: 9:42
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>广科在线考试系统</title>
    <link href="../layui/layui/css/layui.css" rel="stylesheet" type="text/css">
    <script src="../layui/layui/layui.js"></script>
    <link rel="icon" href="../imgs/1d6480b2e868b8b8.png" type="image/x-icon">
</head>
<body>
<div class="layui-layout layui-layout-admin">
    <div class="layui-header">
        <div class="layui-logo layui-hide-xs layui-bg-black style='font-size:20px'">考试后台管理系统</div>
        <!-- 头部区域（可配合layui 已有的水平导航） -->
        <ul class="layui-nav layui-layout-left">
            <!-- 移动端显示 -->
            <li class="layui-nav-item layui-show-xs-inline-block layui-hide-sm" lay-header-event="menuLeft">
                <i class="layui-icon layui-icon-spread-left"></i>
            </li>

            <li class="layui-nav-item layui-hide-xs"><a href="https://www.gkd.edu.cn/" target="_blank"><img src="../imgs/1d6480b2e868b8b8.png" alt="" style="height: 60px">&nbsp;&nbsp;<span style="font-size: 20px;">广州科技职业技术大学</span></a></li>
            <li class="layui-nav-item layui-hide-xs" ><i class="layui-icon layui-icon-time" style="font-size: 20px; color: #ffffff;"></i>
                <span id="time" >2024年9月25日 08:49:15 星期三</span></li>

        </ul>
        <ul class="layui-nav layui-layout-right">
            <li class="layui-nav-item layui-hide layui-show-md-inline-block">
                <a href="javascript:;">
                    <img src="//tva1.sinaimg.cn/crop.0.0.118.118.180/5db11ff4gw1e77d3nqrv8j203b03cweg.jpg" class="layui-nav-img">
                    ${user.username}
                </a>
                <dl class="layui-nav-child">
                    <dd><a href="">账号：${user.loginname}</a></dd>
                    <dd><a href="">邮箱：${user.email}</a></dd>
                    <dd><a href="">手机：${user.tel}</a></dd>
                    <dd><a href="">性别：${user.sex==1?"男":"女"}</a></dd>
                    <dd><a href="">安全退出</a></dd>
                </dl>
            </li>
            <li class="layui-nav-item" lay-header-event="menuRight" lay-unselect>
                <a href="javascript:;">
                    <i class="layui-icon layui-icon-more-vertical"></i>
                </a>
            </li>
        </ul>
    </div>

    <div class="layui-side layui-bg-black">
        <div class="layui-side-scroll">
            <!-- 左侧导航区域（可配合layui已有的垂直导航） -->
            <ul class="layui-nav layui-nav-tree" lay-filter="test">
                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-app" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;系统管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;"
                               data-url="userEdit.jsp"
                               data-id="userEdit"
                               data-title="<i class='layui-icon layui-icon-user'
                                           style='font-size: 18px; color: #009688;'></i>&nbsp;&nbsp;用户维护"
                               class="site-demo-active"
                               data-type="tabAdd">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<i class="layui-icon layui-icon-user" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;"
                               data-url="roleEdit.jsp"
                               data-id="roleEdit"
                               data-title="<i class='layui-icon layui-icon-release'
                                           style='font-size: 18px; color: #009688;'></i>&nbsp;&nbsp;角色维护"
                               class="site-demo-active"
                               data-type="tabAdd">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<i class="layui-icon layui-icon-release" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;角色维护</a></dd>
                        <dd><a href="javascript:;"
                               data-url="menuEdit.jsp"
                               data-id="menuEdit"
                               data-title="<i class='layui-icon layui-icon-table'
                                           style='font-size: 18px; color: #009688;'></i>&nbsp;&nbsp;菜单维护"
                               class="site-demo-active"
                               data-type="tabAdd">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<i class="layui-icon layui-icon-table" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;菜单维护</a></dd>
                        <dd><a href="javascript:;"
                               data-url="perEdit.jsp"
                               data-id="perEdit"
                               data-title="<i class='layui-icon layui-icon-diamond'
                                           style='font-size: 18px; color: #009688;'></i>&nbsp;&nbsp;权限维护"
                               class="site-demo-active"
                               data-type="tabAdd">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<i class="layui-icon layui-icon-diamond" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;权限维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-username" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;学生管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-friends" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;教师管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-list" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;题库管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-file" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;试卷管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-form" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;成绩管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-chart-screen" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;报表管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>

                <li class="layui-nav-item">
                    <a class="" href="javascript:;"><i class="layui-icon layui-icon-date" style="font-size: 15px; color: #ffffff;"></i>&nbsp;&nbsp;日志管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;用户维护</a></dd>
                        <dd><a href="javascript:;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;角色维护</a></dd>
                    </dl>
                </li>
            </ul>
        </div>
    </div>

    <div class="layui-body">
        <!-- 内容主体区域 -->
        <div style="padding: 10px">
        <div class="layui-tab layui-tab-card layui-tab-brief" lay-filter="demo" lay-allowclose="true">
            <ul class="layui-tab-title">
                <li class="layui-this"><i class="layui-icon layui-icon-home" style="font-size: 20px; color: #009688;"></i>
                    后台首页</li>
            </ul>
            <div class="layui-tab-content" style="height: 755px">
                <div class="layui-tab-item layui-show">
                    <iframe src="welcome.jsp" style="width: 100%;height: 100%;border: none"></iframe>
                </div>

            </div>
        </div>
    </div>
</div>

    <div class="layui-footer" >
        <center>
        <!-- 底部固定区域 -->
        @广州科技职业技术大学
        </center>
    </div>
</div>

<script>
    //定义一个函数用来获取时间
    function getTiem() {
        var date = new Date();
        var year = date.getFullYear();
        var month = (date.getMonth() + 1).toString().padStart(2, "0");
        var day = date.getDate().toString().padStart(2, "0");
        var hours = date.getHours().toString().padStart(2, "0");
        var minutes = date.getMinutes().toString().padStart(2, "0");
        var seconds = date.getSeconds().toString().padStart(2, "0");
        var week = date.getDay();
        var weekStr = ["日","一", "二", "三", "四", "五", "六"];
        return (
            " " +
            year +
            "年" +
            month +
            "月" +
            day +
            "日   " +
            hours +
            ":" +
            minutes +
            ":" +
            seconds +
            "   星期" +
            weekStr[week]
        );
    }
    var timer = setInterval(function () {
        //每隔一秒钟获取时间
        var timestr = getTiem();
        //将获取到的时间修改显示的内容
        var time = document.getElementById("time")
        time.innerHTML = timestr;
    }, 1000);
    //JS
    layui.use(['element', 'layer', 'util'], function(){
        var element = layui.element
            ,layer = layui.layer
            ,util = layui.util
            ,$ = layui.$;

        //头部事件
        util.event('lay-header-event', {
            //左侧菜单事件
            menuLeft: function(othis){
                layer.msg('展开左侧菜单的操作', {icon: 0});
            }
            ,menuRight: function(){
                layer.open({
                    type: 1
                    ,content: '<div style="padding: 15px;">处理右侧面板的操作</div>'
                    ,area: ['260px', '100%']
                    ,offset: 'rt' //右上角
                    ,anim: 5
                    ,shadeClose: true
                });
            }
        });

        var active={
            //在这里给active绑定几项事件，后面可通过active调用这些事件
            tabAdd: function (url, id, title) {
                //新增一个Tab项 传入三个参数，分别对应其标题，tab页面的地址，还有一个规定的id，是标签中data-id的属性值
                //关于tabAdd的方法所传入的参数可看layui的开发文档中基础方法部分
                element.tabAdd('demo', {
                    title: title,
                    content: '<iframe data-frameid="' + id
                        + '" scrolling="auto" frameborder="0" src="'
                        + url + '" style="width:100%;height: 730px"></iframe>',
                    id: id
                    //规定好的id
                })
                element.render('tab');

            },
            tabChange: function (id) {
                //切换到指定Tab项
                element.tabChange('demo', id); //根据传入的id传入到指定的tab项
            },
            tabDelete: function (id) {
                element.tabDelete("demo", id);//删除
            },
            tabDeleteAll: function (ids) {//删除所有
                $.each(ids, function (i, item) {
                    element.tabDelete("demo", item); //ids是一个数组，里面存放了多个id，调用tabDelete方法分别删除
                })

            }
        }
        //当点击有site-demo-active属性的标签时，即左侧菜单栏中内容 ，触发点击事件
        $('.site-demo-active').on(
            'click',
            function () {
                console.log("222222222222222222")
                var dataid = $(this);

                //这时会判断右侧.layui-tab-title属性下的有lay-id属性的li的数目，即已经打开的tab项数目
                if ($(".layui-tab-title li[lay-id]").length <= 0) {
                    //如果比零小，则直接打开新的tab项
                    active
                        .tabAdd(dataid.attr("data-url"), dataid
                            .attr("data-id"), dataid
                            .attr("data-title"));
                } else {
                    //否则判断该tab项是否以及存在

                    var isData = false; //初始化一个标志，为false说明未打开该tab项 为true则说明已有
                    $.each($(".layui-tab-title li[lay-id]"),
                        function () {
                            //如果点击左侧菜单栏所传入的id 在右侧tab项中的lay-id属性可以找到，则说明该tab项已经打开
                            if ($(this).attr("lay-id") == dataid
                                .attr("data-id")) {
                                isData = true;
                            }
                        })
                    if (isData == false) {
                        //标志为false 新增一个tab项
                        active.tabAdd(dataid.attr("data-url"), dataid
                            .attr("data-id"), dataid
                            .attr("data-title"));
                    }
                }
                //最后不管是否新增tab，最后都转到要打开的选项页面上
                active.tabChange(dataid.attr("data-id"));
            });
    });
</script>
</body>
</html>
