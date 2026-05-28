<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.util.CSRFTokenUtil" %>
<%
    // 生成 CSRF Token
    String csrfToken = CSRFTokenUtil.generateToken();
    session.setAttribute("csrfToken", csrfToken);
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录</title>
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
        
        .login-container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            width: 400px;
        }
        
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 28px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: bold;
        }
        
        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        
        input[type="text"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .captcha-group {
            display: flex;
            gap: 10px;
            align-items: center;
        }
        
        .captcha-group input {
            flex: 1;
        }
        
        .captcha-image {
            cursor: pointer;
            border: 2px solid #ddd;
            border-radius: 5px;
            transition: border-color 0.3s;
        }
        
        .captcha-image:hover {
            border-color: #667eea;
        }
        
        .refresh-text {
            font-size: 12px;
            color: #999;
            margin-top: 5px;
        }
        
        button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s;
        }
        
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        button:active {
            transform: translateY(0);
        }
        
        .links {
            margin-top: 20px;
            text-align: center;
        }
        
        .links a {
            color: #667eea;
            text-decoration: none;
            font-size: 14px;
        }
        
        .links a:hover {
            text-decoration: underline;
        }
        
        .test-info {
            margin-top: 20px;
            padding: 15px;
            background-color: #f0f0f0;
            border-radius: 5px;
            font-size: 13px;
            color: #666;
        }
        
        .test-info strong {
            color: #333;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>用户登录</h2>
        
        <form action="loginServlet" method="post">
            <input type="hidden" name="csrfToken" value="<%= csrfToken %>">
            
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" placeholder="请输入用户名" required>
            </div>
            
            <div class="form-group">
                <label for="password">密码：</label>
                <input type="password" id="password" name="password" placeholder="请输入密码" required>
            </div>
            
            <div class="form-group">
                <label for="captcha">验证码：</label>
                <div class="captcha-group">
                    <input type="text" id="captcha" name="captcha" placeholder="请输入验证码" required 
                           maxlength="4" autocomplete="off">
                    <img src="captchaServlet" alt="验证码" class="captcha-image" 
                         id="captchaImage" title="点击刷新验证码">
                </div>
                <div class="refresh-text">看不清？点击图片刷新</div>
            </div>
            
            <button type="submit">登 录</button>
        </form>
        
        <div class="links">
            <a href="index.jsp">返回首页</a>
        </div>
        
        <div class="test-info">
            <strong>测试账号：</strong><br>
            用户名：admin<br>
            密码：123456
        </div>
    </div>
    
    <script>
        // 点击验证码图片刷新
        document.getElementById('captchaImage').addEventListener('click', function() {
            this.src = 'captchaServlet?' + new Date().getTime();
        });
        
        // 表单提交前验证
        document.querySelector('form').addEventListener('submit', function(e) {
            var captcha = document.getElementById('captcha').value;
            if (captcha.length !== 4) {
                e.preventDefault();
                alert('请输入4位验证码！');
            }
        });
    </script>
</body>
</html>
