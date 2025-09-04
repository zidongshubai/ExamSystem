package p1;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/servlet1")
public class servlet1 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");
        PrintWriter out =response.getWriter();
        out.println("<html>");
        out.println("<body>");
        out.println("<table border='1' style='border-collapse:collapse;text-align:center;margin:auto;padding:8px;width:500px;height:50px'>");

        out.println("<thead style='background-color:#6ea8fe ;color:white;line-height:50px;font-size:25px'>");
        out.println("<th colspan='5'>");
        out.println("班级人员信息表");
        out.println("</th>");
        out.println("</thead>");

        out.println("<tbody style='background-color:#dee2e6'>");
        out.println("<tr>");
        out.println("<td>");
        out.println("序号");
        out.println("</td>");
        out.println("<td>");
        out.println("姓名");
        out.println("</td>");
        out.println("<td>");
        out.println("性别");
        out.println("</td>");
        out.println("<td>");
        out.println("手机");
        out.println("</td>");
        out.println("<td>");
        out.println("邮箱");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("1");
        out.println("</td>");
        out.println("<td>");
        out.println("张三");
        out.println("</td>");
        out.println("<td>");
        out.println("男");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("2");
        out.println("</td>");
        out.println("<td>");
        out.println("李四");
        out.println("</td>");
        out.println("<td>");
        out.println("男");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("3");
        out.println("</td>");
        out.println("<td>");
        out.println("王五");
        out.println("</td>");
        out.println("<td>");
        out.println("女");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("4");
        out.println("</td>");
        out.println("<td>");
        out.println("赵六");
        out.println("</td>");
        out.println("<td>");
        out.println("男");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("5");
        out.println("</td>");
        out.println("<td>");
        out.println("徐七");
        out.println("</td>");
        out.println("<td>");
        out.println("男");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("6");
        out.println("</td>");
        out.println("<td>");
        out.println("齐八");
        out.println("</td>");
        out.println("<td>");
        out.println("女");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("7");
        out.println("</td>");
        out.println("<td>");
        out.println("昊九");
        out.println("</td>");
        out.println("<td>");
        out.println("女");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("<tr>");
        out.println("<td>");
        out.println("8");
        out.println("</td>");
        out.println("<td>");
        out.println("楚十");
        out.println("</td>");
        out.println("<td>");
        out.println("女");
        out.println("</td>");
        out.println("<td>");
        out.println("1234567890");
        out.println("</td>");
        out.println("<td>");
        out.println("123@qq.com");
        out.println("</td>");
        out.println("</tr>");

        out.println("</tbody>");

        out.println("</table>");
        out.println("</body>");
        out.println("</html>");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
