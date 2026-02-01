<%-- 
    Document   : user_feedback
    Created on : Nov 18, 2025, 9:53:11 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Feedback</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 100px;
                padding: 6px 25px 6px 6px;
                width: 60%;
                filter:drop-shadow(0 0 18px black);
                border: 1px solid blue;
                border-radius: 20px;
            }
            h1
            {
                background-color:blue;
                color: white;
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
        <script src="validation1.js"></script>
        <form name="user_Feedback" action="feedback" method="POST">
            <div class="main">
                <h1>Feedback Here <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
                <div class="content">
                <label>User id : <span class="required">*</span></label>
                <input type="text" name="u_id" value="<%=session.getAttribute("reg_id")%>" onkeypress="javascript:return isNumber(event)" class="form-control" required>
                <label>Description : <span class="required">*</span></label>
                <textarea name="description" onkeypress="javascript:return isString(event)" class="form-control" required></textarea>
                <label>Suggestions : <span class="required">*</span></label>
                <textarea name="suggestions" onkeypress="javascript:return isString(event)" class="form-control" required></textarea><br>
                <input type="submit" name="btn_feedback"  class="btn btn-primary" value="Submit"/>
                <br><br>
                </div>
            </div>
        </form>
    </body>
</html>
