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
public class visitor_management extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String visitors_id=req.getParameter("txt_id");
        
        String whose_parent=req.getParameter("whose_parent");
        String no_visitor=req.getParameter("no_of_visitors");
        String type_visitor=req.getParameter("visitors");
        String date=req.getParameter("v_date");
        String v_name=req.getParameter("v_name");
        String contact=req.getParameter("contact_no");
        String meet_dur=req.getParameter("meeting_duration");
        String submit=req.getParameter("btn_submit");
        
        out.println(whose_parent);
        out.println(no_visitor);
        out.println(type_visitor);
        out.println(date);
        out.println(v_name);
        out.println(contact);
        out.println(meet_dur);
        
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        if(submit.equals("Submit"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String visitors_issued_date=format.format(d);
            String sql="insert into visitors_management(reg_id,whose_parent,no_of_visitors,visitors,issued_date,date_of_visit,visitors_name,contact_no,meeting_duration,accepted_date,accepting_status)values('"+session.getAttribute("reg_id")+"','"+whose_parent+"','"+no_visitor+"','"+type_visitor+"','"+visitors_issued_date.toString()+"','"+date+"','"+v_name+"','"+contact+"','"+meet_dur+"','no date','Pending')";
            String result = db.Query(sql,"Visitor's meeting Raised successfully");
            out.println(result);
        }
        if(submit.equals("Accept"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String accept_date=format.format(d);
            String sql="update visitors_management set accepted_date='"+accept_date.toString()+"',accepting_status='Accepted' where v_id='"+visitors_id+"'";
            String result = db.Query(sql,"Visitors accepted successfully");
            out.println(result);
            resp.sendRedirect("admin_view_visitors_meeting_call.jsp");
        }
    }
}
