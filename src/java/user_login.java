/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author HP
 */
public class user_login extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
     
        String emailid=req.getParameter("txt_email");
        String password=req.getParameter("txt_pass");
        String submit=req.getParameter("btn_login");
        
        out.println(emailid);
        out.println(password);
        
        HttpSession session=req.getSession();
        
        Database db= new Database();
        out.println(db.Connectdb());
        
        if(submit.equals("Login"))
        {
            Connection cn=null;
            Statement st=null;
             try
            {
            Class.forName("com.mysql.jdbc.Driver");
            cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
            st=cn.createStatement();
            String sql="select * from user_register where emailid='"+emailid+"' and pass_word='"+password+"'";
            ResultSet result=st.executeQuery(sql);
                if(result.next())
                {
                    out.println("Login Successfull");
                    session.setAttribute("reg_id", result.getString("reg_id"));
                    session.setAttribute("first_name", result.getString("first_name"));
                    
                    String sqlRoom="select * from room_book_details where user_id='"+session.getAttribute("reg_id")+"'";
                    ResultSet rsRoom=st.executeQuery(sqlRoom);
                    if (rsRoom.next()) {
                        // Room already booked
                        resp.sendRedirect("user_profile.jsp");
                    } else {
                        // Room not booked
                        resp.sendRedirect("user_choose_room.jsp");
                    }
                }
                else
                {
                    out.println("<script>alert('Invalid Email or Password');</script>");
                    resp.sendRedirect("user_login.jsp");
                }
            }
            catch(Exception ex)
            {
                out.println(ex);
            }
        }
    }   
}
