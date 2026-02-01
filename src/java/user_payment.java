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
public class user_payment extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        String upi=req.getParameter("txt_upi");
        String t_amt=req.getParameter("total_amount");
        String btn_pay=req.getParameter("btn_pay");
        String mode=req.getParameter("mode");
        String ac_holder=req.getParameter("txt_holder");
        String ac_number=req.getParameter("txt_anumber");
        String cvv=req.getParameter("txt_cvv");
        String exp_date=req.getParameter("txt_date");
        
        out.println(upi);
        out.println(t_amt);
        out.println(btn_pay);
        out.println(mode);
        out.println(ac_holder);
        out.println(ac_number);
        out.println(cvv);
        out.println(exp_date);
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        
        if(btn_pay.equals("Pay"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String booking_date=format.format(d);
            String sql="insert into room_book_details(user_id,user_name,room_no,payment_method,paid_amount,pay_date)values('"+session.getAttribute("reg_id")+"','"+session.getAttribute("first_name")+"','"+session.getAttribute("room_no")+"','"+mode+"','"+t_amt+"','"+booking_date.toString()+"')";
            String result = db.Query(sql,"Room Booked successfully");
            String sql1="update add_room set available__beds = available__beds -1 where room_no='"+session.getAttribute("room_no")+"' and available__beds>0";
            String result1 = db.Query(sql1,"Rooms updates successfully");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('"+result+"');");
                    out.println("alert('"+result1+"');");
                    out.println("location='user_profile.jsp';");
                    out.println("</script>");
        } 
    }
}
