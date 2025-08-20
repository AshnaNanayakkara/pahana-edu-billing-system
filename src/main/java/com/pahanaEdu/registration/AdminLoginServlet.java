package com.pahanaEdu.registration;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        adminLogin loginValidator = new adminLogin();
        String adminName = loginValidator.validateAdmin(email, password);

        if (adminName != null) {
            HttpSession session = request.getSession();
            session.setAttribute("adminName", adminName);
            session.setAttribute("adminEmail", email);
            response.sendRedirect("adminHome.jsp");
        } else {
            request.setAttribute("error", "Invalid email or password!");
            RequestDispatcher rd = request.getRequestDispatcher("adminlogin.jsp");
            rd.forward(request, response);
        }
    }
}
