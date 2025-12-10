0<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<%@page import="java.sql.*" %>
<title>Student Profile page</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Student_Profile_Page.css"%> </style>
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

    <div class="container">
    
                  
                <%
       		Connection cn = null;
       		Statement st = null;
       		 
       		Class.forName("com.mysql.jdbc.Driver");
       	  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Student_Attendance_Management","root","root");
       		String sql ="select * from admin_add_student where Email = '"+session.getAttribute("Email")+"' ";
       		st=cn.createStatement();
            ResultSet rs=st.executeQuery(sql);
            
            while(rs.next())
            {
       
       
       %>
    
        <div class="profile">
            <img src="images/pexel1.jpg" alt="Student Photo" class="profile-img">
            <h1 class="name"><%= rs.getString("Full_Name") %></h1>
            <p class="bio">A passionate student pursuing computer science with an interest in web development and open-source projects.</p>
            <div class="info">
                <p><strong>Student Id:</strong> <%= rs.getString("id") %></p>
                <p><strong>Branch:</strong><%= rs.getString("Branch") %></p>
                <p><strong>class:</strong><%= rs.getString("Class") %> </p>
                <p><strong>Email:</strong><%=rs.getString("Email") %></p>
            </div>           
        </div>
        
        <%} %>
    </div>  

</body>
</html>