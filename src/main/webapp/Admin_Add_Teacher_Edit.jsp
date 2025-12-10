<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Add Teacher Edit</title>
<link rel="stylesheet" type="text/css" href="css/Admin_Add_Teacher_Edit.css">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css.css">
<style type="text/css"><%@include file="css/Admin_Add_Teacher_Edit.css"%> </style>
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


<centre>
    <div class="container">
      <header> Teacher Registration Edit form</header>
      <form name="Admin_Add_Teacher_Edit" action="Admin_Add_Teacher_Edit" method="post" class="form">
        <div class="column">
         <div class="input-box">
          <label>Full Name</label>
          <input type="text" name="Full_Name" placeholder="Enter full name" value="<%= session.getAttribute("Full_Name") %>" />
         </div>
         
        <div class="input-box">
          <label>Email</label>
          <input type="text" name="Email" placeholder="Enter email address" value="<%= session.getAttribute("Email") %>"  />
        </div>
        </div>
              
        <div class="column">
          <div class="input-box">
            <label>Phone Number</label>
            <input type="number" name="Phone_No" placeholder="Enter phone number" value="<%= session.getAttribute("Phone_No") %>" />
          </div>
          
          <div class="input-box">
            <label>Birth Date</label>
            <input type="date" name="Birth_Date" placeholder="Enter birth date" value="<%= session.getAttribute("Birth_Date") %>"  />
          </div>
        </div>
        
        
         <div class="column">
         <div class="input-box">
          <label>Teacher Qualification</label>
          <input type="text" name="Qualification" placeholder="Enter Qualification" value="<%= session.getAttribute("Qualification") %>"  />
         </div>
         
       <div class="gender-box">
          <h3>Gender</h3>
          <div class="gender-option">
            <div class="gender" value="<%= session.getAttribute("gender") %>">
              <input type="radio" id="check-male" name="gender" checked />
              <label for="check-male">male</label>
            </div>
            <div class="gender">
              <input type="radio" id="check-female" name="gender" />
              <label for="check-female">Female</label>
            </div>
            
          </div>
        </div>
       </div> 
        
        <div class="input-box address">
          <label>Address</label>
          <input type="text" name="Address" placeholder="Enter street address" "value="<%= session.getAttribute("Address") %>" />          
          <div class="column">
            <div class="select-box">
              <select name="Distric" value="<%= session.getAttribute("Distric") %>">
                <option hidden>Distric</option>
                <option>Sangli</option>
                <option>satara</option>
                <option>pune</option>
                <option>Thane</option>
              </select>
            </div>
            
            <div class="select-box">
              <select name="City" value="<%= session.getAttribute("City") %>">
                <option hidden>City</option>
                <option>Sangli</option>
                <option>satara</option>
                <option>pune</option>
                <option>Thane</option>
              </select>
            </div>
            
          </div>
         </div>
      
          
          <div class="column">
            <div class="select-box">
              <select name="Branch" value="<%= session.getAttribute("Branch") %>">
                <option hidden>Branch</option>
                <option>B.sc IT</option>
                <option>B.sc cs</option>               
              </select>
            </div>
            <div class="select-box">
              <select name="Class" value="<%= session.getAttribute("Class") %>">
                <option hidden>Class</option>
                <option>I</option>
                <option>II</option>
                <option>III</option>
              </select>
            </div>
          </div>
          <div class="column">
         <div class="input-box">
          <label>Subject Name</label>
          <input type="text" name="Sub_Name" placeholder="Enter Subject name" value="<%= session.getAttribute("Sub_Name") %>" />
         </div>
         
        <div class="input-box">
          <label>Subject code</label>
          <input type="number" name="Sub_Code" placeholder="Enter Subject Code" value="<%= session.getAttribute("Sub_Code") %>" />
        </div>
        </div>
    
        <button type="submit" name="submit" value="Admin_Add_Teacher_Edit">EDIT</button>
      </form>
    
</div>
</centre>
</body>
</html>