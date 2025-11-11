<%@ page import="com.studentManagement.DBCon" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>View Feedback</title>
  <style>
    body { font-family: Arial; background: #f4f4f4; padding: 20px; }
    table { width: 100%; border-collapse: collapse; background: white; }
    th, td { padding: 12px; border: 1px solid #ccc; text-align: left; }
    th { background-color: #333; color: white; }
  </style>
</head>
<body>
  <h2>Student & Teacher Feedback</h2>
  <table>
    <tr>
      <th>User Type</th>
      <th>Username</th>
      <th>Message</th>
      <th>Submitted At</th>
    </tr>

<%
Connection con = null;
Statement stmt = null;
ResultSet rs = null;

try {
    con = DBCon.getConnection(); 
    stmt = con.createStatement();
    rs = stmt.executeQuery("SELECT * FROM feedback ORDER BY submitted_at DESC");

    while (rs.next()) {
%>
    <tr>
      <td><%= rs.getString("user_type") %></td>
      <td><%= rs.getString("username") %></td>
      <td><%= rs.getString("message") %></td>
      <td><%= rs.getTimestamp("submitted_at") %></td>
    </tr>
<%
    }
} catch (Exception e) {
%>
    <tr><td colspan="4">Error loading feedback: <%= e.getMessage() %></td></tr>
<%
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (stmt != null) try { stmt.close(); } catch (Exception e) {}
    if (con != null) try { con.close(); } catch (Exception e) {}
}
%>

  </table>
</body>
</html>
