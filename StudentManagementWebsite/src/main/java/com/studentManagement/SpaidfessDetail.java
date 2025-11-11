package com.studentManagement;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class SpaidfessDetail extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

      
        HttpSession session1 = req.getSession(false);
        if (session1 == null || session1.getAttribute("username") == null) {
            out.println("<p style='color:red;'>Please log in to view this page.</p>");
            out.println("<a href='Login.jsp'>Login</a>");
            return;
        }

        String usernameParam = (String) session1.getAttribute("username");

        out.println("<html><head><title>Paid Fees List</title>");
        out.println("<style>");
        out.println("table { width:100%; border-collapse: collapse; }");
        out.println("th, td { border: 1px solid black; text-align: left; padding: 8px; }");
        out.println("th { background-color: #f2f2f2; }");
        out.println("</style></head><body>");

        out.println("<h2>Paid Fees List for: " + usernameParam + "</h2>");
        out.println("<table>");
        out.println("<tr><th>Username</th><th>Course</th><th>Semester</th><th>Amount</th></tr>");

        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM fee WHERE username = ?")) {

            ps.setString(1, usernameParam);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String username = rs.getString("username");
                String course = rs.getString("course");
                String semester = rs.getString("semester");
                int amount = rs.getInt("amount");

                out.println("<tr>");
                out.println("<td>" + username + "</td>");
                out.println("<td>" + course + "</td>");
                out.println("<td>" + semester + "</td>");
                out.println("<td>" + amount + "</td>");
                out.println("</tr>");
            }

        } catch (SQLException e) {
            out.println("<tr><td colspan='4'>Error retrieving data</td></tr>");
            e.printStackTrace(out);
        }

        out.println("</table>");
        out.println("<br><a href='Fees.jsp'>For New payment</a>");
        
        out.println("</body></html>");
    }
}
