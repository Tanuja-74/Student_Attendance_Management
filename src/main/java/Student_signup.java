

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.Statement;


public class Student_signup extends HttpServlet {
	Connection cn =null;
	Statement st=null;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	 PrintWriter out=resp.getWriter();
	 
	 Database db=new Database();
	 String result= db.Connectdb();
	 out.println(result);
	 
	 
	 String Role = req.getParameter("Role");
	 String Username =req.getParameter("Username");
	 String First_Name =req.getParameter("First_Name");
	 String Last_Name =req.getParameter("Last_Name");
	 String Email =req.getParameter("E_mail");
	 String Password =req.getParameter("Password");
	 String con_Pass = req.getParameter("Confirm_password");
	 String event=req.getParameter("submit");
	 
	 out.println(Username);
	 out.println(First_Name);
	 out.println(Last_Name);
	 out.println(Email);
	 out.println(Password);
	 out.println(con_Pass);
	 out.println(event);
	 
	 
	 if(event.equals("signup"))
	 {
		if( Role.equals("")|| Username.equals("") || First_Name.equals("")|| Last_Name.equals("")|| Email.equals("")|| Password.equals("")|| con_Pass.equals(""))
		{
			resp.setContentType("text/html");
			out.println("<script type=\"text/javascript\"> alert('some value is Empty'); location='Student_signup.jsp';</script> ");
		}
		else
		{
			try 
			{
				String sql="insert into signup (Role, Username, First_Name,Last_Name,Email,Password,con_Pass)values('"+Role+"','"+Username+"','"+First_Name+"' ,'"+Last_Name+"' ,'"+Email+"' ,'"+Password+"' ,'"+con_Pass+"')";
				String insert=db.Insert(sql);
		  		out.println(insert);	 
		  		resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('Signup Success');location='Student_login.jsp';</script> ");
		  		
			}	
			catch(Exception ex)
			{
				out.println(ex.toString());
			}
		}
	 }
	 
		
	 
	 
		
	}

	
}
