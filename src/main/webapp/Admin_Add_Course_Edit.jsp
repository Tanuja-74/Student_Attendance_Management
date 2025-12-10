<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<style type="text/css"><%@include file="css/Admin_Add_Course_Edit.css"%> </style>
<title>Admin Add Course Edit  </title>
</head>
<body>
   <nav>
        <ul>
            <li>
                <a href="#"><i class="fas fa-user-graduate"></i> Student</a>
                <div class="dropdown">
                    <a href="#">Add Student</a>
                    <a href="#">Manage Student</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-book"></i> Course</a>
                <div class="dropdown">
                    <a href="#">Add Course</a>
                    <a href="#">Manage Course</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-book-reader"></i> Subject</a>
                <div class="dropdown">
                    <a href="#">Add Subject</a>
                    <a href="#">Manage Subject</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-chalkboard-teacher"></i> Teacher</a>
                <div class="dropdown">
                    <a href="#">Add Teacher</a>
                    <a href="#">Manage Teacher</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-calendar-check"></i> Attendance</a>
                <div class="dropdown">
                    <a href="#">Mark Attendance</a>
                    <a href="#">View Attendance</a>
                    <a href="#">Report Attendance</a>
                </div>
            </li>
        </ul>
        <a href="#" class="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </nav>

  
<center>
<form name="Admin_Add_Course" action="Admin_Add_Course" method="post" class="form">
    <div class="container">
      <header>ADD COURSE</header>
     
          <input type="number" name="Course_Id" class="textbox" placeholder="Enter Cource ID" value="<%= session.getAttribute("Course_Id") %>" /> <br>
          
    
          <input type="text" name="Course_Name" class="textbox" placeholder="Enter Cource Name" value="<%= session.getAttribute("Course_Name") %>" /> <br>
          
       <div class="select-box">  
         <select name="Class" value="<%= session.getAttribute("Class") %>">
                <option hidden>Class</option>
                <option>I</option>
                <option>II</option>
                <option>III</option>
         </select>
       </div>
       
      
          <input type="number" name="Course_Fee" class="textbox" placeholder="Enter Cource fee" value="<%= session.getAttribute("Course_Fee") %>" /> <br>
          
       <div class="select-box">   
        <select name="Course_Duration" value="<%= session.getAttribute("Course_Duration") %>">
                <option hidden>Course Duration</option>
                <option>1 Year</option>
                <option>2 Year</option>
                <option>3 Year</option>
         </select>
       </div>
       
       <div class="column">
            <button type="submit"  name="submit" value="Admin_Add_Course" class="button"> UPDATE</button>
        </div>
             
    </div> 
</form>     
</center>
</body>
</html>