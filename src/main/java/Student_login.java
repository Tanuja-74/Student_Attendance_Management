	

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;





 


public class Student_login extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	 
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out= resp.getWriter();
		HttpSession session = req.getSession();
		Database db = new Database();
		 String result= db.Connectdb();
		 out.println(result);
		 
		
		String username=req.getParameter("username");
		String password=req.getParameter("password");
		String Role = req.getParameter("Role");
		
		String event=req.getParameter("submit");
		
		
		out.println(username);
		out.println(password);
		out.println(event);
		
		if(event.equals("login")) 
		{
			if(username.equals("")|| password.equals("")|| event.equals("")) 
			{
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Student_login.jsp';</script> ");				
			}
			else 
			{
				try
				{
					Connection cn =null;
					Statement st =null;
					Class.forName("com.mysql.jdbc.Driver");
					cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Student_Attendance_Management","root","root");
					String sql="select * from signup where  username='"+username+"'&& password ='"+password+"' && Role = '"+Role+"'  ";
					st=cn.createStatement();
					ResultSet rs= st.executeQuery(sql);
					
					if(rs.next())	
					{
						session.setAttribute("id", rs.getString("id"));
						session.setAttribute("Email", rs.getString("Email"));
						 
						
						if(Role.equals("Student"))
						{
							resp.setContentType("text/html");
							out.println("<script type=\"text/javascript\"> alert('Login Success'); location='Student_Dashboard.jsp'; </script>");		
							
						
						}else if(Role.equals("Admin"))
						{
							resp.setContentType("text/html");
							out.println("<script type=\"text/javascript\"> alert('Login Success'); location='Admin_Dashboard.jsp'; </script>");		
						}
						else if(Role.equals("Teacher"))
						{
							resp.setContentType("text/html");
							out.println("<script type=\"text/javascript\"> alert('Login Success'); location='Teacher_Dashboard.jsp'; </script>");		
						}
						 
					}
					else
					{ 
						out.println("Login Failed");
						resp.setContentType("text/html");
						out.println("<script type=\"text/javascript\"> alert('Login Success'); location='Student_login.jsp'; </script>");					
					}
					
				}
				catch(Exception ex)
				{
					out.println(ex.toString());
					
				}
				
				
				
			}
		}
		
		
		
		
	}
}