<%-- 
    Document   : admin_view_visitors_meeting_call
    Created on : Dec 23, 2025, 1:44:13 PM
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
        <title>Admin view visitor's meeting call</title>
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
                        <th scope="col">VISITORS ID</th>
                        <th scope="col"> USER REG ID</th>
                        <th scope="col"> REG USERNAME</th>
                        <th scope="col"> NO OF VISITORS</th>
                        <th scope="col"> VISITORS </th>
                        <th scope="col"> ISSUED DATE </th>
                        <th scope="col"> DATE OF MEETING</th>
                        <th scope="col"> VISITORS NAME </th>
                        <th scope="col"> VISITORS CONTACT NO </th>
                        <th scope="col"> MEETING DURATION </th>
                        <th scope="col"> ACCEPTED DATE </th>
                        <th scope="col"> ACCEPTING STATUS </th>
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
                        String sql= "select * from visitors_management where accepting_status='Pending'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <tr>
                                <form name="view_admin_visitors" action="visitor_management" method="POST">
                                    <input type="hidden" name="txt_id" value="<%=result.getString("v_id")%>"/>
                                <td><input type="text" name="txt_id" value="<%=result.getString("v_id")%>"/></td>
                                <td><input type="text" name="reg_id" value="<%=session.getAttribute("reg_id")%>"/></td>
                                <td><input type="text" name="comp_categ_name" value="<%=result.getString("whose_parent")%>"/></td>
                                <td><input type="text" name="comp_sub_categ_name" value="<%=result.getString("no_of_visitors")%>"/></td>
                                <td><input type="text" name="comp_r_date" value="<%=result.getString("visitors")%>"/></td>
                                <td><input type="text" name="comp_r_date" value="<%=result.getString("issued_date")%>"/></td>
                                <td><input type="text" name="comp_r_date" value="<%=result.getString("date_of_visit")%>"/></td>
                                <td><input type="text" name="comp_r_date" value="<%=result.getString("visitors_name")%>"/></td>
                                <td><input type="text" name="comp_r_date" value="<%=result.getString("contact_no")%>"/></td>
                                <td><input type="text" name="comp_accept_date" value="<%=result.getString("meeting_duration")%>"/></td>
                                <td><input type="text" name="comp_res_date" value="<%=result.getString("accepted_date")%>"/></td>
                                <td><input type="text" name="comp_status" value="<%=result.getString("accepting_status")%>"/></td>
                                <td style="filter:drop-shadow(0 0 14px black);">
                                    <input type="submit" name="btn_submit"  class="btn btn-primary" value="Accept">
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

