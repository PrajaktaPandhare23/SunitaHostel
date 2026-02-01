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
public class upoad_document extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
        String aadhaar_card=req.getParameter("aadhaarcard");
        String college_recipt=req.getParameter("collegerecipt");
        String id_card=req.getParameter("idcard");
        String photo=req.getParameter("photo");
        String submit=req.getParameter("btn_upload");
        
        
        out.println(aadhaar_card);
        out.println(college_recipt);
        out.println(id_card);
        out.println(photo);
        
        Database db= new Database();
        out.println(db.Connectdb());
        HttpSession session=req.getSession();
        if(submit.equals("Upload"))
        {
            String sql="insert into upload_documents(user_id,aadhaar_card,college_recipt,id_card,photo)values('"+session.getAttribute("reg_id")+"','"+aadhaar_card+"','"+college_recipt+"','"+id_card+"','"+photo+"')";
            String result = db.Query(sql,"Uploaded document successfull");
            out.println(result);
            resp.sendRedirect("agreement_details.jsp");
        }  
    }
}
