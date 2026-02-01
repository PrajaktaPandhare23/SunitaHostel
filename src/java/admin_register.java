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
public class admin_register extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        String first_name=req.getParameter("fname");
        String middle_name=req.getParameter("mname");
        String last_name=req.getParameter("lname");
        String email_id=req.getParameter("emailid");
        String password=req.getParameter("pwd");
        String contact_no=req.getParameter("contact");
        String gender=req.getParameter("gender");
        String date_of_birth=req.getParameter("dob");
        String age=req.getParameter("age");
        String state=req.getParameter("state");
        String district=req.getParameter("district");
        String city=req.getParameter("city");
        String local_address=req.getParameter("laddress");
        String submit=req.getParameter("btn_reg");
        
        out.println(first_name);
        out.println(middle_name);
        out.println(last_name);
        out.println(email_id);
        out.println(password);
        out.println(contact_no);
        out.println(gender);
        out.println(date_of_birth);
        out.println(age);
        out.println(state);
        out.println(district);
        out.println(city);
        out.println(local_address);
    
    
        Database db= new Database();
        out.println(db.Connectdb());
        if(submit.equals("Register"))
        {
            String sql="insert into admin_register(first_name,middle_name,last_name,emailid,pass_word,contact_no,gender,dob,age,state,district,city,local_address)values('"+first_name+"','"+middle_name+"','"+last_name+"','"+email_id+"','"+password+"','"+contact_no+"','"+gender+"','"+date_of_birth+"','"+age+"','"+state+"','"+district+"','"+city+"','"+local_address+"')";
            String result = db.Query(sql,"Registered successfully");
            out.println(result);
            resp.setContentType("text/html;charset=UTF-8");
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('"+result+"');");
                    out.println("location='admin_login.jsp';");
                    out.println("</script>");
        }
    }
}
