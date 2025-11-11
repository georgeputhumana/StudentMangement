<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (request.getParameter("action") != null && request.getParameter("action").equals("logout")) {
        session.invalidate();
        response.sendRedirect("Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Student Dashboard</title>
  <style>
    /* Same styling as you had — trimmed for brevity */
    body {
      background-color: #f4f6f8;
      color: #333;
      padding: 40px;
      font-family: Arial, sans-serif;
    }

    h1 {
      text-align: center;
      margin-bottom: 30px;
      font-size: 32px;
      color: #2c3e50;
    }

    ul {
      list-style-type: none;
      background-color: #2c3e50;
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      border-radius: 8px;
    }

    li {
      position: relative;
    }

    li a, .dropbtn {
      display: block;
      color: white;
      padding: 14px 20px;
      text-decoration: none;
      font-weight: bold;
    }

    li a:hover, .dropdown:hover .dropbtn {
      background-color: #1abc9c;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      background-color: white;
      min-width: 180px;
      border-radius: 6px;
      top: 100%;
      left: 0;
      z-index: 1000;
    }

    .dropdown:hover .dropdown-content {
      display: block;
    }

    .dropdown-content a {
      color: #333;
      padding: 12px 16px;
      text-decoration: none;
      display: block;
    }

    .dropdown-content a:hover {
      background-color: #f1f1f1;
    }

    /* Feedback Modal */
    .modal {
      display: none;
      position: fixed;
      z-index: 999;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0,0,0,0.6);
    }

    .modal-content {
      background-color: #fff;
      margin: 10% auto;
      padding: 20px;
      border-radius: 10px;
      width: 400px;
      text-align: center;
    }

    .modal-content textarea {
      width: 100%;
      padding: 10px;
      resize: none;
      border-radius: 5px;
      border: 1px solid #ccc;
    }

    .modal-content button {
      padding: 10px 15px;
      margin: 5px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    .modal-content button:first-of-type {
      background-color: #2ecc71;
      color: white;
    }

    .modal-content button:last-of-type {
      background-color: #e74c3c;
      color: white;
    }

    .close {
      color: #aaa;
      float: right;
      font-size: 28px;
      cursor: pointer;
    }

    .close:hover {
      color: black;
    }
  </style>
</head>
<body>

<%
Boolean loginSuccess = (Boolean) session.getAttribute("loginSuccess");
if (Boolean.TRUE.equals(loginSuccess)) {
%>
<script>
  alert('Student login successful!');
</script>
<%
  session.removeAttribute("loginSuccess");
}
%>

<h1>Welcome to the Student Management System</h1>

<ul>
  <li><a href="#home">Home</a></li>
  <li><a href="#news">News</a></li>
  <li class="dropdown">
    <a href="#" class="dropbtn">Timetable</a>
    <div class="dropdown-content">
      <a href="ViewtimeTable">View Timetable</a>
    </div>
  </li>
  <li class="dropdown">
    <a href="#" class="dropbtn">Fees</a>
    <div class="dropdown-content">
      <a href="SpaidfessDetail">Paid Fees</a>
      <a href="Fees.jsp">New Fees Payment</a>
    </div>
  </li>
  <li><a href="#contact">Contact</a></li>
  <li><a href="#about">About</a></li>
  <li><a href="home.jsp?action=logout" onclick="return confirm('Are you sure?')">Log Out</a></li>
</ul>

<!-- Feedback Button -->
<div style="text-align:center; margin-top:30px;">
  <button onclick="openModal()" style="padding:10px 20px; font-size:16px; background-color:#3498db; color:white; border:none; border-radius:5px;">
    Give Feedback
  </button>
</div>

<!-- Feedback Modal -->
<div id="feedbackModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal()">&times;</span>
    <h2>Submit Your Feedback</h2>
    
    <form method="post" action="Feedback">
      <input type="hidden" name="userType" value="student" />
      <input type="hidden" name="username" value="<%= session.getAttribute("username") != null ? session.getAttribute("username") : "Anonymous" %>" />

      <textarea name="message" rows="5" placeholder="Write your feedback here..." required></textarea>
      <br><br>
      <button type="submit">Submit</button>
      <button type="button" onclick="closeModal()">Cancel</button>
    </form>
  </div>
</div>

<script>
  function openModal() {
    document.getElementById("feedbackModal").style.display = "block";
  }

  function closeModal() {
    document.getElementById("feedbackModal").style.display = "none";
  }
</script>


</body>
</html>
