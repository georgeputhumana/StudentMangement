package com.studentManagement;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/Timetablet")
public class Timetable extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String[] days = request.getParameterValues("day_of_week");
        String[] p1 = request.getParameterValues("period_1[]");
        String[] p2 = request.getParameterValues("period_2[]");
        String[] p3 = request.getParameterValues("period_3[]");
        String[] p4 = request.getParameterValues("period_4[]");
        String[] p5 = request.getParameterValues("period_5[]");
        String[] p6 = request.getParameterValues("period_6[]");

        SqlLogin dao = new SqlLogin();
        dao.setTimeTable(username, days, p1, p2, p3, p4, p5, p6);

        request.getSession().setAttribute("message", "Timetable saved successfully!");
        response.sendRedirect("timetable.jsp");
    }
}
