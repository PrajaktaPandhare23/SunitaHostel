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
public class complaint_sub_category extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String s_c_name=req.getParameter("comp_sub_categ_name");
        String c_name=req.getParameter("comp_categ_name");
        String s_c_image=req.getParameter("comp_sub_c_image");
        String s_c_details=req.getParameter("comp_category_details");
        String submit=req.getParameter("add_comp_sub_categ");
        
        out.println(s_c_name);
        out.println(c_name);
        out.println(s_c_image);
        out.println(s_c_details);
        
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("+ Add Sub Category"))
        {
            String sql="insert into add_complaint_sub_category(complaint_sub_cat_name,complaint_cat_name,image,description)values('"+s_c_name+"','"+c_name+"','images/"+s_c_image+"','"+s_c_details+"')";
            String result = db.Query(sql,"Complaint sub Category added successfully");
            out.println(result);
        }
    }
}
