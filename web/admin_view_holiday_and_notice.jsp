<%-- 
    Document   : admin_view_holiday_and_notice
    Created on : Dec 22, 2025, 11:50:14 AM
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
        <title>Admin view holiday and notice</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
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
                        <th scope="col">HOLIDAY ID</th>
                        <th scope="col">REG ID</th>
                        <th scope="col">USERNAME</th>
                        <th scope="col">ROOM NO</th>
                        <th scope="col">FROM </th>
                        <th scope="col">TO</th>
                        <th scope="col">REASON</th>
                        <th scope="col">ISSUED DATE</th>
                        <th scope="col">STATUS</th>
                        <th scope="col">APPROVED DATE</th>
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
                        String sql= "select * from holiday where holiday_status = 'Pending'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <tr>
                                <form name="view_admin_holiday_and_notice" action="user_holiday" method="POST">
                                    <input type="hidden" name="txt_id" value="<%=result.getString("h_id")%>"/>
                                <td><input type="text" name="txt_id" value="<%=result.getString("h_id")%>"/></td>
                                <td><input type="text" name="u_id" value="<%=result.getString("reg_id")%>"/></td>
                                <td><input type="text" name="u_name" value="<%=result.getString("username")%>"/></td>
                                <td><input type="text" name="room_no" value="<%=result.getString("room_no")%>"/></td>
                                <td><input type="text" name="f_date" value="<%=result.getString("from_holiday")%>"/></td>
                                <td><input type="text" name="t_date" value="<%=result.getString("to_holiday")%>"/></td>
                                <td><textarea name="reason"  style="border:none;" class="form-control"><%=result.getString("reason")%></textarea></td>
                                <td><input type="text" name="h_issue_date" value="<%=result.getString("holiday_issue_date")%>"/></td>
                                <td><input type="text" name="h_status" value="<%=result.getString("holiday_status")%>"/></td>
                                <td><input type="text" name="h_approve_date" value="<%=result.getString("holiday_approve_date")%>"/></td>
                                <td style="filter:drop-shadow(0 0 14px black);">
                                    <input type="submit" name="btn_reason"  class="btn btn-primary" value="Accept" >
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
