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
public class complaint_category extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String comp_c_name=req.getParameter("comp_categ_name");
        String c_image=req.getParameter("comp_c_image");
        String c_details=req.getParameter("comp_category_details");
        String submit=req.getParameter("add_comp_categ");
        
        out.println(comp_c_name);
        out.println(c_image);
        out.println(c_details);
        
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("+ Add Category"))
        {
            String sql="insert into add_complaint_category(complaint_cat_name,image,description)values('"+comp_c_name+"','images/"+c_image+"','"+c_details+"')";
            String result = db.Query(sql,"Complaint Category added successfully");
            out.println(result);
        }
    }
}
