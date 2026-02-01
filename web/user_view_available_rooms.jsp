<%-- 
    Document   : user_view_available_rooms
    Created on : Dec 22, 2025, 10:35:10 AM
    Author     : HP
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User view available rooms</title>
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
        <%@include file="user_header.jsp" %>
        <center><table class="table table-hover" style="width:90%; background-color: white; filter:drop-shadow(0 0 14px black);">
            <thead class="thead">
                    <tr>
                        <th scope="col">ROOM ID</th>
                        <th scope="col">ROOM NO</th>
                        <th scope="col">ROOM PRICE</th>
                        <th scope="col">NO OF BEDS</th>
                        <th scope="col">AVAILABLE BEDS</th>
                        <th scope="col">ROOM IMAGE</th>
                        <th scope="col">ROOM DESCRIPTION</th>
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
                        String sql= "select * from add_room where available__beds >0";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <tr>
                                <form name="add_room" action="" method="POST">
                                <td><input type="text" name="txt_id" value="<%=result.getString("room_id")%>"/></td>
                                <td><input type="text" name="room_no" value="<%=result.getString("room_no")%>"/></td>
                                <td><input type="text" name="price" value="<%=result.getString("room_price")%>"/></td>
                                <td><input type="text" name="no_of_beds" value="<%=result.getString("no_of_beds")%>"/></td>
                                <td><input type="text" name="no_of_avail_beds" value="<%=result.getString("available__beds")%>"/></td>
                                <td><img src="<%=result.getString("room_image")%>" height="30" width="30"><input type="text" name="r_image" style="border:none;" class="form-control" value="<%=result.getString("room_image")%>"/></td>
                                <td><textarea name="room_details"  style="border:none;" class="form-control"><%=result.getString("room_desc")%></textarea></td>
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
