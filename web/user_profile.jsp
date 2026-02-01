<%-- 
    Document   : user_profile
    Created on : Dec 21, 2025, 6:38:29 PM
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
        <title>User Profile</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                padding:30px; 
                margin-top: 120px;
                margin-left: 20px;
                border: 2px solid black;
                width: 95%;
                background-color: #B8C4F0;
            }
            label
            {
                font-weight: bold;
                font-size: 35px;
            }
            .content
            {
                border: 2px solid black;
                padding: 20px;
                background-color: #D5D9E7;
            }
            .register label
            {
                font-size: 20px;
            }
            .personal_details
            {
                background-color: #D5D9E7;
                padding: 5px;
            }
            .personal_details label
            {
                font-size: 20px;
            }
            .other_details
            {
                background-color: #D5D9E7;
                padding: 5px;
            }
            .other_details label
            {
                font-size: 20px;
            }
            .content img
            {
                height: 55%;
                width: 55%;
                border-radius: 50%;
                margin-left: 83px;
            }
        </style>
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <br>
        <div class="main" >
            <div class="row">
                <div class="col-sm-4">
        <%
                    Connection cn=null;
                    Statement st=null;  
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select * from user_register where reg_id='"+session.getAttribute("reg_id")+"'";
                        //String sql= "select * from user_register where reg_id='"+session.getAttribute("reg_id")+"'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <div class="content">
                                <img src="images/unknown_icon_login.jpg"/><br>
                                <h3 style="text-align:center;"><%=result.getString("first_name")%>   <%=result.getString("middle_name")%>     <%=result.getString("last_name")%></h3>
                                        <label style="margin-left:100px;">Room no : <%=session.getAttribute("room_no")%></label><hr style="height: 2px; border: none; background-color: black;">
                                        <div class="register">
                                        <label>Registration id : </label>       <%=result.getString("reg_id")%><br>
                                        <label>Username : </label>      <%=result.getString("first_name")%> <%=result.getString("middle_name")%> <%=result.getString("last_name")%><br>
                                        <label>Email-id : </label>
                                            <%=result.getString("emailid")%><br>
                                        <label>Contact : </label>
                                            <%=result.getString("contact_no")%><br>
                                        <label>DOB : </label>
                                            <%=result.getString("dob")%><br>
                                        <label>Age : </label>
                                            <%=result.getString("age")%><br>
                                        <label>State : </label>
                                            <%=result.getString("state")%><br>
                                        <label>District : </label>
                                            <%=result.getString("district")%><br>
                                        <label>City : </label>
                                            <%=result.getString("city")%><br>
                                        <label>Local Address : </label>
                                            <%=result.getString("local_address")%><br>
                                        </div>
                            </div>
                            <%
                        }
                    }
                    catch(Exception ex)
                    {
                              
                    }
                %>
                </div>
                <div class="col-sm-8">
                <%  
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select * from user_personal_details where reg_id='"+session.getAttribute("reg_id")+"'";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                                        <div class="personal_details">
                                            <h1 style="text-align:center;color: white;background-color:#007bff;">Personal Details</h1><br>
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <label>College Name : </label>      <%=result.getString("college_name")%>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label>Department : </label>        <%=result.getString("department")%>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label>Current College Year : </label>      <%=result.getString("current_college_year")%>
                                                </div>
                                            </div><br>
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <label>Current Semester : </label>      <%=result.getString("semester")%>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label>College timing from : </label>       <%=result.getString("colle_time_from")%>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label>To : </label>        <%=result.getString("colle_time_to")%>
                                                </div>
                                            </div><br>
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <label>Father Name : </label>       <%=result.getString("father_name")%>
                                                </div>
                                                    <div class="col-sm-4">
                                                        <label>Father contact no : </label>         <%=result.getString("father_contact_no")%>
                                                </div>
                                                <div class="col-sm-4">
                                                        <label>Mother contact no : </label>         <%=result.getString("mother_contact_no")%>
                                                </div>
                                            </div><br>
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <label>Blood group : </label>       <%=result.getString("blood_group")%>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <label>Any health issue : </label>      <%=result.getString("health_issue")%>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <label>Any hostel friend : </label>         <b><%=result.getString("hostel_friend")%></b>
                                                    </div>
                                                </div><br>
                                        </div><hr style="height: 1.5px; border: none; background-color: black;margin-top: 30px;">
                            <%
                        }
                    }
                    catch(Exception ex)
                    {
                              
                    }
                %>
                            <div class="other_details">
                                <h1 style="text-align:center;color: white;background-color:#007bff;">Other Details</h1><br>
                                <div class="row">
                                    <div class="col-sm-6">
                                        <label>Period of Agreement : </label><%=session.getAttribute("period_of_agreement")%><br>
                                    </div>
                                    <div class="col-sm-6">
                                        <label>Payed Room Price : </label>      <%=session.getAttribute("total_amt")%><br>
                                    </div>
                                    </div>
                                <label>Uploaded documents : </label>        Aadhaar Card , College Recipt , Photo , College id card
                            </div>
        </div>
        </div>
        </div>
    </body>
</html>
