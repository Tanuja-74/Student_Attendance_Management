<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<link rel="stylesheet" type="text/css" href="css/Admin_Add_Course.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Admin_Add_Course.css"%> </style>
<title>Add Course</title>
</head>
<body>

<nav>
        <ul>
            <li>
                <a href="#"><i class="fas fa-user-graduate"></i> Student</a>
                <div class="dropdown">
                    <a href="Admin_Add_Student.jsp">Add Student</a>
                    <a href="Admin_Manage_Student.jsp">Manage Student</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-book"></i> Course</a>
                <div class="dropdown">
                    <a href="Admin_Add_Course.jsp">Add Course</a>
                    <a href="Admin_Manage_Course.jsp">Manage Course</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-book-reader"></i> Subject</a>
                <div class="dropdown">
                    <a href="Admin_Create_Subject.jsp">Add Subject</a>
                    <a href="Admin_Manage_Subject.jsp">Manage Subject</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-chalkboard-teacher"></i> Teacher</a>
                <div class="dropdown">
                    <a href="Admin_Add_Teacher.jsp">Add Teacher</a>
                    <a href="Admin_Manage_Teacher.jsp">Manage Teacher</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-calendar-check"></i> Attendance</a>
                <div class="dropdown">
                    <a href="Admin_Mark_Attendance.jsp">Mark Attendance</a>
                    <a href="View_Attendance0.jsp">View Attendance</a>
                </div>
            </li>
        </ul>
        <a href="#" class="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </nav>


<center>
<form name="Admin_Add_Course" action="Admin_Add_Course" method="post" class="form">
    <div class="container">
      <header>ADD COURSE</header>
     
          <input type="number" name="Course_Id" class="textbox" placeholder="Enter Cource ID"  /> <br>
          
    
          <input type="text" name="Course_Name" class="textbox" placeholder="Enter Cource Name" /> <br>
          
       <div class="select-box">  
         <select name="Class">
                <option hidden>Class</option>
                <option>I</option>
                <option>II</option>
                <option>III</option>
         </select>
       </div>
       
      
          <input type="number" name="Course_Fee" class="textbox" placeholder="Enter Cource fee"  /> <br>
          
       <div class="select-box">   
        <select name="Course_Duration">
                <option hidden>Course Duration</option>
                <option>1 Year</option>
                <option>2 Year</option>
                <option>3 Year</option>
         </select>
       </div>
       
       <div class="column">
         <button type="submit"  name="submit" value="Admin_Add_Course" class="button">Submit</button>
            
        </div>
             
    </div> 
</form>     
</center>
</body>
</html>