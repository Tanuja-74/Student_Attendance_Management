<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<%@page import="java.sql.*" %>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Student_List_Teacher.css"%> </style>
<title>List of Teacher</title>
</head>
<body>
<nav>
        <ul>
            <li>
                <a href="#"><i class="fas fa-user-graduate"></i> Student</a>
                <div class="dropdown">
                    <a href="Admin_Add_Student.jsp">Add Student</a>
                    <a href="Student_profile_page.jsp">Profile Student</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-book"></i> Course</a>
                <div class="dropdown">
                    <a href="Student_List_Course.jsp">List Course</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-book-reader"></i> Subject</a>
                <div class="dropdown">
             
                    <a href="Student_List_Subject.jsp">List Subject</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-chalkboard-teacher"></i> Teacher</a>
                <div class="dropdown">
                    <a href="Student_List_Teacher.jsp">List Teacher</a>
                </div>
            </li>
            <li>
                <a href="#"><i class="fas fa-calendar-check"></i> Attendance</a>
                <div class="dropdown">
                   
                    <a href="Student_view_Attendance.jsp">View Attendance</a>
                </div>
            </li>
        </ul>
        <a href="Log_out.jsp" class="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </nav>
<center>
 <div class="container">
  
        <h2>List of a Teacher</h2>
          <table class="Table">
            <thead>
              <tr>
                <th> SR.No</th>
                <th>Course Name</th>
                <th>Class</th>
                <th>Teacher Name</th>
                <th>Subject</th>
                
              </tr>
           </thead>
             
              <%
       		Connection cn = null;
       		Statement st = null;
       		 
       		Class.forName("com.mysql.jdbc.Driver");
       	  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Student_Attendance_Management","root","root");
       		String sql ="select * from admin_add_teacher";
       		st=cn.createStatement();
            ResultSet rs=st.executeQuery(sql);
            
            while(rs.next())
            {
       
       
       %>
              
              <tr >
                <td><%= rs.getString("id")%></td>
                <td><%= rs.getString("Branch")%> </td>
                <td><%= rs.getString("Class")%> </td>
                <td><%= rs.getString("Full_Name")%> </td>
                <td><%= rs.getString("Sub_Name")%> </td>                
              </tr>
               
               <%} %>
               
            </table>
           </div>
           
</center>    
</body>
</html>