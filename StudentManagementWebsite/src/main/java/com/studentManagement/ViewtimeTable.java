package com.studentManagement;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewtimeTableAlt")
public class ViewtimeTable extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        out.println("<html><head><title>All Users Timetables</title>");
        out.println("<style>");
        out.println("table { width: 100%; border-collapse: collapse; margin-bottom: 30px; }");
        out.println("th, td { border: 1px solid black; padding: 8px; text-align: left; }");
        out.println("th { background-color: #f2f2f2; }");
        out.println("</style></head><body>");

        out.println("<h2>All Timetables</h2>");

        String sql = "SELECT username, day_of_week, period_1, period_2, period_3, period_4, period_5, period_6 " +
                     "FROM timetable ORDER BY username, FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday')";

        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            String currentUser = null;

            while (rs.next()) {
                String username = rs.getString("username");
                
                if (!username.equals(currentUser)) {
                    if (currentUser != null) {
                        out.println("</table><br>");
                    }
                    currentUser = username;
                    out.println("<h3>User: " + username + "</h3>");
                    out.println("<table>");
                    out.println("<tr><th>Day</th><th>Period 1</th><th>Period 2</th><th>Period 3</th><th>Period 4</th><th>Period 5</th><th>Period 6</th></tr>");
                }

                out.println("<tr>");
                out.println("<td>" + rs.getString("day_of_week") + "</td>");
                out.println("<td>" + safe(rs.getString("period_1")) + "</td>");
                out.println("<td>" + safe(rs.getString("period_2")) + "</td>");
                out.println("<td>" + safe(rs.getString("period_3")) + "</td>");
                out.println("<td>" + safe(rs.getString("period_4")) + "</td>");
                out.println("<td>" + safe(rs.getString("period_5")) + "</td>");
                out.println("<td>" + safe(rs.getString("period_6")) + "</td>");
                out.println("</tr>");
            }

            if (currentUser != null) {
                out.println("</table>");
            } else {
                out.println("<p>No timetable data found.</p>");
            }

        } catch (SQLException e) {
            out.println("<p>Error retrieving timetable data</p>");
            e.printStackTrace(out);
        }

        out.println("<br><a href='home.jsp'>Back to Home</a>");
        out.println("</body></html>");
    }

    private String safe(String value) {
        return value == null ? "" : value;
    }
}
