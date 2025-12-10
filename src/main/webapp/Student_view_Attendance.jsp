
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<%@page import="java.sql.*" %>
<link rel="stylesheet" type="text/css" href="css/Student_view_Attendance.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Student_view_Attendance.css"%> </style>
<title>Student view Attendance</title>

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
<form action="Student_View_Attedance" method="post"> 
    <div class="form-container">
        <h2>Student ID</h2>
        <form>
            <input type="text" name="studentId" placeholder="Enter Student ID" required>
            <input type="submit" value="Submit" name="submit">
        </form>
    </div>

   <div class="container">
        <header>
            <h1>View Attendance</h1>
        </header>

        <section class="attendance-section">
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th> Date </th>
                        <th>Student Name</th>
                        <th>Branch</th>
                        <th>class</th>
                        <th>Status</th>
                    </tr>
                </thead>
                
               
               <%
       		Connection cn = null;
       		Statement st = null;
       		 
       		Class.forName("com.mysql.jdbc.Driver");
       		cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Student_Attendance_Management","root","root");
       		String sql ="select * from admin_take_attendance1 where Student_ID='"+session.getAttribute("studentId")+"'";
       		st=cn.createStatement();
            ResultSet rs=st.executeQuery(sql);

            
            while(rs.next())
            {
       
       
       %>
          <tbody>
                    <tr>
                        <td><%= rs.getString("Student_ID") %></td>
                        <td><%= rs.getString("Date") %></td>
                        <td><%= rs.getString("Student_Name") %></td>
                        <td><%= rs.getString("Branch") %></td>
                        <td><%= rs.getString("Class") %></td>
                        <td class="present" ><%= rs.getString("Status") %></td>
                        
                    </tr>
                    
             <%} %>  
                    
                </tbody>
            </table>
        </section>
    </div>

</form>  
</body>
</html>