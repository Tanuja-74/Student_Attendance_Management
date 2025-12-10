

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;


public class Admin_View_Attendance1 extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PrintWriter out=resp.getWriter();
        
		  HttpSession session=req.getSession();

		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String id =req.getParameter("id");
		String Student_Name =req.getParameter("Student_Name");
		String Branch=req.getParameter("Branch");
		String Class=req.getParameter("Class");
		String Status=req.getParameter("Status");
		
		out.println(id);
		out.println(Student_Name);
		out.println(Branch);
		out.println(Class);
		out.println(Status);
	}
}
