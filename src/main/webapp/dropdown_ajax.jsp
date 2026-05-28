<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AJAX 下拉框联动示例</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .note {
            background-color: #f9f9f9;
            padding: 10px;
            border-left: 4px solid #4CAF50;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <h1>AJAX 省份城市联动选择</h1>
    
    <div class="note">
        <p>本页面使用传统的 <strong>XMLHttpRequest (AJAX)</strong> 技术实现联动。</p>
    </div>
    
    <div class="form-group">
        <label for="province">请选择省份：</label>
        <select id="province" name="province" onchange="loadCities()">
            <option value="">-- 请选择省份 --</option>
        </select>
    </div>
    
    <div class="form-group">
        <label for="city">请选择城市：</label>
        <select id="city" name="city" disabled>
            <option value="">-- 请先选择省份 --</option>
        </select>
    </div>

    <script>
        // 页面加载时获取省份列表
        window.onload = function() {
            loadProvinces();
        };
        
        // 使用 AJAX 加载省份列表
        function loadProvinces() {
            var xhr = new XMLHttpRequest();
            xhr.open('GET', 'cityServlet', true);
            xhr.onreadystatechange = function () {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        var data = JSON.parse(xhr.responseText);
                        var provinceSelect = document.getElementById('province');
                        for (var i = 0; i < data.length; i++) {
                            var option = document.createElement('option');
                            option.value = data[i];
                            option.text = data[i];
                            provinceSelect.appendChild(option);
                        }
                    } else {
                        console.error('加载省份失败，状态码：' + xhr.status);
                    }
                }
            };
            xhr.send();
        }
        
        // 省份改变时加载对应城市
        function loadCities() {
            var provinceSelect = document.getElementById('province');
            var citySelect = document.getElementById('city');
            var province = provinceSelect.value;
            
            // 清空城市下拉框
            citySelect.innerHTML = '<option value="">-- 请选择城市 --</option>';
            
            if (province) {
                // 启用城市下拉框
                citySelect.disabled = false;
                
                // 使用 AJAX 加载城市列表
                var xhr = new XMLHttpRequest();
                var url = 'cityServlet?province=' + encodeURIComponent(province);
                xhr.open('GET', url, true);
                
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === 4) {
                        if (xhr.status === 200) {
                            var cities = JSON.parse(xhr.responseText);
                            for (var i = 0; i < cities.length; i++) {
                                var option = document.createElement('option');
                                option.value = cities[i];
                                option.text = cities[i];
                                citySelect.appendChild(option);
                            }
                        } else {
                            console.error('加载城市失败，状态码：' + xhr.status);
                            citySelect.innerHTML = '<option value="">-- 加载失败 --</option>';
                        }
                    }
                };
                
                xhr.send();
            } else {
                // 禁用城市下拉框
                citySelect.disabled = true;
                citySelect.innerHTML = '<option value="">-- 请先选择省份 --</option>';
            }
        }
    </script>
</body>
</html>
