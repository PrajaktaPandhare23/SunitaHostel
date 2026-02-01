<%-- 
    Document   : user_choose_room
    Created on : Dec 21, 2025, 10:15:22 AM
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
        <title>User Choose Room</title>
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
        <br>
        <div class="main" style="padding:30px; margin-top: 10px; " >
        <%
                    Connection cn=null;
                    Statement st=null;  
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select * from add_room where available__beds>0";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <div class="cate">
                                <form action="user_view_single_room_details" method="POST">
                                    <input type="hidden" name="rm_no" value="<%=result.getString("room_no")%>"/>
                                    <input type="hidden" name="rm_price" value="<%=result.getString("room_price")%>"/>
        <div class="card-deck" style="margin:5px; margin-top: 0px;">
            <div class="card card " style="filter:drop-shadow(0 0 10px black);border: 1px solid blue;">
                <div class="card-header bg-transparent border-dark"><h4 style="color:black; text-align: center;"><%=result.getString("room_no")%></h4></div>
                    <img  src="<%=result.getString("room_image")%>" alt="Card image cap" style="margin:5px; margin-bottom: 0px;border:1px solid grey;" width="300px" height="200">
                <div class="card-body">
                    <h4 style="color:black;">Room Price : </h4><%=result.getString("room_price")%>
                    <h4 style="color:black;">Total Beds : </h4><%=result.getString("no_of_beds")%>
                    <h4 style="color:black;">Available Beds : </h4><%=result.getString("available__beds")%>
                    <h4 style="color:black;">Room details : </h4>
                    <textarea class="form-control" disabled="" style="background-color:white;border: none;"><%=result.getString("room_desc")%></textarea>
                </div>
                <div class="card-footer border-dark">
                   <input type="submit" name="btn_view"  class="btn btn-primary form-control" value="View Room details"/>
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
