<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    <%@ page import="java.sql.*" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
<link rel="stylesheet" type="text/css" href="css/Admin_Dashboard.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.css">
<link rel="stylesheet" type="text/css" href="css/fa/css/font-awesome.min.css">
<style type="text/css"><%@include file="css/Admin_Dashboard.css" %></style>

<%

	long male=0;
    long female=0;
	long total =0;
	
	Connection cn =null;
	Statement st =null;
	Class.forName("com.mysql.jdbc.Driver");
	cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Student_Attendance_Management","root","root");
	String sql="select * from admin_add_student";
	st=cn.createStatement();
	ResultSet rs= st.executeQuery(sql);
	
	while(rs.next())
	{
		if(("Male").equals(rs.getString("gender").toString()))
		{
			male++;
			total++;
		}
		else if(("Female").equals(rs.getString("gender").toString()))
		{
			 female++;	
			 total++;
		} 
		 
	}
	
	long per_male = (male*100)/total;
	long per_female = (female*100)/total;

%>


<style type="text/css">

	.pie-chart {
    position: relative;
    width: 250px;
    height: 250px;
    border-radius: 50%;
    background: conic-gradient(
        #3498db 0% <%=per_male%>%,
        #e74c3c <%=per_female%>% 100%
    );
}

</style>

</head>
<body>

  <div class="navbar">
   	  <div class="profile">
	        <img src="images/p2.jpg" alt="emp">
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
          <a href="Admin_Add_Student.jsp">Add Student</a>
          <a href="Admin_Manage_Student.jsp">Manage Student</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Course"><i class ="margin-left">Course<i class="fa fa-book   emp "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Admin_Add_Course.jsp">Add Course</a>
          <a href="Admin_Manage_Course.jsp">Manage Course</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Subject"><i class ="margin-left">Subject<i class="fa fa-pencil-square tsk "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Admin_Create_Subject.jsp">Add Subject</a>
          <a href="Admin_Manage_Subject.jsp">Manage Subject</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Teacher"><i class ="margin-left">Teacher<i class="fa fa-address-card-o  tsk2 "></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Admin_Add_Teacher.jsp">Add Teacher</a>
          <a href="Admin_Manage_Teacher.jsp">Manage Teacher</a>
        </div>
        <br>
        <button class="dropdown-btn" type="submit" name="submit" value="Task Status"><i class ="margin-left">Attendance<i class="fa fa-tasks tskst"></i></i>
          <i class="arrow"></i>
        </button>
        <div class="container">
          <a href="Admin_Mark_Attendance.jsp">Mark Attendance</a>
          <a href="View_Attendance0.jsp">View Attendance</a>
        </div>
        <br>
        <a href="list_contactus.jsp"> Contact_us</a>
         <br>
        <a href="Log_out.jsp"><i class ="margin-left">Log Out<i class="fa fa-sign-out leaver"></i></i></a>
     
      </div>
      
      
    
    
   <div class="box1">
   <div class="user">
        <i class="fa fa-book icons2"></i> 
        <a class="p1" href="Admin_Manage_Course.jsp"><p class="p1">Course <br>2</p></a>
      </div>
   </div>
   <div class="box2">
    <div class="department">
        <i class="fa fa-pencil-square icons1"></i> 
        <a class="p2" href="Admin_Manage_Subject.jsp"><p class="p2">Subject<br>12</p></a>
      </div>
   </div>
   <div class="box3">
    <div class="leave"> 
         <i class="fa fa-address-card-o icons"></i> 
         <a class="p2" href="Admin_Manage_Teacher.jsp"><p class="p3">Teacher<br>12</p></a>
      </div>
   </div>
   <br>
   
   
   <div class="box4">
     <p class="p4">Student Pie Diagram</p>
      <div class="chart-container">
        <div class="pie-chart">
            <div class="slice_boys"></div>
            <div class="slice_girls"></div>
        </div>
        <div class="legend">
            <span class="boys">Boys</span>
            <span class="girls">Girls</span>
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