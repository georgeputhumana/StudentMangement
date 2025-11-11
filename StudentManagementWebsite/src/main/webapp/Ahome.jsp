<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
	if(request.getParameter("action") != null && request.getParameter("action").equals("logout")){
    session.invalidate();
    response.sendRedirect("Login.jsp");
    return;
}
%>
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Home</title>
<style>
ul {
  list-style-type: none;
  margin: 0;
  padding: 0;
  overflow: visible;
  background-color: #333;
}

li {
  display: inline-block;
  position: relative;
}

li a, .dropbtn {
  display: inline-block;
  color: white;
  text-align: center;
  padding: 14px 16px;
  text-decoration: none;
}

li a:hover, .dropdown:hover .dropbtn {
  background-color: red;
}

.dropdown-content {
  display: none;
  position: absolute;
  background-color: white;
  min-width: 160px;
  box-shadow: 0 8px 16px rgba(0,0,0,0.2);
  z-index: 100000;
}

.dropdown:hover .dropdown-content {
  display: block;
}

.dropdown-content a {
  color: black;
  padding: 12px 16px;
  text-decoration: none;
  display: block;
  text-align: left;
}

.dropdown-content a:hover {
  background-color: #f1f1f1;
}
</style>
</head>
<body>

<h1>Admin Home page</h1>

<%
Boolean loginSuccess = (Boolean) session.getAttribute("loginSuccess");
if (Boolean.TRUE.equals(loginSuccess)) {
%>
<script>
    alert('admin Login successful!');
</script>
<%
    session.removeAttribute("loginSuccess");
}
%>

<ul>
  <li><a class="active" href="#home">Home</a></li>
  <li><a href="#news">News</a></li>

  
  <li class="dropdown">
    <a href="#" class="dropbtn">TIMETABLE</a>
    <div class="dropdown-content">
      <a href="timetable.jsp">SET TIMETABLE</a>
      <a href="ViewtimeTable">VIEW TIMETABLE</a>
    </div>
  </li>

  \
  <li class="dropdown">
    <a href="#" class="dropbtn">FEES</a>
    <div class="dropdown-content">
      <a href="ViewFees">Paid Fees detail</a>
      <a href="#">Unpaid Fees detail</a>
    </div>
  </li>

  <li><a href="#contact">Contact</a></li>
  <li><a href="#about">About</a></li>
  <li><a href="ViewFeedback.jsp">View Feedback</a></li>
  
  <li><a href="home.jsp?action=logout" onclick="return confirm('Are you sure?')">LOG OUT</a></li>
</ul>



</body>
</html>