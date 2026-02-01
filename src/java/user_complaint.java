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
public class user_complaint extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String comp_c_name=req.getParameter("comp_categ_name");
        String c_s_name=req.getParameter("comp_sub_categ_name");
        String c_image=req.getParameter("comp_sub_c_image");
        String c_details=req.getParameter("complaint_details");
        String submit=req.getParameter("add_comp_desc");
        
        out.println(comp_c_name);
        out.println(c_s_name);
        out.println(c_image);
        out.println(c_details);
        
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("SUBMIT"))
        {
            Date d=new Date();
            SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
            String complaint_date=format.format(d);
            String sql="insert into user_complaint(category_name,sub_category_name,image,comp_date,description)values('"+comp_c_name+"','"+c_s_name+"','"+c_image+"','"+complaint_date.toString()+"','"+c_details+"')";
            String result = db.Query(sql,"Complaint raised successfully");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('"+result+"');");
                    out.println("location='u_choose_complaint_category.jsp';");
                    out.println("</script>");
        }
    }
}
