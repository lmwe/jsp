package org.example.servlet;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.*;

public class CityServlet extends HttpServlet {
    
    private static final Map<String, List<String>> provinceCityMap = new HashMap<>();
    
    static {
        // 初始化省份和城市数据
        provinceCityMap.put("广东", Arrays.asList("广州", "深圳", "珠海", "东莞", "佛山"));
        provinceCityMap.put("浙江", Arrays.asList("杭州", "宁波", "温州", "嘉兴", "绍兴"));
        provinceCityMap.put("江苏", Arrays.asList("南京", "苏州", "无锡", "常州", "徐州"));
        provinceCityMap.put("山东", Arrays.asList("济南", "青岛", "烟台", "潍坊", "淄博"));
        provinceCityMap.put("四川", Arrays.asList("成都", "绵阳", "德阳", "南充", "宜宾"));
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String province = request.getParameter("province");
        response.setContentType("application/json;charset=UTF-8");
        
        ObjectMapper mapper = new ObjectMapper();
        
        if (province != null && !province.isEmpty()) {
            // 返回指定省份的城市列表
            List<String> cities = provinceCityMap.getOrDefault(province, Collections.emptyList());
            mapper.writeValue(response.getWriter(), cities);
        } else {
            // 返回所有省份列表
            Set<String> provinces = provinceCityMap.keySet();
            mapper.writeValue(response.getWriter(), provinces);
        }
    }
}
