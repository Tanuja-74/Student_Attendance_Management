<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Admin_Create_Subject_Edit.css"%> </style>
<title>Admin Create Subject Edit</title>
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
<form name="Admin_Create_Subject" action="Admin_Create_Subject" method="post" class="form">
    <div class="container">
      <header>ADD SUBJECT</header>
                   
          <input type="text" name="Course_Name" class="textbox" placeholder="Enter Course Name" value="<%= session.getAttribute("Course_Name") %>" /> <br>
          
       <div class="select-box">  
         <select name="Class" value="<%= session.getAttribute("Class") %>">
                <option hidden>Class</option>
                <option>I</option>
                <option>II</option>
                <option>III</option>
         </select>
       </div>
            
          <input type="text" name="Subject_Name" class="textbox" placeholder="Enter Subject Name" value="<%= session.getAttribute("Subject_Name") %>"  /> <br>
          
           <input type="number" name="Subject_Code" class="textbox" placeholder="Enter Subject code" value="<%= session.getAttribute("Subject_Code") %>"  /> <br><br>
                
       <div class="column">
            <button type="submit"  name="submit" value="Admin_Create_Subject" class="button"> UPDATE</button>
        </div>
             
    </div> 
</form>     
</center>
</body>
</html>