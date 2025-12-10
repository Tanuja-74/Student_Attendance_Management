<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<%@page import="java.sql.*" %>
<title>View Week Attendance</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Admin_View_Attendance1.css"%> </style>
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

   
  <div class="container11">
  
       <h1>View Attendance</h1>
          <table class="Table">
            <thead>
              <tr>
                <th> SR.No</th>
                <th> Date</th>
                <th>Student Name</th>
                <th>Branch</th>   
                <th>Class</th> 
                <th>Status</th> 	
              </tr>
           </thead>
            <%
       		Connection cn = null;
       		Statement st = null;
       		
       		
       		
       		Class.forName("com.mysql.jdbc.Driver");
       	  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Student_Attendance_Management","root","root");
       	String sql ="select * from admin_take_attendance1 where date between '"+session.getAttribute("startdate")+"' and '"+session.getAttribute("enddate")+"'";
       		st=cn.createStatement();
            ResultSet rs=st.executeQuery(sql);
            
            while(rs.next())
            {
       
       
        %>
       <form name="Admin_View_Attendance1" action="Admin_View_Attendance1" method="post">
	   <input type="hidden" name="id" value="<%=rs.getString("id") %>">
	   <input type="hidden" name="Student_Name" value="<%=rs.getString("Student_Name") %>">
	   <input type="hidden" name="Branch" value="<%=rs.getString("Branch") %>">
	   <input type="hidden" name="Class" value="<%=rs.getString("Class") %>">
	   <input type="hidden" name="Status" value="<%=rs.getString("Status") %>">
	   
           <tr>
          
           <td><%= rs.getString("id") %></td>
           <td><%= rs.getString("Date") %></td>
           <td><%= rs.getString("Student_Name") %> </td>
           <td><%= rs.getString("Branch") %></td>
           <td><%= rs.getString("Class") %></td>
           <td><%= rs.getString("Status") %></td>
           
           </tr>
           <%} %>
           </table>
           
           
           
           
           
           
           
     </div>
</center>           
           
</body>
</html>