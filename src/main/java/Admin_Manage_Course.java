

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

/**
 * Servlet implementation class Admin_Manage_Course
 */
public class Admin_Manage_Course extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
		  HttpSession session=req.getSession();

		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String id =req.getParameter("id");
		String Course_Id=req.getParameter("Course_Id");
		String Course_Name=req.getParameter("Course_Name");
		String Class=req.getParameter("Class");
		String Course_Fee=req.getParameter("Course_Fee");
		String Course_Duration=req.getParameter("Course_Duration");
		String event=req.getParameter("submit");
		
		out.println(id);
		out.println(Course_Id);
		out.println(Course_Name);
		out.println(Class);
		out.println(Course_Fee);
		out.println(Course_Duration);
		out.println(event);
		
		if(event.equals("Remove"))
		{
			
			try {
				String sql="delete from admin_add_course where id ='"+id+"'";
				String delete=db.delete(sql);
				out.println(delete);
				resp.setContentType("text/html");
			out.println(" <script type= \"text/javascript\"> alert(' is deleted'); location='Admin_Manage_Course.jsp'; </script>");
			}
			catch(Exception ex)
			{
				out.println(ex.toString());
			}
		}
		if(event.equals("Edit"))
		{
			session.setAttribute("id",id );
			session.setAttribute("Course_Id",Course_Id );
			session.setAttribute("Course_Name",Course_Name );
			session.setAttribute("Class",Class );
			session.setAttribute("Course_Fee",Course_Fee );
			session.setAttribute("Course_Duration",Course_Duration );
			
			
			
			
			resp.sendRedirect("Admin_Add_Course_Edit.jsp");
		}
	}
       
}
