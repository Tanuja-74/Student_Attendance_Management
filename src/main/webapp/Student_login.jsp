<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="ISO-8859-1">
	<title>Student_Login</title>
	<link rel="stylesheet" type="text/css" href="css/Student_login.css">
	<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
	<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.css">
	<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.min.css">
	<script type = "text/javascript" src="js/validation.js"></script>
	<style type="text/css"> <%@include file="css/Student_login.css" %> </style>
	<title>Student Attendance Management System</title>
</head>

<body>
<div class="navbar">
        <a href="Homepage.jsp">Home</a>
        <a href="Student_login.jsp">Login</a>
        <a href="Contactus.jsp">Contact</a>
        <a href="Aboutus.jsp">About</a>
    </div>
<center>
  <form name="Student_login" action="Student_login" method="post">
   
		 <div class="Login_div">
			 <h2> Login </h2>  <br>
			 
			 <label>Select Your Role</label> <br>
			 
			 <input type="radio" value="Admin" name="Role"> Admin
			 
			 <input type="radio" value="Student" name="Role"> Student
			 
			 <input type="radio" value="Teacher" name="Role"> Teacher
			 
			 <input type="text" name="username" class="textbox" placeholder="username" onkeypress="return isString(event)"> <i class="fa fa-user"></i>
			 
			  <br> <br>
			 
			 <input type="password" name="password" class="textbox" placeholder="password"> <i class="fa fa-lock"></i>
			 
			 <br>  <br>
			 
			 <button type="submit"  name="submit" value="login" class="button"> Login</button> <br>  <br>
			 
			 <label class="label_link">Don't have an account ?<a href="Student_signup.jsp">Sign_Up</a></label>
			 </div>
			 
		 </div>
	 </centre>
 </form>
 </center>
</body>
</html>