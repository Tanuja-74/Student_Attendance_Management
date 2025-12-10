

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;


public class Contact_us extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String Name =req.getParameter("Name");
		String Email =req.getParameter("Email");
		String Message =req.getParameter("Message");
		String phone =req.getParameter("phone");
		String event=req.getParameter("submit");
		
		out.println(Name);
		out.println(Email);
		out.println(Message);
		out.println(phone);
		out.println(event);
		
		if(event.equals("submit"))
		{
			if(Name.equals("")||Email.equals("")||Message.equals("")||phone.equals(""))
			{
				resp.setContentType("text/html");
				out.println("<script type=\"text/javascript\"> alert('some value is Empty');location='Homepage.jsp';</script>");			
			}
			else
			{
				try 
				{
					String sql="insert into contactus(name,email,message,Phone_No)values('"+Name+"','"+Email+"','"+Message+"','"+phone+"')";
					String insert=db.Insert(sql);
					out.println(insert);
					
					resp.setContentType("text/html");
					out.println("<script type=\"text/javascript\"> alert('Message is successfully Done!!!');location='Homepage.jsp';</script> ");
					
					
					
				}
				catch(Exception ex)
				{
					out.println(ex.toString());
					
				}
			}
			
		}

		
	}

}
