/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author HP
 */
public class complaint_action extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String comp_id=req.getParameter("c_id");
        
        String comp_c_name=req.getParameter("comp_categ_name");
        String c_s_name=req.getParameter("comp_sub_categ_name");
        String c_image=req.getParameter("comp_sub_c_image");
        String c_details=req.getParameter("complaint_details");
        String submit=req.getParameter("btn_save");
        
        out.println(comp_c_name);
        out.println(c_s_name);
        out.println(c_image);
        out.println(c_details);
        
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        if(submit.equals("SUBMIT"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String complaint_date=format.format(d);
            String sql="insert into complaint_action(room_no,category,sub_category,image,comp_raised_date,description,accept_date,resolved_date,complaint_status)values('"+session.getAttribute("room_no")+"','"+comp_c_name+"','"+c_s_name+"','images/"+c_image+"','"+complaint_date.toString()+"','"+c_details+"','Pending','Pending','Pending')";
            String result = db.Query(sql,"Complaint Raised successfully");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('"+result+"');");
                    out.println("location='user_complaint_status.jsp';");
                    out.println("</script>");
        }
        if(submit.equals("Resolve"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String resolve_date=format.format(d);
            String sql="update complaint_action set resolved_date='"+resolve_date.toString()+"', complaint_status='Resolved' where comp_id='"+comp_id+"'";
            String result = db.Query(sql,"Complaint Resoved successfully");
            out.println(result);
        }
        if(submit.equals("Accept"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String accept_date=format.format(d);
            String sql="update complaint_action set accept_date='"+accept_date.toString()+"', complaint_status='Accepted' where comp_id='"+comp_id+"'";
            String result = db.Query(sql,"Complaint Resoved successfully");
            out.println(result);
        }
    }
}
