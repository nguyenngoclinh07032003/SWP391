package com.fpt.servlet;

import com.fpt.data.SubjectData;
import com.fpt.model.Subject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/prerequisite")
public class PreRequisiteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String code    = req.getParameter("code");
        boolean searched = (code != null && !code.trim().isEmpty());

        if (searched) {
            List<Subject> corollary = SubjectData.getCorollarySubjects(code.trim());
            req.setAttribute("corollary", corollary);
        }

        req.setAttribute("code",     code != null ? code.toUpperCase().trim() : "");
        req.setAttribute("searched", searched);
        req.getRequestDispatcher("/prerequisite.jsp").forward(req, res);
    }
}
