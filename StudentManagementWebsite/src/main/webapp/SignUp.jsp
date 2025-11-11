<%@page import="com.studentManagement.SqlLogin"%>
<%@page import="com.studentManagement.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if(request.getMethod().equalsIgnoreCase("POST")){
        Student s = new Student();
        String nm = request.getParameter("name"); 
        String um = request.getParameter("username");
        String ut = request.getParameter("usertype");
        int ps = Integer.parseInt(request.getParameter("password"));
        
        s.setName(nm);
        s.setUsername(um);
        s.setPassword(ps);
        s.setUsertype(ut);
        
        SqlLogin sc = new SqlLogin();
        sc.RegisterStudent(s);
        
        response.sendRedirect("Login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Registration</title>
  <style>
    /* Reset and base styles */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background-color: #f0f2f5;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    form {
      background-color: #ffffff;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      width: 400px;
    }

    h1 {
      text-align: center;
      margin-bottom: 30px;
      color: #2c3e50;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: bold;
      color: #333;
    }

    input[type="text"],
    input[type="password"],
    select {
      width: 100%;
      padding: 10px;
      margin-bottom: 20px;
      border: 1px solid #ccc;
      border-radius: 6px;
      font-size: 16px;
    }

    input[type="submit"] {
      width: 100%;
      padding: 12px;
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

    .note {
      font-size: 14px;
      color: #888;
      text-align: center;
      margin-top: 10px;
    }
  </style>
</head>
<body>

<form method="post">
  <h1>Registration</h1>

  <label for="name">Name</label>
  <input type="text" name="name" id="name" required>

  <label for="username">Username</label>
  <input type="text" name="username" id="username" required>

  <label for="password">Password</label>
  <input type="password" name="password" id="password" required>

  <label for="usertype">User Type</label>
  <select name="usertype" id="usertype">
    <option value="student">Student</option>
    <option value="teacher">Teacher</option>
    <option value="admin">Admin</option>
  </select>

  <input type="submit" value="Submit">

  <div class="note">Already registered? <a href="Login.jsp">Login here</a></div>
</form>

</body>
</html>
