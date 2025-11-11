<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if ("logout".equals(request.getParameter("action"))) {
        session.invalidate();
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Teacher Home Page</title>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Roboto', sans-serif;
      margin: 0;
      padding: 0;
      background: url('images/WebsitepicOFhomepage.jpeg') no-repeat center center fixed;
      background-size: cover;
      color: #fff;
    }

    header {
      background-color: rgba(0, 0, 0, 0.7);
      padding: 20px;
      text-align: center;
    }

    header h1 {
      margin: 0;
      font-size: 2.5em;
      color: #f0f0f0;
    }

    nav {
      background-color: #222;
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
    }

    nav ul {
      list-style: none;
      padding: 0;
      margin: 0;
      display: flex;
    }

    nav li {
      position: relative;
    }

    nav a {
      display: block;
      padding: 15px 20px;
      color: white;
      text-decoration: none;
      transition: background 0.3s;
    }

    nav a:hover {
      background-color: #e74c3c;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      background-color: #fff;
      min-width: 180px;
      box-shadow: 0 8px 16px rgba(0,0,0,0.3);
      z-index: 1;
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

    .dropdown:hover .dropdown-content {
      display: block;
    }

    .logout {
      margin-left: auto;
    }

    /* Feedback Modal Styles */
    .modal {
      display: none;
      position: fixed;
      z-index: 999;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      overflow: auto;
      background-color: rgba(0,0,0,0.6);
    }

    .modal-content {
      background-color: #fefefe;
      margin: 10% auto;
      padding: 20px;
      border-radius: 10px;
      width: 400px;
      text-align: center;
      box-shadow: 0 5px 15px rgba(0,0,0,0.3);
      color: #333;
    }

    .modal-content h2 {
      margin-top: 0;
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
      font-weight: bold;
      cursor: pointer;
    }

    .close:hover {
      color: black;
    }
  </style>
</head>
<body>

  <header>
    <h1>Welcome to the Teacher Portal</h1>
  </header>

  <% Boolean loginSuccess = (Boolean) session.getAttribute("loginSuccess");
     if (Boolean.TRUE.equals(loginSuccess)) { %>
    <script>
        alert('Teacher login successful!');
    </script>
  <% session.removeAttribute("loginSuccess"); } %>

  <nav>
    <ul>
      <li><a href="#home">Home</a></li>
      <li><a href="#news">News</a></li>
      <li class="dropdown">
        <a href="javascript:void(0)">Timetable</a>
        <div class="dropdown-content">
          <a href="timetable.jsp">Set Timetable</a>
          <a href="ViewtimeTable">View Timetable</a>
        </div>
      </li>
      <li><a href="#contact">Contact</a></li>
      <li><a href="#about">About</a></li>
      <li class="logout"><a href="home.jsp?action=logout" onclick="return confirm('Are you sure you want to log out?')">Log Out</a></li>
    </ul>
  </nav>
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
