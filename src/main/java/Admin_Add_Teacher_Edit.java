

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
 * Servlet implementation class Admin_Add_Teacher_Edit
 */
public class Admin_Add_Teacher_Edit extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		
		Database db= new Database();
		String result=db.Connectdb();
		out.println(result);
		
		
		String Full_Name=req.getParameter("Full_Name");
		String Email=req.getParameter("Email");
		String Phone_No=req.getParameter("Phone_No");
		String Birth_Date=req.getParameter("Birth_Date");
		String Qualification= req.getParameter("Qualification");
		String gender=req.getParameter("gender");
		String Address=req.getParameter("Address");		
		String Distric=req.getParameter("Distric");
		String City=req.getParameter("City");
		String Branch=req.getParameter("Branch");
		String Class=req.getParameter("Class");
		String Sub_Name=req.getParameter("Sub_Name");
		String sub_Code=req.getParameter("Sub_Code");
		String event=req.getParameter("submit");
		
		out.println(Full_Name);
		out.println(Email);
		out.println(Phone_No);
		out.println(Qualification);
		out.println(gender);
		out.println(Address);
		out.println(Distric);
		out.println(City);
		out.println(Branch);
		out.println(Class);
		out.println(Sub_Name);
		out.println(sub_Code);
		out.println(event);
	
		if(event.equals("Admin_Add_Teacher_Edit"))
		{
			
			if(Full_Name.equals("")|| Email.equals("")|| Phone_No.equals("")|| Qualification.equals("")|| gender.equals("")|| Address.equals("")|| Distric.equals("")|| City.equals("")|| Branch.equals("")|| Class.equals("")|| Sub_Name.equals("")|| sub_Code.equals(""))
			{
				out.println("hiiis");
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Admin_Add_Teacher_Edit.jsp';</script> ");						
			}
			else
			{
				try
				{
					String sql="insert into Admin_Add_Teacher_Edit(Full_Name, Email, Phone_No, Qualification, gender, Address, Distric, City, Branch, Class, Sub_Name, sub_Code)values('"+Full_Name+"', '"+ Email+"', '"+Phone_No+"', '"+Qualification+"', '"+gender+"', '"+Address+"', '"+Distric+"', '"+City+"', '"+Branch+"', '"+Class+"', '"+Sub_Name+"', '"+sub_Code+"')";
					String insert=db.Insert(sql);
					out.println(insert);
					
					resp.setContentType("text/html");
					out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Admin_Manage_Teacher.jsp';</script> ");
					

				}
				catch(Exception ex)	
				{
				  out.println(ex.toString());					
				}				
			}
		}

		
		
	
		
	}
}
