package com.studentManagement;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ViewFees extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        PrintWriter out = res.getWriter();
        res.setContentType("text/html");

        out.println("<html><head><title>Paid Fees List</title>");
        out.println("<style>");
        out.println("body {");
        out.println("  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;");
        out.println("  background-color: #f4f6f8;");
        out.println("  padding: 40px;");
        out.println("  color: #333;");
        out.println("}");

        out.println("h2 {");
        out.println("  text-align: center;");
        out.println("  margin-bottom: 30px;");
        out.println("  font-size: 28px;");
        out.println("  color: #2c3e50;");
        out.println("}");

        out.println("table {");
        out.println("  width: 100%;");
        out.println("  max-width: 900px;");
        out.println("  margin: 0 auto;");
        out.println("  border-collapse: collapse;");
        out.println("  background-color: #fff;");
        out.println("  box-shadow: 0 4px 12px rgba(0,0,0,0.1);");
        out.println("  border-radius: 8px;");
        out.println("  overflow: hidden;");
        out.println("}");

        out.println("th, td {");
        out.println("  padding: 12px 16px;");
        out.println("  text-align: left;");
        out.println("  border-bottom: 1px solid #ddd;");
        out.println("}");

        out.println("th {");
        out.println("  background-color: #2c3e50;");
        out.println("  color: white;");
        out.println("  font-weight: bold;");
        out.println("}");

        out.println("tr:hover {");
        out.println("  background-color: #f1f1f1;");
        out.println("}");

        out.println("a {");
        out.println("  display: block;");
        out.println("  text-align: center;");
        out.println("  margin-top: 20px;");
        out.println("  color: #3498db;");
        out.println("  text-decoration: none;");
        out.println("  font-weight: bold;");
        out.println("}");

        out.println("a:hover {");
        out.println("  text-decoration: underline;");
        out.println("}");
        out.println("</style></head><body>");

        out.println("<h2>Paid Fees List</h2>");
        out.println("<table>");
        out.println("<tr><th>Username</th><th>Course</th><th>Semester</th><th>Amount</th></tr>");

        try (Connection con = DBCon.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT * FROM fee")) {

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
        out.println("<a href='Ahome.jsp'>Return to Home</a>");
        out.println("</body></html>");
    }
}
