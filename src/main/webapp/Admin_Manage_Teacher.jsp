<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<%@page import="java.sql.*" %>
<title>Admin Manage Teacher</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Admin_Manage_Teacher.css"%> </style>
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
  <div class="container">
  
       <h1>Manage Teacher</h1>
          <table class="Table">
            <thead>
              <tr>
                <th> SR.No</th>
                <th>Branch</th>
                <th>class</th>
                <th>Teacher Name </th>
                <th>Qualification</th>
                <th>E-mail</th>
                <th>Action</th>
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
       <form name="Admin_Manage_Teacher" action="Admin_Manage_Teacher" method="post">
	   <input type="hidden" name="id" value="<%=rs.getString("id") %>">
	   <input type="hidden" name="Full_Name" value="<%=rs.getString("Full_Name") %>">
	   <input type="hidden" name="Email" value="<%=rs.getString("Email") %>">
	   <input type="hidden" name="Phone_No" value="<%=rs.getString("Phone_No") %>">
	   <input type="hidden" name="Qualification" value="<%=rs.getString("Qualification") %>">
	   <input type="hidden" name="gender" value="<%=rs.getString("gender") %>">
	   <input type="hidden" name="Address" value="<%=rs.getString("Address") %>">
	   <input type="hidden" name="Distric" value="<%=rs.getString("Distric") %>">
	   <input type="hidden" name="City" value="<%=rs.getString("City") %>">
	   <input type="hidden" name="Branch" value="<%=rs.getString("Branch") %>">
	   <input type="hidden" name="Class" value="<%=rs.getString("Class") %>">
	   <input type="hidden" name="Sub_Name" value="<%=rs.getString("Sub_Name") %>">
	   <input type="hidden" name="sub_Code" value="<%=rs.getString("sub_Code") %>">
              
              <tr >
                <td><%= rs.getString("id") %></td>
                <td><%= rs.getString("Branch") %></td>
                <td><%= rs.getString("Class") %></td>
                <td><%= rs.getString("Full_Name") %></td>
                <td><%= rs.getString("Qualification") %></td>
                <td><%= rs.getString("Email") %></td>
                <td>
                 <button type="submit" name="submit" value="Edit" class="b1">Edit</button>
                 <button type="submit" name="submit" value="Remove" class="b2">Remove</button>
                 
                </td>
              </tr> 
              
              <%} %>
              
            </tbody>
          </table>
       
   
  </div>
  </center>
</body>
</html>