

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
import java.text.SimpleDateFormat;
import java.util.Date;



public class Admin_Mark_Attendance1 extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		 PrintWriter out=resp.getWriter();
		 		 
		    Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
	
		String id=req.getParameter("id"); 
		String Full_Name=req.getParameter("Full_Name");
		String Branch=req.getParameter("Branch");
		String Class=req.getParameter("Class");
		String event=req.getParameter("submit");
		
		out.println(id);
		out.println(Full_Name);
		out.println(Branch);
		out.println(Class);
		out.println(event);
		
		Date date = new Date();
		SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
		String c_date = formatter.format(date);
		
		if(event.equals("Present"))
		{
			try
			{
				String sql="insert into admin_take_attendance1(Student_ID,Student_Name,Branch,Class,Status,Date)values('"+id+"','"+Full_Name+"','"+Branch+"','"+Class+"','Present','"+c_date+"')";
				String insert=db.Insert(sql);
				out.println(insert);
				
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('Student is Present');location='Admin_Mark_Attendance1.jsp';</script> ");
				
			}
		    catch(Exception ex)
		    {
			 out.println(ex.toString());
		    } 
		}
		
		if(event.equals("Absent"))
		{
			try
			{
				String sql="insert into admin_take_attendance1(Student_ID,Student_Name,Branch,Class,Status,Date)values('"+id+"','"+Full_Name+"','"+Branch+"','"+Class+"','Absent','"+c_date+"')";
				String insert=db.Insert(sql);
				out.println(insert);
				
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('Student is Absent ');location='Admin_Mark_Attendance1.jsp';</script> ");
				
			}
		    catch(Exception ex)
		    {
			 out.println(ex.toString());
		    }
		}
		

	}
}
