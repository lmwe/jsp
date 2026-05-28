<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>JSP下拉框联动示例</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 100px auto;
            text-align: center;
        }
        a {
            display: inline-block;
            padding: 15px 30px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 16px;
        }
        a:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>欢迎使用JSP示例系统</h1>
    <p>请选择以下功能：</p>
    <div style="margin-top: 30px;">
        <a href="login.jsp" style="margin-right: 20px; background-color: #667eea;">🔐 登录系统（带验证码）</a>
    </div>
    <div style="margin-top: 20px;">
        <a href="dropdown.jsp" style="margin-right: 20px;">Fetch API 下拉框联动示例</a>
        <a href="dropdown_ajax.jsp">AJAX 下拉框联动示例</a>
    </div>
</body>
</html>
