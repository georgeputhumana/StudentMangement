<%@page import="com.studentManagement.Usertype"%>
<%@page import="com.studentManagement.SqlLogin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
if(request.getMethod().equalsIgnoreCase("POST")){
    String ckUn = request.getParameter("username");
    int ckpass = Integer.parseInt(request.getParameter("password"));
   


    SqlLogin sc = new SqlLogin();

    Usertype ut= new Usertype();
    
    if(sc.ckLogin(ckUn, ckpass)){
    	 String userType = ut.userTypeString(ckUn);
        session.setAttribute("loginSuccess", true);
        session.setAttribute("utype", userType); 
        
        
        String username = request.getParameter("username");
        HttpSession session1 = request.getSession();
        session.setAttribute("username", username);

        
        System.out.println(userType);
        
        if(userType.equalsIgnoreCase("admin")){
        	response.sendRedirect("Ahome.jsp");
        }else if(userType.equalsIgnoreCase("teacher")){
        	response.sendRedirect("Thome.jsp");
        }else if(userType.equalsIgnoreCase("student")){
        	response.sendRedirect("Shome.jsp");
        }
        
       
        return;
        
      
        
        
        
    } else {
        response.sendRedirect("Login.jsp");
        return;
    }
    
    
    
    
    
    
}











%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
<title>Login Page here</title>
<style>
/* Reset default styles */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* Body styling */
body {
  background-color: #e0e0e0; /* Soft gray background */
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
}

/* Login container */
.login {
  background-color: #ffffff;
  padding: 50px;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
  width: 400px; /* Increased width */
  text-align: center;
}

/* Heading */
.login h1 {
  margin-bottom: 20px;
  color: #333;
  font-size: 28px;
}

/* Input fields */
.login input[type="text"],
.login input[type="password"] {
  width: 100%;
  padding: 12px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 6px;
  font-size: 16px;
}

/* Submit button */
.login input[type="submit"] {
  background: linear-gradient(to right, #6a11cb, #2575fc);
  color: white;
  border: none;
  padding: 12px;
  width: 100%;
  border-radius: 6px;
  cursor: pointer;
  font-weight: bold;
  font-size: 16px;
  transition: all 0.3s ease;
}

/* Hover and click effects */
.login input[type="submit"]:hover {
  background: linear-gradient(to right, #5b0ecc, #1f60e0);
  transform: scale(1.05);
  box-shadow: 0 0 10px rgba(37, 117, 252, 0.6);
}

.login input[type="submit"]:active {
  transform: scale(0.98);
  box-shadow: 0 0 5px rgba(37, 117, 252, 0.4);
}

/* Links */
.login a {
  display: block;
  margin: 8px 0;
  color: #2575fc;
  text-decoration: none;
  font-size: 14px;
  transition: color 0.2s ease;
}

.login a:hover {
  text-decoration: underline;
  color: #1a5edb;
}
</style>
</head>
<body>
<form method="post">
<div class="login">
<h1>LOGIN</h1>
<a href="home.jsp">HOME PAGE</a><br><br>
<input type="text" name="username" placeholder="USERNAME" required><br><br>
<input type="password" name="password" placeholder="PASSWORD" required><br><br>
<a href="">Forget password?</a>
<a href="SignUp.jsp">Sign Up</a><br><br>
<input type="submit" value="LOGIN" />
</div>






</form>
</body>
</html>