package com.stages.servlet;

import com.stages.dao.CandidatureDAO;
import com.stages.model.Candidature;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/insfp/candidatures")
public class InsfpCandidaturesServlet extends HttpServlet {
    
    private CandidatureDAO candidatureDAO = new CandidatureDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Candidature> candidatures = candidatureDAO.getAllCandidatures();
        request.setAttribute("candidatures", candidatures);
        
        // Try this path instead
        request.getRequestDispatcher("/WEB-INF/views/insfp/dashboard.jsp").forward(request, response);
    }
}
