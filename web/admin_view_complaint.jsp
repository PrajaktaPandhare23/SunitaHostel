<%-- 
    Document   : admin_view_complaint
    Created on : Dec 21, 2025, 10:21:17 PM
    Author     : HP
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin View Complaint</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <style>
            .thead
            {
                font-size: 25px; 
                background-color: #007bff;
            }
            table
            {
                border: 2px solid #007bff;
                margin-top: 200px;
                border-radius: 15px;
                
            }
            input[type="submit"]
            {
                height:50px;
                border-radius: 10px;
                width: 100%;
                font-size: 20px;
            }
            input[type="text"]
            {
                border:none;
            }
            tr
            {
                border: 2px solid #007bff;
            }
        </style>
    </head>
    <body>
        <%@include file="admin_header.jsp" %>
        <center><table class="table table-hover" style="width:90%; background-color: white; filter:drop-shadow(0 0 14px black);">
            <thead class="thead">
                    <tr>
                        <th scope="col">COMPLAINT ID</th>
                        <th scope="col"> CATEGORY</th>
                        <th scope="col"> SUB-CATEGORY</th>
                        <th scope="col"> IMAGE</th>
                        <th scope="col"> DESCRIPTION </th>
                        <th scope="col"> RAISED DATE </th>
                        <th scope="col"> ACCEPTED DATE </th>
                        <th scope="col"> RESOLVED DATE </th>
                        <th scope="col"> Complaint Status </th>
                        <th scope="col" style="text-align:center;" colspan="2">ACTION</th>
                    </tr>
                </thead>
            <tbody>
                <% 
                    Connection cn=null;
                    Statement st=null;
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select * from complaint_action where complaint_status='Pending'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <tr>
                                <form name="view_admin_complaint" action="complaint_action" method="POST">
                                    <input type="hidden" name="c_id" value="<%=result.getString("comp_id")%>"/>
                                <td><input type="text" name="txt_id" value="<%=result.getString("comp_id")%>"/></td>
                                <td><input type="text" name="comp_categ_name" value="<%=result.getString("category")%>"/></td>
                                <td><input type="text" name="comp_sub_categ_name" value="<%=result.getString("sub_category")%>"/></td>
                                <td><img src="<%=result.getString("image")%>" height="30" width="30"><input type="text" name="comp_sub_c_image" style="border:none;" class="form-control" value="<%=result.getString("image")%>"/></td>
                                <td><textarea name="complaint_details"  style="border:none;" class="form-control"><%=result.getString("description")%></textarea></td>
                                <td><input type="text" name="comp_r_date" value="<%=result.getString("comp_raised_date")%>"/></td>
                                <td><input type="text" name="comp_accept_date" value="<%=result.getString("accept_date")%>"/></td>
                                <td><input type="text" name="comp_res_date" value="<%=result.getString("resolved_date")%>"/></td>
                                <td><input type="text" name="comp_status" style="background-color:#007bff;color: white;border-radius: 10px;font-size: 20px;text-align: center;width: 90px; height: 50px;" value="<%=result.getString("complaint_status")%>"/></td>
                                <td style="filter:drop-shadow(0 0 14px black);">
                                    <input type="submit" name="btn_save"  class="btn btn-primary" value="Resolve">
                                </td>
                                <td style="filter:drop-shadow(0 0 14px black);">
                                    <input type="submit" name="btn_save"  class="btn btn-danger" value="Accept" >
                                </td>
                                </form>
                            </tr> 
                            <%
                        }
                    }
                    catch(Exception ex)
                    {
                              
                    }
                %>
             </tbody>
            </table>
    </center>
    </body>
</html>
