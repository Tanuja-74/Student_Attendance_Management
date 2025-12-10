

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;

/**
 * Servlet implementation class Admin_View_Attendance
 */
public class Admin_View_Attendance extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 PrintWriter out=resp.getWriter();
 		 
		    Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
	
		String Student_ID=req.getParameter("Student_ID"); 
		String Full_Name=req.getParameter("Full_Name");
		String Branch=req.getParameter("Branch");
		String Class=req.getParameter("Class");
		String Status=req.getParameter("Status");
		
		out.println(Student_ID);
		out.println(Full_Name);
		out.println(Branch);
		out.println(Class);
		out.println(Status);
	}

}
