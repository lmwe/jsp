package org.example.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * 登录验证过滤器 - 防止未授权访问
 */
public class AuthFilter implements Filter {

    // 不需要拦截的路径
    private static final String[] EXCLUDED_PATHS = {
            "/login.jsp",
            "/loginServlet",
            "/captchaServlet",
            "/index.jsp",
            "/dropdown.jsp",
            "/dropdown_ajax.jsp",
            "/css/",
            "/js/",
            "/images/"
    };

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 初始化逻辑
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();

        // 获取相对路径
        String path = uri.substring(contextPath.length());

        // 检查是否是排除的路径
        boolean isExcluded = false;
        for (String excluded : EXCLUDED_PATHS) {
            if (path.startsWith(excluded)) {
                isExcluded = true;
                break;
            }
        }

        // 如果是排除的路径，直接放行
        if (isExcluded) {
            chain.doFilter(request, response);
            return;
        }

        // 检查用户是否已登录
        if (session != null && session.getAttribute("user") != null) {
            // 用户已登录，放行
            chain.doFilter(request, response);
        } else {
            // 用户未登录，重定向到登录页面
            httpResponse.sendRedirect(contextPath + "/login.jsp");
        }
    }

    @Override
    public void destroy() {
        // 销毁逻辑
    }
}
