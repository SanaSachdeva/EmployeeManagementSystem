package org.tk.dao;

import jakarta.persistence.EntityManager;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.tk.entity.Employee;
import org.tk.util.JPAUtil;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        EntityManager em = JPAUtil.getEntityManager();
        Employee emp = null;

        try {
            // Using try-catch to safely handle "NoResultException"
            emp = em.createQuery("SELECT e FROM Employee e WHERE e.email=:email AND e.password=:pass", Employee.class)
                    .setParameter("email", email)
                    .setParameter("pass", password)
                    .getSingleResult();
        } catch (Exception e) {
            e.printStackTrace(); // Log error for debugging
        } finally {
            em.close(); // Always close EntityManager
        }

        if (emp != null) {
            HttpSession session = req.getSession();
            session.setAttribute("employee", emp);
            res.sendRedirect("dashboard.jsp");
        } else {
            // Redirect with error message parameter
            res.sendRedirect("login.jsp?error=Invalid Credentials");
        }
    }
}