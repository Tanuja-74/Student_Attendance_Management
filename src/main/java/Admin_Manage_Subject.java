

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.Statement;


public class Admin_Manage_Subject extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		
        HttpSession session=req.getSession();
        
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String id=req.getParameter("id");
		String Course_Name=req.getParameter("Course_Name");
		String Class=req.getParameter("Class");
		String Subject_Name=req.getParameter("Subject_Name");
		String Subject_Code=req.getParameter("Subject_Code");
		String event=req.getParameter("submit");
		
		out.println(id);
		out.println(Course_Name);
		out.println(Class);
		out.println(Subject_Name);
		out.println(Subject_Code);
		out.println(event);
	
	if(event.equals("Remove"))
	{
		
		try {
			String sql=" delete from admin_create_subject where Admin_Create_Subject_id ='"+id+"'";
			String delete=db.delete(sql);
			out.println(delete);
			resp.setContentType("text/html");
		    out.println(" <script type= \"text/javascript\"> alert('Subject is deleted'); location='Admin_Manage_Subject.jsp'; </script>");
		}
		catch(Exception ex)
		{
			out.println(ex.toString());
		}
	}
	if(event.equals("Edit"))
	{
		session.setAttribute("id",id );
		session.setAttribute("Course_Name",Course_Name );
		session.setAttribute("Class",Class );
		session.setAttribute("Subject_Name",Subject_Name );
		session.setAttribute("Subject_Code",Subject_Code );
		
		
		
		
		resp.sendRedirect("Admin_Create_Subject_Edit.jsp");
	}

	}
}

