package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.util.CSRFTokenUtil;
import org.example.util.SQLInjectionFilter;
import org.example.util.XSSFilter;

import java.io.IOException;
import java.io.PrintWriter;

public class LoginServlet extends HttpServlet {
    
    // 模拟用户数据（实际项目中应该从数据库获取）
    private static final String VALID_USERNAME = "admin";
    private static final String VALID_PASSWORD = "123456";
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        PrintWriter out = response.getWriter();
        
        // 获取并清理用户输入，防止 XSS 攻击
        String username = XSSFilter.clean(request.getParameter("username"));
        String password = request.getParameter("password"); // 密码不需要 XSS 转义
        String captchaInput = XSSFilter.clean(request.getParameter("captcha"));
        String csrfToken = request.getParameter("csrfToken");
        
        // 检查 SQL 注入风险
        if (SQLInjectionFilter.containsSQLInjection(username)) {
            out.println("<script>alert('检测到非法输入！');window.location.href='login.jsp';</script>");
            return;
        }
        
        HttpSession session = request.getSession();
        String captchaCode = (String) session.getAttribute("captchaCode");
        String sessionCsrfToken = (String) session.getAttribute("csrfToken");
        
        // 验证 CSRF Token
        if (!CSRFTokenUtil.validateToken(sessionCsrfToken, csrfToken)) {
            out.println("<script>alert('CSRF验证失败！');window.location.href='login.jsp';</script>");
            return;
        }
        
        // 验证验证码
        if (captchaCode == null || !captchaCode.equals(captchaInput.toLowerCase())) {
            out.println("<script>alert('验证码错误！');window.location.href='login.jsp';</script>");
            return;
        }
        
        // 验证用户名和密码（实际项目中应该使用加密比对）
        if (VALID_USERNAME.equals(username) && VALID_PASSWORD.equals(password)) {
            // 登录成功，将用户信息存入 session
            session.setAttribute("user", username);
            session.removeAttribute("captchaCode"); // 清除验证码
            
            // 重新生成 Session ID，防止会话固定攻击
            session.invalidate();
            HttpSession newSession = request.getSession(true);
            newSession.setAttribute("user", username);
            
            out.println("<script>alert('登录成功！');window.location.href='welcome.jsp';</script>");
        } else {
            // 登录失败
            out.println("<script>alert('用户名或密码错误！');window.location.href='login.jsp';</script>");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // GET 请求生成 CSRF Token
        HttpSession session = request.getSession();
        String csrfToken = CSRFTokenUtil.generateToken();
        session.setAttribute("csrfToken", csrfToken);
        
        // 重定向到登录页面
        response.sendRedirect("login.jsp");
    }
}
