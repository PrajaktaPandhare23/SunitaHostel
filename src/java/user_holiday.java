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

/**
 *
 * @author HP
 */
public class user_holiday extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String h_id=req.getParameter("txt_id");
        String username=req.getParameter("u_name");
        String user_id=req.getParameter("u_id");
        String r_no=req.getParameter("room_no");
        String from_date=req.getParameter("f_date");
        String till_date=req.getParameter("t_date");
        String reason=req.getParameter("reason");
        String submit=req.getParameter("btn_reason");
        
        out.println(username);
        out.println(user_id);
        out.println(r_no);
        out.println(from_date);
        out.println(till_date);
        out.println(reason);
        
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("Submit"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String holiday_issued_date=format.format(d);
            String sql="insert into holiday(reg_id,username,room_no,from_holiday,to_holiday,reason,holiday_issue_date,holiday_status,holiday_approve_date)values('"+user_id+"','"+username+"','"+r_no+"','"+from_date+"','"+till_date+"','"+reason+"','"+holiday_issued_date.toString()+"','Pending','no date')";
            String result = db.Query(sql,"Holiday raised successfully");
            out.println(result);
        }
        if(submit.equals("Accept"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String holiday_approved_date=format.format(d);
            String sql="update holiday set holiday_status='Accepted',holiday_approve_date='"+holiday_approved_date.toString()+"' where h_id='"+h_id+"'";
            String result = db.Query(sql,"Holiday Accepted successfully");
            out.println(result);
            resp.sendRedirect("admin_view_holiday_and_notice.jsp");
        }
    }
}
