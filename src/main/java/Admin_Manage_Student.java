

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

/**
 * Servlet implementation class Admin_Manage_Student
 */
public class Admin_Manage_Student extends HttpServlet {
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
			String Full_Name=req.getParameter("Full_Name");
			String Email=req.getParameter("Email");
			String Father_Name=req.getParameter("Father_Name");
			String Mother_Name=req.getParameter("Mother_Name");
			String Phone_No=req.getParameter("Phone_No");
			String Birth_Date=req.getParameter("Birth_Date");
			String Cast=req.getParameter("Cast");
			String gender=req.getParameter("gender");
			String Address=req.getParameter("Address");
			String Distric=req.getParameter("Distric");
			String City=req.getParameter("City");
			String Branch=req.getParameter("Branch");
			String Class=req.getParameter("Class");
			String event=req.getParameter("submit");
			
			out.println(id);
			out.println(Full_Name);
			out.println(Email);
			out.println(Father_Name);
			out.println(Mother_Name);
			out.println(Phone_No);
			out.println(Birth_Date);
			out.println(Cast);
			out.println(gender);
			out.println(Address);
			out.println(Distric);
			out.println(City);
			out.println(Branch);
			out.println(Class);
			out.println(event);
			if(event.equals("Remove"))
			{
				
				try {
					String sql="delete from admin_add_student where id ='"+id+"'";
					String delete=db.delete(sql);
					out.println(delete);
					resp.setContentType("text/html");
				out.println(" <script type= \"text/javascript\"> alert(' is deleted'); location='Admin_Manage_Student.jsp'; </script>");
				}
				catch(Exception ex)
				{
					out.println(ex.toString());
				}
			}
			if(event.equals("Edit"))
			{
				session.setAttribute("id",id );
				session.setAttribute("Full_Name",Full_Name );
				session.setAttribute("Email",Email );
				session.setAttribute("Father_Name",Father_Name );
				session.setAttribute("Mother_Name",Mother_Name );
				session.setAttribute("Phone_No",Phone_No );
				session.setAttribute("Birth_Date",Birth_Date );
				session.setAttribute("Cast",Cast );
				session.setAttribute("gender",gender );
				session.setAttribute("Address",Address );
				session.setAttribute("Distric",Distric );
				session.setAttribute("City",City );
				session.setAttribute("Branch",Branch );
				session.setAttribute("Class",Class );
				
				
				
				
				resp.sendRedirect("Admin_Add_Student_Edit.jsp");
			}
	}

}
