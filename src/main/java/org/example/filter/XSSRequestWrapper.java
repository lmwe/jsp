package org.example.filter;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletRequestWrapper;
import org.example.util.XSSFilter;

/**
 * XSS 防护请求包装器
 * 对所有请求参数进行 XSS 清理
 */
public class XSSRequestWrapper extends HttpServletRequestWrapper {
    
    public XSSRequestWrapper(HttpServletRequest request) {
        super(request);
    }
    
    /**
     * 重写 getParameter 方法，对单个参数进行过滤
     */
    @Override
    public String getParameter(String name) {
        String value = super.getParameter(name);
        return XSSFilter.clean(value);
    }
    
    /**
     * 重写 getParameterValues 方法，对参数数组进行过滤
     */
    @Override
    public String[] getParameterValues(String name) {
        String[] values = super.getParameterValues(name);
        return XSSFilter.cleanArray(values);
    }
    
    /**
     * 重写 getHeader 方法，对请求头进行过滤
     */
    @Override
    public String getHeader(String name) {
        String value = super.getHeader(name);
        return XSSFilter.clean(value);
    }
}
