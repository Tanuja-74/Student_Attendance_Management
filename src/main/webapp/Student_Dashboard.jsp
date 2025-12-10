<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student_Dashboard</title>
<link rel="stylesheet" type="text/css" href="css/Student_Dashboard.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.min.css">
<style type="text/css"><%@include file="css/Student_Dashboard.css" %></style>
</head>
<body>
      <div class="navbar">
       <div class="profile">
	        <a href="Student_profile_page.jsp"> <img src="images/p2.jpg" alt="emp"></a>
	      </div>
	      <h1>Student Attendance Management</h1>
	      
	  </div>

      <div class="sidenav">
        <a href="#"><i class ="margin-left">Dashboard</i><i class="fa fa-home home"></i></a>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Student "><i class ="margin-left">Student <i class="fa fa-users  depart "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          
          <a href="Student_profile_page.jsp">Student Profile</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Course"><i class ="margin-left">Course<i class="fa fa-book   emp "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Student_List_Course.jsp">List of Course</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Subject"><i class ="margin-left">Subject<i class="fa fa-pencil-square tsk "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Student_List_Subject.jsp">List of Subject</a>
          
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Teacher"><i class ="margin-left">Teacher<i class="fa fa-address-card-o  tsk2 "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Student_List_Teacher.jsp">List of Teacher</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Task Status"><i class ="margin-left">Attendance<i class="fa fa-tasks tskst"></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Student_view_Attendance.jsp">View Attendance</a>
        </div>
        <br>
        
        <br>
        <a href="#"><i class ="margin-left">Log Out<i class="fa fa-sign-out leaver"></i></i></a>
      </div>
      
      
    
    
   <div class="box1">
   <div class="user">
        <i class="fa fa-book icons2"></i> 
        <a class="p1" href="#"><p class="p1">Course <br>2</p></a>
      </div>
   </div>
   <div class="box2">
    <div class="department">
        <i class="fa fa-pencil-square icons1"></i> 
        <a class="p2" href="#"><p class="p2">Subject<br>12</p></a>
      </div>
   </div>
   <div class="box3">
    <div class="leave"> 
         <i class="fa fa-address-card-o icons"></i> 
         <a class="p2" href="#"><p class="p3">Teacher<br>12</p></a>
      </div>
   </div>
   <br>
   <div class="box4">
     <p class="p4">Student Pie Diagram</p>
     <p class="p5">Month</p>
      <div class="chart-container">
     
        <div class="pie-chart">
            <div class="slice_boys"></div>
            <div class="slice_girls"></div>
        </div>
        <div class="legend">
            <span class="boys">Present</span>
            <span class="girls">Absent</span>
        </div>
    </div>
     
   </div>

   <script>
        var dropdown = document.getElementsByClassName("dropdown-btn");
        var i;
    
        for (i = 0; i < dropdown.length; i++) {
          dropdown[i].addEventListener("click", function() {
            this.classList.toggle("active");
            var dropdownContent = this.nextElementSibling;
            if (dropdownContent.style.display === "block") {
              dropdownContent.style.display = "none";
            } else {
              dropdownContent.style.display = "block";
            }
          });
        }
      </script>


   

   

  
  
</body>
</html>