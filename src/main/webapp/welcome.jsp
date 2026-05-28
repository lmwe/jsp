<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.util.XSSFilter" %>
<%
    // 检查用户是否已登录
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // 对用户名进行 XSS 清理
    String safeUser = XSSFilter.clean(user);
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>欢迎页面</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .welcome-container {
            background: white;
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            text-align: center;
            max-width: 500px;
        }
        
        h1 {
            color: #333;
            margin-bottom: 20px;
            font-size: 32px;
        }
        
        .user-info {
            font-size: 18px;
            color: #666;
            margin-bottom: 30px;
        }
        
        .username {
            color: #667eea;
            font-weight: bold;
            font-size: 24px;
        }
        
        .menu {
            margin: 30px 0;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
        }
        
        .menu h3 {
            color: #333;
            margin-bottom: 15px;
        }
        
        .menu a {
            display: block;
            padding: 10px;
            margin: 8px 0;
            background: white;
            color: #667eea;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
            border: 2px solid #667eea;
        }
        
        .menu a:hover {
            background: #667eea;
            color: white;
            transform: translateX(5px);
        }
        
        button {
            padding: 12px 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: transform 0.2s;
        }
        
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body>
    <div class="welcome-container">
        <h1>🎉 登录成功</h1>
        
        <div class="user-info">
            欢迎您，<span class="username"><%= safeUser %></span>
        </div>
        
        <div class="menu">
            <h3>功能菜单</h3>
            <a href="dropdown.jsp">📍 Fetch API 下拉框联动示例</a>
            <a href="dropdown_ajax.jsp">📍 AJAX 下拉框联动示例</a>
            <a href="#">📊 数据统计（示例）</a>
            <a href="#">⚙️ 系统设置（示例）</a>
        </div>
        
        <form action="logoutServlet" method="get">
            <button type="submit">退出登录</button>
        </form>
    </div>
</body>
</html>
