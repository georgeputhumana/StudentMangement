<%@page import="com.studentManagement.SqlLogin"%>
<%@page import="com.studentManagement.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String message = "";

    if (request.getMethod().equalsIgnoreCase("POST")) {
        try {
            Student s = new Student();

            String um = request.getParameter("username");
            String cm = request.getParameter("course");
            String sm = request.getParameter("semester");
            int am = Integer.parseInt(request.getParameter("amount"));

            s.setUsername(um);
            s.setCourse(cm);
            s.setSemester(sm);
            s.setAmount(am);

            SqlLogin sc = new SqlLogin();
            sc.FeesStudent(s);

            message = "Fees submitted successfully!";
        } catch (NumberFormatException e) {
            message = "Invalid amount. Please enter a valid number.";
        } catch (Exception e) {
            message = "An error occurred. Please try again.";
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fees Details</title>
</head>
<body>

<h2>Enter Fees Details</h2>

<% if (!message.isEmpty()) { %>
    <p style="color: green;"><%= message %></p>
<% } %>

<form method="post">
    USERNAME: <input type="text" name="username" required><br><br>
    COURSE: <input type="text" name="course" required><br><br>
    SEMESTER: <input type="text" name="semester" required><br><br>
    AMOUNT: <input type="number" name="amount" required><br><br>
    
    <input type="submit" value="SUBMIT">
</form>
<a href="SpaidfessDetail">Paid Fees</a>
<a href='Shome.jsp'>Home</a>
</body>
</html>
