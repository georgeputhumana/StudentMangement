<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentManagement.SqlLogin" %>

<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String[] days = request.getParameterValues("day_of_week");
        String[] p1 = request.getParameterValues("period_1[]");
        String[] p2 = request.getParameterValues("period_2[]");
        String[] p3 = request.getParameterValues("period_3[]");
        String[] p4 = request.getParameterValues("period_4[]");
        String[] p5 = request.getParameterValues("period_5[]");
        String[] p6 = request.getParameterValues("period_6[]");

        SqlLogin dao = new SqlLogin();
        dao.setTimeTable(username, days, p1, p2, p3, p4, p5, p6);

        request.setAttribute("message", "Timetable updated successfully!");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Timetable</title>
    <style>
    <head>
  <title>Edit Timetable</title>
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f4f6f8;
      padding: 40px;
      color: #333;
    }

    h2 {
      text-align: center;
      margin-bottom: 30px;
      font-size: 28px;
      color: #2c3e50;
    }

    table {
      width: 100%;
      max-width: 900px;
      margin: 0 auto 30px;
      border-collapse: collapse;
      background-color: #fff;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      border-radius: 8px;
      overflow: hidden;
    }

    th, td {
      padding: 12px 16px;
      text-align: center;
      border-bottom: 1px solid #ddd;
    }

    th {
      background-color: #2c3e50;
      color: white;
      font-weight: bold;
    }

    tr:hover {
      background-color: #f1f1f1;
    }

    input[type="text"] {
      width: 100%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 4px;
      font-size: 14px;
    }

    input[type="submit"] {
      display: block;
      margin: 0 auto;
      padding: 12px 24px;
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
      background-color: #2980b9;
    }

    a {
      display: block;
      text-align: center;
      margin-top: 20px;
      color: #3498db;
      text-decoration: none;
      font-weight: bold;
    }

    a:hover {
      text-decoration: underline;
    }

    p {
      text-align: center;
      font-size: 16px;
      margin-bottom: 20px;
    }
  </style>

</head>
<body>
<h2>Edit Timetable</h2>

<% if (request.getAttribute("message") != null) { %>
    <p style="color: green;"><%= request.getAttribute("message") %></p>
<% } %>

<form method="post">
    <table border="1">
        <tr>
            <th>Day</th>
            <th>Period 1</th>
            <th>Period 2</th>
            <th>Period 3</th>
            <th>Period 4</th>
            <th>Period 5</th>
            <th>Period 6</th>
        </tr>
        <%
            String[] weekdays = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday"};
            for (String day : weekdays) {
        %>
        <tr>
            <td><%= day %><input type="hidden" name="day_of_week" value="<%= day %>" /></td>
            <td><input type="text" name="period_1[]" /></td>
            <td><input type="text" name="period_2[]" /></td>
            <td><input type="text" name="period_3[]" /></td>
            <td><input type="text" name="period_4[]" /></td>
            <td><input type="text" name="period_5[]" /></td>
            <td><input type="text" name="period_6[]" /></td>
        </tr>
        <% } %>
    </table>
    <input type="submit" value="Update Timetable" />
    
</form>
	<a href="ViewtimeTable">VIEW TIMETABLE</a>
</body>
</html>
