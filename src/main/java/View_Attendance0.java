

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
 * Servlet implementation class View_Attendance0
 */
public class View_Attendance0 extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		    PrintWriter out=resp.getWriter();
			HttpSession session = req.getSession();
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			
			String startdate=req.getParameter("start-date");
			String enddate=req.getParameter("end-date");
			String event=req.getParameter("button");
			
		
			out.println(startdate);
			out.println(enddate);
			out.println(event);
			
			if(event.equals("Submit"))
			{
				
				session.setAttribute("startdate",startdate);
				session.setAttribute("enddate", enddate);
				resp.sendRedirect("Admin_View_Attendance1.jsp");
				
			 }
			
	}
}
//String sql ="select * from admin_take_attendance1 where (date >= '"+session.getAttribute("start_date")+"' Between date <= '"+session.getAttribute("enddate")+"')";