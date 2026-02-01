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
public class user_agreement extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String period = req.getParameter("agreement");
        String t_amount = req.getParameter("total_amount");
        String submit=req.getParameter("btn_agree");
        
        out.println(period);
        out.println(t_amount);
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        if(submit.equals("Continue"))
        {
            String sql="insert into user_agreement_details(user_id,period_of_agreement,total_amount,deposit,agree)values('"+session.getAttribute("reg_id")+"','"+period+"','"+t_amount+"','70000','Agree')";
            String result = db.Query(sql,"Agreement successfully");
            out.println(result);
            session.setAttribute("total_amt", t_amount);
            session.setAttribute("period_of_agreement", period);
            resp.sendRedirect("user_payment.jsp");
        }   
    }
}
