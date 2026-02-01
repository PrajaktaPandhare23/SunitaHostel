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

/**
 *
 * @author HP
 */
public class feedback extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        String user_id=req.getParameter("u_id");
        String description=req.getParameter("description");
        String suggest=req.getParameter("suggestions");
        String submit=req.getParameter("btn_feedback");
     
        
        out.println(user_id);
        out.println(description);
        out.println(suggest);
        
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("Submit"))
        {
            String sql="insert into user_feedback(user_id,description,suggestions)values('"+user_id+"','"+description+"','"+suggest+"')";
            String result = db.Query(sql,"Registered successfully");
            out.println(result);
            resp.sendRedirect("user_header.jsp");
        }
    }
}
