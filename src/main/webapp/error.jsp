<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>错误页面</title>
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
        
        .error-container {
            background: white;
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            text-align: center;
            max-width: 500px;
        }
        
        h1 {
            color: #e74c3c;
            margin-bottom: 20px;
            font-size: 48px;
        }
        
        h2 {
            color: #333;
            margin-bottom: 15px;
        }
        
        p {
            color: #666;
            margin-bottom: 30px;
            font-size: 16px;
        }
        
        a {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: transform 0.2s;
        }
        
        a:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>⚠️</h1>
        <h2>抱歉，出现了一些问题</h2>
        <p>
            <% 
                Integer statusCode = (Integer) request.getAttribute("jakarta.servlet.error.status_code");
                String message = (String) request.getAttribute("jakarta.servlet.error.message");
                
                if (statusCode != null) {
                    if (statusCode == 404) {
                        out.print("您访问的页面不存在（404 错误）");
                    } else if (statusCode == 500) {
                        out.print("服务器内部错误（500 错误）");
                    } else {
                        out.print("错误代码：" + statusCode);
                    }
                } else {
                    out.print("未知错误");
                }
            %>
        </p>
        <a href="index.jsp">返回首页</a>
    </div>
</body>
</html>
