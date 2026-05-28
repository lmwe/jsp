<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>下拉框联动示例</title>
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
    </style>
</head>
<body>
    <h1>省份城市联动选择</h1>
    
    <div class="form-group">
        <label for="province">请选择省份：</label>
        <select id="province" name="province">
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
        
        // 加载省份列表
        function loadProvinces() {
            fetch('cityServlet')
                .then(response => response.json())
                .then(data => {
                    const provinceSelect = document.getElementById('province');
                    data.forEach(province => {
                        const option = document.createElement('option');
                        option.value = province;
                        option.textContent = province;
                        provinceSelect.appendChild(option);
                    });
                })
                .catch(error => console.error('加载省份失败:', error));
        }
        
        // 省份改变时加载对应城市
        document.getElementById('province').addEventListener('change', function() {
            const province = this.value;
            const citySelect = document.getElementById('city');
            
            // 清空城市下拉框
            citySelect.innerHTML = '<option value="">-- 请选择城市 --</option>';
            
            if (province) {
                // 启用城市下拉框
                citySelect.disabled = false;
                
                // 加载城市列表
                var url = 'cityServlet?province=' + encodeURIComponent(province);
                fetch(url)
                    .then(response => response.json())
                    .then(cities => {
                        cities.forEach(city => {
                            const option = document.createElement('option');
                            option.value = city;
                            option.textContent = city;
                            citySelect.appendChild(option);
                        });
                    })
                    .catch(error => console.error('加载城市失败:', error));
            } else {
                // 禁用城市下拉框
                citySelect.disabled = true;
                citySelect.innerHTML = '<option value="">-- 请先选择省份 --</option>';
            }
        });
    </script>
</body>
</html>
