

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

public class Admin_Mark_Attendance extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		HttpSession session = req.getSession();
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		
		String Branch=req.getParameter("Branch");
		String Class=req.getParameter("Class");
		String event=req.getParameter("submit");
		
	
		out.println(Branch);
		out.println(Class);
		out.println(event);
		
		if(event.equals("submit"))
		{
			
			session.setAttribute("Branch", Branch);
			session.setAttribute("Class", Class);
			resp.sendRedirect("Admin_Mark_Attendance1.jsp");
			
		 }
	}

}
