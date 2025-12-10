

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
 * Servlet implementation class Admin_Add_Course
 */
public class Admin_Add_Course extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String Course_Id=req.getParameter("Course_Id");
		String Course_Name=req.getParameter("Course_Name");
		String Class=req.getParameter("Class");
		String Course_Fee=req.getParameter("Course_Fee");
		String Course_Duration=req.getParameter("Course_Duration");
		String event=req.getParameter("submit");
		
		out.println(Course_Id);
		out.println(Course_Name);
		out.println(Class);
		out.println(Course_Fee);
		out.println(Course_Duration);
		out.println(event);
		
		if(event.equals("Admin_Add_Course"))
		{
			if(Course_Id.equals("")||Course_Name.equals("")||Class.equals("")||Course_Fee.equals("")||Course_Duration.equals(""))
			{
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Admin_Add_Course.jsp';</script>");			
			}
			else
			{
				try 
				{
					String sql="insert into Admin_Add_Course(Course_Id,Course_Name,Class,Course_Fee,Course_Duration)values('"+Course_Id+"','"+Course_Name+"','"+Class+"','"+Course_Fee+"','"+Course_Duration+"')";
					String insert=db.Insert(sql);
					out.println(insert);
					
					resp.setContentType("text/html");
					out.println("<script type=\"text/javascript\"> alert('Course Added Successfully');location='Admin_Manage_Course.jsp';</script> ");
					
					
					
				}
				catch(Exception ex)
				{
					out.println(ex.toString());
					
				}
			}
			
		}
	}
}
