

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;

/**
 * Servlet implementation class Student_View_Attedance
 */
public class Student_View_Attedance extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PrintWriter out=resp.getWriter();
		Database db=new Database();
		String result=db.Connectdb();
		
		HttpSession session = req.getSession();
		
		String studentId=req.getParameter("studentId");
		String event=req.getParameter("submit");
		
		out.println(studentId);
		out.println(event);
		
		if(event.equals("Submit"))
		{
			session.setAttribute("studentId", studentId);
			resp.sendRedirect("Student_view_Attendance.jsp");
		}
	}
}
