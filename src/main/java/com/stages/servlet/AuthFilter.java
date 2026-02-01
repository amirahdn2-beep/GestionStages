package com.stages.servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;
@WebFilter({"/etudiant/*", "/admin/*", "/insfp/*"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);
        String requestURI = httpRequest.getRequestURI();

        // Not logged in - redirect to login
        if (!isLoggedIn) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }

        String role = (String) session.getAttribute("role");

        // Check if user is accessing the correct area for their role
        if (requestURI.contains("/admin/") && !"admin".equals(role)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/unauthorized");
            return;
        }

        if (requestURI.contains("/etudiant/") && !"etudiant".equals(role)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/unauthorized");
            return;
        }

        if (requestURI.contains("/insfp/") && !"insfp".equals(role)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/unauthorized");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) {}

    @Override
    public void destroy() {}
}