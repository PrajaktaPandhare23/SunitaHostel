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
public class room_details extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        
        String r_id=req.getParameter("txt_id");
        String room_no=req.getParameter("room_no");
        String price=req.getParameter("price");
        String original_beds=req.getParameter("no_of_beds");
        String avail_beds=req.getParameter("no_of_avail_beds");
        String r_image=req.getParameter("r_image");
        String r_details=req.getParameter("room_details");
        String submit=req.getParameter("btn_save");
        
        out.println(room_no);
        out.println(price);
        out.println(original_beds);
        out.println(r_image);
        out.println(r_details);
        out.println(submit);
        
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("+ Add Room"))
        {
            String sql="insert into add_room(room_no,room_price,no_of_beds,available__beds,room_image,room_desc)values('"+room_no+"','"+price+"','"+original_beds+"','"+avail_beds+"','images/"+r_image+"','"+r_details+"')";
            String result = db.Query(sql,"Room Added successfully");
            out.println(result);
            resp.sendRedirect("admin_view_room_details.jsp");
        }  
        if(submit.equals("Update"))
        {
            String sql="update add_room set room_no='"+room_no+"',room_price='"+price+"',no_of_beds='"+original_beds+"',available__beds='"+avail_beds+"',room_image='"+r_image+"',room_desc='"+r_details+"' where room_id='"+r_id+"'"; 
            String result = db.Query(sql,"Room Updated successfully");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('"+result+"');");
                    out.println("location='admin_view_room_details.jsp';");
                    out.println("</script>");
        }
        if(submit.equals("Delete"))
        {
            String sql="delete from add_room where room_id='"+r_id+"'";
            String result = db.Query(sql,"Room deleted successfully");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('"+result+"');");
                    out.println("location='admin_view_room_details.jsp';");
                    out.println("</script>");
        }
    }
}
