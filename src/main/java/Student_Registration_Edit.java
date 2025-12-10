

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.Statement;


public class Student_Registration_Edit extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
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
		
		if(event.equals("Student_Registration_Edit"))
		{
			if(Full_Name.equals("")|| Email.equals("")|| Father_Name.equals("")|| Mother_Name.equals("")|| Phone_No.equals("")|| Birth_Date.equals("")|| Cast.equals("")|| gender.equals("")|| Address.equals("")|| Distric.equals("")|| City.equals("")|| Branch.equals("")|| Class.equals(""))
			{
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Student_Registration_Edit.jsp';</script> ");
				
			}
			else
			{
				try
				{
					String sql="insert into Student_Registration_Edit (Full_Name, Email, Father_Name, Mother_Name, Phone_No, Birth_Date, Cast, gender, Address, Distric, City, Branch, Class)values('"+Full_Name+"', '"+ Email+"', '"+Father_Name+"', '"+Mother_Name+"', '"+Phone_No+"', '"+Birth_Date+"', '"+Cast+"', '"+gender+"', '"+Address+"', '"+Distric+"', '"+City+"', '"+Branch+"', '"+Class+"')";
					String insert=db.Insert(sql);
					out.println(insert);
					
					resp.setContentType("text/html");
					out.println("<script type=\"text/javascript\"> alert('Student Edit Registration form Successfully');location='Student_profile_page.jsp';</script> ");
					
					
				}
				catch(Exception ex)
				{
					 out.println(ex.toString());
					
				}
			}
			
		}
		
		
	}
	
	
	}


