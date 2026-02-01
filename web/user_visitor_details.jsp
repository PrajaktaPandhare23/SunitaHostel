<%-- 
    Document   : user_visitor_details
    Created on : Nov 18, 2025, 10:45:49 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Visitor Management</title>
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
        <%@include file="user_header.jsp" %>
        <script src="validation1.js"></script>
        <form name="" action="visitor_management" method="POST">
            <div class="main">
            <h1>Visitors Management <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
            <div class="content">
                <div class="row"> 
                    <div class="col-sm-6">
                        <label>Registered username : <span class="required">*</span></label>
                        <input type="text" name="whose_parent" class="form-control" placeholder="enter your name" onkeypress="javascript:return isString(event)" required>
                    </div>
                    <div class="col-sm-6">
                        <label>No of visitors : <span class="required">*</span></label>
                        <input type="number" id="no_of_visitors" name="no_of_visitors" min="1" max="3" class="form-control" required>
                    </div>
                </div>
                <div class="row">
                    <div class="col-sm-6">
                    <label>Visitors : <span class="required">*</span></label>
                    <select name="visitors" class="form-control" required="">
                                <option value="family_member">Family Member</option>
                                <option value="family_friend">Family Friend</option>
                                <option value="friend">Friend</option>
                        </select>
                    </div>
                    <div class="col-sm-6">
                <label>Visiting Date  : <span class="required">*</span></label>
                <input type="datetime-local" name="v_date" class="form-control" required>
                    </div>
                </div>
                <div class="row">
                <div class="col-sm-6">
                    <label>Visitor's Name : <span class="required">*</span></label>
                    <input type="text" name="v_name" placeholder="enter visitor's name" class="form-control" onkeypress="javascript:return isString(event)" required>
                </div>
                    <div class="col-sm-6">
                        <label>Visitor's Contact no : <span class="required">*</span></label>
                        <input type="text" name="contact_no" class="form-control" onkeypress="javascript:return isNumber(event)" required>
                    </div>
                </div><br>
            <label>Meeting Duration : <span class="required">*</span></label>
            <select name="meeting_duration" class="form-control" required>
                <option value="10_min">10 minutes</option>
                <option value="15_min">15 minutes</option>
                <option value="30_min">30 minutes</option>
            </select><br>
            <input type="submit" name="btn_submit"  class="btn btn-primary" value="Submit"/>
            <br><br>
            </div>
            </div>
            <script>
document.getElementById('no_of_visitors').addEventListener('input', function () {
    let max = parseInt(this.max);
    let min = parseInt(this.min);
    let value = parseInt(this.value);

    // Limit max
    if (value > max) {
        this.value = max;
    }

    // Limit min
    if (value < min) {
        this.value = min;
    }
});
</script>
        </form>
    </body>
</html>
