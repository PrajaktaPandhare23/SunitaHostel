<%-- 
    Document   : u_choose_sub_category
    Created on : Dec 21, 2025, 7:41:13 PM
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
        <title>User choose sub category complaint</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <style>
            input[type="submit"]
            {
                font-size: 20px;
            }
            .cate
            {
                display: inline-block;
                width: 24%;
            }
            label
            {
                font-weight: bold;
            }
        </style>
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <br>
        <div class="main" style="padding:30px; margin-top: 120px; " >
        <%
                    Connection cn=null;
                    Statement st=null;  
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select * from add_complaint_sub_category where complaint_cat_name='"+request.getParameter("comp_cat")+"'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <div class="cate">
                                    <form action="user_complaint.jsp" method="GET">
                                    <input type="hidden" name="comp_cat" value="<%=result.getString("complaint_cat_name")%>"/>
                                    <input type="hidden" name="comp_sub_cat" value="<%=result.getString("complaint_sub_cat_name")%>"/>
        <div class="card-deck" style="margin:5px; margin-top: 0px;">
            <div class="card card " style="filter:drop-shadow(0 0 10px black);border: 1px solid green;">
                <div class="card-header bg-transparent border-dark"><h4 style="color:black; text-align: center;"><%=result.getString("complaint_sub_cat_name")%></h4></div>
                    <img  src="<%=result.getString("image")%>" alt="Card image cap" style="margin:5px; margin-bottom: 0px;border:1px solid grey;" width="300px" height="200">
                <div class="card-body">
                    <h4 style="color:black;">Details : </h4>
                    <textarea class="form-control" disabled="" style="background-color:white;border: none;"><%=result.getString("description")%></textarea>
                </div>
                <div class="card-footer border-dark">
                   <input type="submit" name="btn_view"  class="btn btn-primary form-control" value="View Sub Category"/>
                </div>
            </div>
        </div>
                                </form>
    </div>
                            <%
                        }
                    }
                    catch(Exception ex)
                    {
                              
                    }
                %>
        </div>
    </body>
</html>
