<%--
  Created by IntelliJ IDEA.
  User: Administrator
  Date: 2024/10/12
  Time: 11:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link href="../layui/layui/css/layui.css" rel="stylesheet">
    <script src="../layui/layui/layui.js"></script>
    <script src="../echarts.min.js"></script>
</head>
<script>
    layui.use(['carousel', 'form'], function(){
        var carousel = layui.carousel
            ,form = layui.form;

        //改变下时间间隔、动画类型、高度
        carousel.render({
            elem: '#test2'
            ,interval: 1800
            ,anim: 'fade'
            ,height: '600px'
            ,width:'100%'
        });

        var chartBingTu = echarts.init(document.getElementById('EchartBingTu'));
        var chartZhuZhuang = echarts.init(document.getElementById("EchartZhuZhuang"));
        var chartZheXian = echarts.init(document.getElementById("EchartZheXian"));
        var optionchart = {
            textStyle:{
                color: '#ffffff',
            },
            backgroundColor:"#040e65",
            color: ['rgb(250,200,88)', 'rgb(250,200,88)'],
            grid: {
                //占比大小
                left: "5%",
                right: "5%",
                bottom: "10%",
                containLabel: true,
            },
            title: {
                text: "数据显示",
                left: "center",


                textStyle:{
                    color: '#66DD66',
                }
            },
            tooltip: {
                trigger: "axis",
                formatter: function (params) {
                    console.log(params[0].seriesName);
                    return (
                        "2022年数据" +
                        "<br/>" +
                        params[0].seriesName +
                        ":" +
                        params[0].data +
                        "<br>" +
                        params[1].seriesName +
                        ":" +
                        params[1].data +
                        "<br>"
                    ); // + params[2].seriesName + ':' + params[2].data
                },
            },
            legend: {
                data: ["销量"],
                left: "right",
                textStyle:{
                    color: '#ffffff',
                }
            },
            xAxis: {
                type: "category",
                data: ["衬衫", "羊毛衫", "雪纺衫", "裤子"],
            },
            yAxis: {
                type: "value",
                min: 0,
                name: "单位 W",
                splitNumber: 5, // 设置为 5 表示显示五行刻度线
            },
            series: [
                {
                    name: "销量",
                    type: "bar",
                    data: [5, 2, 3, 4],
                    barWidth: "30", //设置柱子的width
                },
                {
                    name: "app",
                    type: "bar",
                    data: [8, 2, 3, 4],
                    itemStyle: {
                        color: "blue",
                    },
                },
            ],

        };

        var optionchartZhe = {
            title: {
                text: '数据分析'
            },
            textStyle:{
                color: '#ffffff',
            },
            backgroundColor:"#040e65",
            tooltip: {},
            legend: { //顶部显示 与series中的数据类型的name一致
                data: ['销量', '产量', '营业额', '单价']
            },
            xAxis: {
                // type: 'category',
                // boundaryGap: false, //从起点开始
                data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
            },
            yAxis: {
                type: 'value'
            },
            series: [{
                name: '销量',
                type: 'line', //线性
                data: [145, 230, 701, 734, 1090, 1130, 1120],
            }, {
                name: '产量',
                type: 'line', //线性
                data: [720, 832, 801, 834, 1190, 1230, 1220],
            }, {
                smooth: true, //曲线 默认折线
                name: '营业额',
                type: 'line', //线性
                data: [820, 932, 901, 934, 1290, 1330, 1320],
            }, {
                smooth: true, //曲线
                name: '单价',
                type: 'line', //线性
                data: [220, 332, 401, 534, 690, 730, 820],
            }]
        };

        var optionchartBing = {
            title: {
                subtext: '总人数:${ageinfo.total}人', //副标题
                x: 'center' //标题居中
            },
            textStyle:{
                color: '#ffffff',
            },
            backgroundColor:"#040e65",
            tooltip: {
                // trigger: 'item' //悬浮显示对比
            },
            legend: {
                orient: 'vertical', //类型垂直,默认水平
                left: 'left', //类型区分在左 默认居中
                data: ['18岁以下', '18-30岁', '31-44岁', '45-60岁', '60岁以上']
            },
            series: [{

                type: 'pie', //饼状
                radius: '60%', //圆的大小
                center: ['240px', '120px'], //居中
                height: '170px',
                width: '170px',
                data: [{
                    value: "10",
                    name: '18岁以下'
                }, {
                    value:  "10",
                    name: '18-30岁'
                }, {
                    value:  "10",
                    name: '31-44岁'
                }, {
                    value: "10",
                    name: '45-60岁'
                }, {
                    value:  "10",
                    name: '60岁以上'
                }]
            }]
        };
        chartBingTu.setOption(optionchartBing, true); // 饼状图
        chartZhuZhuang.setOption(optionchart, true); // 柱状图
        chartZheXian.setOption(optionchartZhe, true); // 折线图

    });

</script>

<body>
<div class="layui-row">
    <div class="layui-col-xs8">
        <div class="grid-demo grid-demo-bg1">
            <div class="layui-col-xs12">
                <div class="grid-demo grid-demo-bg1">
                    <div class="layui-carousel" id="test2" lay-filter="test2">
                        <div carousel-item="">
                            <div><a href="#"> <img src="../imgs/lb1.jpg" alt="" style="width: 100%;height: 100%"></a></div>
                            <div><a href="#"><img src="../imgs/lb2.jpg" alt="" style="width: 100%;height: 100%"></a></div>
                            <div><a href="#"><img src="../imgs/lb3.jpg" alt="" style="width: 100%;height: 100%"></a></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="layui-col-xs12">
                <div class="grid-demo">
                    <p style="font-size: 20px;font-weight: bold;padding-top: 5px">友情链接</p>
                    <div class="layui-row layui-col-space10" style="padding-top: 8px">
                        <div class="layui-col-md4">
                            <div><a href="https://lib.gkd.edu.cn/channels/206.html" target="_blank">
                                <img src="../imgs/lb1.jpg" alt="" style="width: 100%;height: 25%"></a></div>
                        </div>
                        <div class="layui-col-md4">
                            <div><a href="https://zs.gkd.edu.cn/" target="_blank">
                                <img src="../imgs/lb2.jpg" alt="" style="width: 100%;height: 25%"></a></div>
                        </div>
                        <div class="layui-col-md4">
                            <div><a href="https://news.gkd.edu.cn/channels/2401.html" target="_blank">
                                <img src="../imgs/lb3.jpg" alt="" style="width: 100%;height: 25%"></a></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="layui-col-xs4">
        <div class="grid-demo">
            <div class="layui-row layui-col-space10" style="padding-left: 5px">
                <div class="layui-col-md12">
                    <div class="layui-card">
                        <div class="layui-card-body">
                            <div id="EchartBingTu" style=" width: 100%; height: 34%;"></div>
                        </div>
                    </div>
                </div>
                <div class="layui-col-md12">
                    <div class="layui-card">
                        <div class="layui-card-body">
                            <div id="EchartZhuZhuang" style=" width: 100%; height: 34%;"></div>
                        </div>
                    </div>
                </div>
                <div class="layui-col-md12">
                    <div class="layui-card">
                        <div class="layui-card-body">
                            <div id="EchartZheXian" style=" width: 100%; height: 34%;"></div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>

</body>
</html>
