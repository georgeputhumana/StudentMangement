<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Student Management System</title>
  <style>
    /* Reset and base styles */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background-color: #f4f4f4;
      color: #333;
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 40px;
    }

    h1 {
      font-size: 36px;
      margin-bottom: 20px;
      color: #2c3e50;
    }

    .nav {
      background-color: #2c3e50;
      width: 100%;
      max-width: 800px;
      border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
      margin-bottom: 40px;
    }

    .nav ul {
      list-style-type: none;
      display: flex;
      justify-content: space-around;
      padding: 14px 0;
    }

    .nav ul li a {
      color: #ecf0f1;
      text-decoration: none;
      font-weight: bold;
      padding: 10px 20px;
      transition: background-color 0.3s ease;
    }

    .nav ul li a:hover,
    .nav ul li a.active {
      background-color: #34495e;
      border-radius: 4px;
    }

    .content {
      max-width: 800px;
      background-color: #ffffff;
      padding: 30px;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      text-align: center;
    }

    .content a.button {
      display: inline-block;
      margin-top: 20px;
      padding: 12px 24px;
      background-color: #3498db;
      color: white;
      text-decoration: none;
      border-radius: 6px;
      font-weight: bold;
      transition: background-color 0.3s ease;
    }

    .content a.button:hover {
      background-color: #2980b9;
    }
  </style>
</head>
<body>

<%
Boolean loginSuccess = (Boolean) session.getAttribute("loginSuccess");
if (Boolean.TRUE.equals(loginSuccess)) {
%>
<script>
  alert('Login successful!');
</script>
<%
  session.removeAttribute("loginSuccess");
}
%>

<h1>Student Management System</h1>

<div class="nav">
  <ul>
    <li><a class="active" href="#home">Home</a></li>
    <li><a href="#news">News</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#about">About</a></li>
  </ul>
</div>

<div class="content">
  <p>Welcome to the Student Management System. This portal allows students, teachers, and administrators to manage academic records, schedules, and communication efficiently.</p>
  <a href="Login.jsp" class="button">Login to Your Account</a>
</div>

</body>
</html>
