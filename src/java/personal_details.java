/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author HP
 */
public class personal_details extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        String u_name=req.getParameter("user_name");
        String c_name=req.getParameter("cname");
        String dept=req.getParameter("dept");
        String year=req.getParameter("year");
        String sem=req.getParameter("sem");
        String f_time=req.getParameter("from_time");
        String t_time=req.getParameter("to_time");
        String father_name=req.getParameter("fname");
        String father_contact=req.getParameter("fcontact");
        String mother_contact=req.getParameter("mcontact");
        String blood_grp=req.getParameter("bloodgroup");
        String h_issue=req.getParameter("hissue");
        String hostel_friend=req.getParameter("hfriend");
        String submit=req.getParameter("btn_reg");
        
        out.println(u_name);
        out.println(c_name);
        out.println(dept);
        out.println(year);
        out.println(sem);
        out.println(f_time);
        out.println(t_time);
        out.println(father_name);
        out.println(father_contact);
        out.println(mother_contact);
        out.println(blood_grp);
        out.println(h_issue);
        out.println(hostel_friend);
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        if(submit.equals("Submit"))
        {
            String sql="insert into user_personal_details(reg_id,user_name,college_name,department,current_college_year,semester,colle_time_from,colle_time_to,father_name,father_contact_no,mother_contact_no,blood_group,health_issue,hostel_friend)values('"+session.getAttribute("reg_id")+"','"+u_name+"','"+c_name+"','"+dept+"','"+year+"','"+sem+"','"+f_time+"','"+t_time+"','"+father_name+"','"+father_contact+"','"+mother_contact+"','"+blood_grp+"','"+h_issue+"','"+hostel_friend+"')";
            String result = db.Query(sql,"Personal details added successfully");
            out.println(result);
            //resp.sendRedirect("user_document_upload.jsp");
        }
    }
}
