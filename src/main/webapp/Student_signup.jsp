<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sign_up</title>
<link rel="stylesheet" type="text/css" href="css/Student_Signup.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.min.css">
<script type="text/javascript" src="js/validation.js"></script>
<style type="text/css"><%@include file="css/Student_Signup.css"%> </style>
<title>Sign_up page</title>
</head>

<body>
<div class="navbar">
        <a href="Homepage.jsp">Home</a>
        <a href="Student_login.jsp">Login</a>
        <a href="Contactus.jsp">Contact</a>
        <a href="Aboutus.jsp">About</a>
    </div>
 <form name="Student_signup" action="Student_signup" method="post">
  <centre>
   <div class="signup_div">
       <h2>Sign_up</h2> 
       <label>Select your Role </label><br>
        <input type="radio" value="Admin" name="Role"> Admin
		<input type="radio" value="Student" name="Role"> Student
		<input type="radio" value="Teacher" name="Role"> Teacher
		<br>
		<br>
		<input type="text"  name="Username" class="textbox" placeholder="Username" onkeypress="return isString(event)"> <i class="fa fa-minus"></i>
			<br> <br>
		<input type="text"  name="First_Name" class="textbox" placeholder="first_Name" onkeypress="return isString(event)"> <i class="fa fa-minus"></i>
			<br> <br>
		<input type="text"  name="Last_Name" class="textbox" placeholder="Last_Name" onkeypress="return isString(event)"><i class="fa fa-minus"></i> 
			<br> <br>
		<input type="E-mail" name="E_mail" class="textbox" placeholder="E_mail"><i class="fa fa-envelope"></i>

 			<br> <br>
		<input type="password"  name="Password" class="textbox" placeholder="password"> <i class="fa fa-lock"></i>
			<br> <br>
		<input type="Password" name="Confirm_password" class="textbox" placeholder=" Confirm password"><i class="fa fa-lock"></i>
 			<br> <br>

		<button type="submit"  name="submit" value="signup" class="button">Sign_up</button> <br><br>
	</div>
 </form>	
</centre>
</body>
</html>