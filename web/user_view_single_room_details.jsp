<%-- 
    Document   : user_view_single_room_details
    Created on : Dec 21, 2025, 10:49:02 AM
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
        <title>User view Single Room details</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <style>
            .main
            {
                 margin-top: 40px;
                 width: 70%;
                 padding: 10px 25px 10px 6px;
                 margin-left:15%;
                 background-color: white;
                 filter:drop-shadow(0 0 10px black);
                 border: 1px solid green;
                 border-radius: 10px;
            }
            h1
            {
                background-color:#007bff;
                text-align: center; 
                height: 55px;
                border-radius: 10px;
            }
            .facilities
            {
                border: 2px solid black;
                margin-left: 30px;
                padding: 5px;
            }
        </style>
    </head>
    <body>
        <div class="main">
            <%
                    Connection cn=null;
                    Statement st=null;  
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select *from add_room where room_no ='"+session.getAttribute("room_no")+"'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <div class="cate">
                            <form action="user_personal_details.jsp" method="POST">
                            <div class="row">
                                <div class="col-sm-4">
                                    <img src="<%=result.getString("room_image")%>" width="340" height="700"/>
                                </div>
                                <div class="col-sm-8">
                                    <b><h1 style="color:white;">Room details</h1></b>
                    <h5 style="margin-top: 15px;">Room No  : <%=result.getString("room_no")%></h5>
                    <h5 style="margin-top: 15px;">Room Price : <%=result.getString("room_price")%></h5>
                    <h5 style="margin-top: 15px;">Total  Beds : <%=result.getString("no_of_beds")%></h5>
                    <h5 style="margin-top: 15px;">Total Available Beds : <%=result.getString("available__beds")%></h5>
                    <h5 style="margin-top: 15px;">Room Description : <%=result.getString("room_desc")%></h5>
                    <div class="facilities">
                        <h4>Available Facilities : </h4>
                        <ul>
                            <li>High Speed Wifi</li>
                            <li>Beds Available </li>
                            <li>Cupboard</li>
                            <li>Drinking Water</li>
                            <li>24/7 water supply</li>
                            <li>Hot water</li>
                            <li>CCTV Surveillance</li>
                            <li>Power Backup (Generator)</li>
                            <li>Charging points in rooms</li>
                            <li>Adequate lighting</li>
                            <li>Room & Bathroom cleaning</li>
                            <li>Drying Area</li>
                            <li>Open terrace</li>
                        </ul>
                    </div><br>
                    <input type="submit" name="btn_order"  class="btn btn-primary" style="filter:drop-shadow(0 0 10px black); font-size: 20px;" value="Book Room"/>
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
