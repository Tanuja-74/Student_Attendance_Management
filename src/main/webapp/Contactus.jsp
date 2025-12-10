<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<link rel="stylesheet" type="text/css" href="css/Contactus.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.min.css">
<style type="text/css"><%@include file="css/Contactus.css"%> </style>

<title>Contact Us</title>
</head>
<body>
 <div class="navbar">
        <a href="Homepage.jsp">Home</a>
        <a href="Student_login.jsp">Login</a>
        <a href="Contactus.jsp">Contact</a>
        <a href="Aboutus.jsp">About</a>
        <a href="Admin_Generate_Report.jsp">Report</a>
  </div>
  

  <div class="tel">
	       <i class="fa fa-phone-square phn" aria-hidden="true"></i>
	       <h3><b>Contact Number</b></h3>
	       <b>+91 2342 -221778</b>
	       <br>

	       <p class="dd"></p>
       </div>
       
       <div class="mail">
	       <i class="fa fa-envelope env" aria-hidden="true"></i>
	       <h3 class="ad1">Email</h3>
	       <p class="add"><a href=" complaints@eci.gov.in">Kbpislampur@gmail.com</a></p>
       </div>
       
       <div class="location">
	       <i class="fa fa-map-marker loc" aria-hidden="true"></i>
	        <h3 class="ad">Location</h3>
			<p class="add">Bahe Road, Urun -islampur, Tal.walwa, Dist. Sangli, Maharashtra, India 415409</p>
       </div>
       
        <div class="Social_Media">
			<h3 class="flw"> Follow Us On</h3>
			<div>
			<p class="so">
			<a href="#" target="_blank">
			<i class="fa fa-instagram" aria-hidden="true"></i></a>
			<a href="#" target="_blank">
			<i class="fa fa-facebook-square" aria-hidden="true"></i></a>
			<a href="#" target="_blank">
			<i class="fa fa-twitter-square" aria-hidden="true"></i></a>
			</p>
			</div>
       </div>
       
     
       <div class="contactus">
        <h2><b><center>Contact Us</center></b></h2>
           <form name="Contact_us" action="Contact_us" method="post" >
                <label for="name">Name:</label>
                <input type="text" id="name" name="Name" placeholder="Enter Your Name">
                <label for="email">Email:</label>
                <input type="email" id="email" name="Email" placeholder="Enter a valid email address">
                <label for="message">Message:</label>
                <textarea id="message" name="Message"></textarea>
                <label for="phone">Phone:</label>
                <input type="text" id="phone" name="phone" placeholder="Enter Mobile Number">
                <button type="submit" name="submit" value="submit"><b>SUBMIT</b></button>
            </form>
       </div>
       <br>
      <div class="footer">
        <b>2025 Student Attendance Management System</b>
    </div>

</body>
</html>