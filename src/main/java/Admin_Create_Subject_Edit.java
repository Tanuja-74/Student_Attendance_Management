

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.Statement;

/**
 * Servlet implementation class Admin_Create_Subject_Edit
 */
public class Admin_Create_Subject_Edit extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String Course_Name=req.getParameter("Course_Name");
		String Class=req.getParameter("Class");
		String Subject_Name=req.getParameter("Subject_Name");
		String Subject_Code=req.getParameter("Subject_Code");
		String event=req.getParameter("submit");
		
		
		out.println(Course_Name);
		out.println(Class);
		out.println(Subject_Name);
		out.println(Subject_Code);
		out.println(event);
		
		if(event.equals("Admin_Create_Subject"))
		{
			if(Course_Name.equals("")||Class.equals("")||Subject_Name.equals("")||Subject_Code.equals(""))
			{
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Admin_Create_Subject_Edit.java';</script>");			
			}
			else
			{
				try 
				{
					String sql="insert into admin_create_subject(Course_Name,Class,Subject_Name,Subject_Code)values('"+Course_Name+"','"+Class+"','"+Subject_Name+"','"+Subject_Code+"')";
					String insert=db.Insert(sql);
					out.println(insert);
					
					resp.setContentType("text/html");
					out.println("<script type=\"text/javascript\"> alert('Added Subject Successfully');location='Admin_Manage_Subject.jsp';</script>");
					
					
					
				}
				catch(Exception ex)
				{
					out.println(ex.toString());
					
				}
			}
			
		}
	}
}
