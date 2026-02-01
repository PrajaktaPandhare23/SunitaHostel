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
public class user_view_single_room_details extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String r_no=req.getParameter("rm_no");
        String r_price=req.getParameter("rm_price");
        String view=req.getParameter("btn_view");
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        
        if(view.equals("View Room details"))
        {
            session.setAttribute("room_no", r_no);
            resp.sendRedirect("user_view_single_room_details.jsp");
        }
    }
}
