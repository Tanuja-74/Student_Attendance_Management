<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Generate Report</title>
<link rel="stylesheet" type="text/css" href="css/Admin_Generate_Reports.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style type="text/css"><%@include file="css/Admin_Generate_Reports.css"%> </style>
</head>
<body>
 <div class="navbar">
        <a href="Homepage.jsp">Home</a>
        <a href="Student_login.jsp">Login</a>
        <a href="Contactus.jsp">Contact</a>
        <a href="Aboutus.jsp">About</a>
        <a href="Admin_Generate_Report.jsp">Report</a>
  </div>
 <form name="view_report.jsp" action="view_report.jsp" method="post" >
    <div class="info">
      <h2 class="stroked-text"> Student Attendance Management System</h2>
    </div>
     <div class="img">
       <img src="images/report.webp" alt="Image 2" class="box1img" >
     </div>
     <header>
        <h1>Generate Report</h1>
    </header>
    <main>
        <div class="button-container">
            <button type="submit" name="submit" value="All_Course" class="b1">All Course</button>
            <button type="submit" name="submit" value="All_Student" class="b2">All Student</button>
            <button type="submit" name="submit" value="All_Subject" class="b3">All Subject</button>
            <button type="submit" name="submit" value="All_Teacher" class="b4">All Teacher</button>
            <button type="submit" name="submit" value="Signup" class="b6">signup</button>
            <button type="submit" name="submit" value="Take_Attendance" class="b7">view Attendace</button>
            
        </div>
        
         <header>
        <h1>ID Wise Generate Report</h1>
	    </header>
	    <main>
	        <div class="button-container">
        <input type="text" name="id" class="bt" placeholder="Enter ID">
        <br>
            <button type="submit" name="submit" value="Id_Signup" class="b6">signup</button>
            <button type="submit" name="submit" value="Id_Course" class="b1">ID Course</button>
            <button type="submit" name="submit" value="Id_Student" class="b2">ID Student</button>
            <button type="submit" name="submit" value="Id_Subject" class="b3">ID Subject</button>
            <button type="submit" name="submit" value="Id_Teacher" class="b4">ID Teacher</button>
            <button type="submit" name="submit" value="Id_Take_Attendance" class="b7">view Attendace</button>
            
        </div>
        
        
        </form>
</body>
</html>