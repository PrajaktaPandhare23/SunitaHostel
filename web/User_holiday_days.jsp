<%-- 
    Document   : User_holiday_days
    Created on : Nov 18, 2025, 10:14:20 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Holiday Days</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 150px;
                padding: 6px 25px 6px 6px;
                width: 60%;
                filter:drop-shadow(0 0 18px black);
                border: 1px solid blue;
                border-radius: 20px;
            }
            h1
            {
                background-color:#007bff;
                color:white;
                text-align: center; 
                height: 55px;
                border-radius: 10px;
                width: 100%;
                margin-left: 8px;
            }
            label
            {
             font-weight: bold;
             font-size: 20px;
            }
            .content
            {
                margin-left: 10px;
            }
            .required 
            {
                color: red;
                font-size: 22px;
                font-weight: bold;
            }
        </style>
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <script src="validation1.js"></script>
        <form name="" action="user_holiday" method="POST">
            <div class="main">
            <h1>Holiday <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
            <div class="content">
                <label>Username : <span class="required">*</span></label>
                <input type="text" name="u_name" value="<%=session.getAttribute("first_name")%>" placeholder="enter your name" class="form-control"><br>
                <div class="row">
                <div class="col-sm-6">
                    <label>User id : <span class="required">*</span></label>
                    <input type="text" name="u_id" value="<%=session.getAttribute("reg_id")%>" class="form-control">
                </div>
                    <div class="col-sm-6">
                        <label>Room no : <span class="required">*</span></label>
                        <input type="text" name="room_no" value="<%=session.getAttribute("room_no")%>" placeholder="enter your room no" class="form-control">
                    </div>
                </div><br>
            <div class="row">
                <div class="col-sm-6">
                    <label>From  : <span class="required">*</span></label>
                    <input type="date" name="f_date" class="form-control">
                </div>
                <div class="col-sm-6">
                    <label>Till : <span class="required">*</span></label>
                    <input type="date" name="t_date" class="form-control"><br>
                </div>
            </div>
            <label>Reason : <span class="required">*</span></label>
            <textarea name="reason" class="form-control"></textarea><br>
            <input type="submit" name="btn_reason"  class="btn btn-primary" value="Submit"/>
            <br><br>
            </div>
            </div>
        </form>
    </body>
</html>
