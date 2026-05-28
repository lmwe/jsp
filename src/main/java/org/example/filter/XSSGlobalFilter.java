package org.example.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;

import java.io.IOException;

/**
 * 全局 XSS 过滤过滤器
 * 拦截所有请求，对参数进行 XSS 清理
 */
public class XSSGlobalFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 初始化逻辑
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        
        // 使用自定义的请求包装器，自动过滤所有参数
        XSSRequestWrapper xssRequest = new XSSRequestWrapper(httpRequest);
        
        // 继续过滤链
        chain.doFilter(xssRequest, response);
    }
    
    @Override
    public void destroy() {
        // 销毁逻辑
    }
}
