<%-- 
    Document   : user_personal_details
    Created on : Nov 17, 2025, 11:12:36 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Personal Details</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 80px;
                padding: 6px 25px 6px 6px;
                width: 85%;
                filter:drop-shadow(0 0 18px black);
                border: 1px solid blue;
                border-radius: 20px;
            }
            .row
            {
                padding-left: 15px;
            }
            h1
            {
                background-color:blue;
                color: white;
                text-align: center; 
                height: 55px;
                border-radius: 10px;
                width: 100%;
                margin-left: 10px;
            }
            label
            {
             font-weight: bold;
             font-size: 20px;
            }
            input[type="submit"],[type="reset"]
            {
                width: 10%;
                height: 50px;
                filter:drop-shadow(0 0 5px black);
                font-size: 30px;
                padding:2px;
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
        <form name="user_personal_details" action="personal_details" method="POST">
            <div class="main">
                <h1>Personal Details Here <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
                <div class="row">
                    <div class="col-sm-4">
                        <label>User Full Name : <span class="required">*</span></label><br>
                        <input type="text" name="user_name" placeholder="enter your full name" class="form-control" onkeypress="javascript:return isString(event)" required>
                    </div>
                    <div class="col-sm-4">
                        <label>College Name: <span class="required">*</span></label>
                        <input type="text" name="cname" placeholder="enter college name" class="form-control" onkeypress="javascript:return isString(event)" required>
                    </div>
                    <div class="col-sm-4">
                        <label>Department: <span class="required">*</span></label>
                        <input type="text" name="dept" placeholder="enter your department name" class="form-control" onkeypress="javascript:return isString(event)" required>
                    </div>
                </div><br>
                    <div class="row">
                    <div class="col-sm-4">
                        <label>Current college Year: <span class="required">*</span></label>
                        <input type="text" name="year" placeholder="enter your Current college year" class="form-control" onkeypress="javascript:return isNumber(event)" required>
                    </div>
                    <div class="col-sm-4">
                        <label>Semester: <span class="required">*</span></label>
                        <input type="text" name="sem" placeholder="enter your semester" class="form-control" onkeypress="javascript:return isNumber(event)">
                    </div>
                    <div class="col-sm-4">
                        <div class="row">
                            <div class="col-sm-8">
                                <label>College timing from: <span class="required">*</span></label>
                                <input type="time" name="from_time" class="form-control" required>
                            </div>
                            <div class="col-sm-4">
                                <label> To: <span class="required">*</span></label>
                                <input type="time" name="to_time" class="form-control" required>
                            </div>
                        </div>
                    </div>
                    </div><br>
                    <div class="row">
                    <div class="col-sm-4">
                        <label>Father Name: <span class="required">*</span></label><br>
                        <input type="text" name="fname" placeholder="enter your father name" class="form-control" onkeypress="javascript:return isString(event)" required>
                    </div>
                    <div class="col-sm-4">
                        <label>Father contact no: <span class="required">*</span></label>
                        <input type="text" name="fcontact" placeholder="enter your father contact" class="form-control" onkeypress="javascript:return isNumber(event)">
                    </div>
                    <div class="col-sm-4">
                        <label>Mother contact no: <span class="required">*</span></label>
                        <input type="number" name="mcontact" placeholder="enter your mother contact" class="form-control" onkeypress="javascript:return isNumber(event)">
                    </div>
                    </div><br>
                    <div class="row">
                    <div class="col-sm-4">
                        <label>User Blood Group: <span class="required">*</span></label><br>
                        <select name="bloodgroup" class="form-control" required>
                            <option value="A+">A+</option>
                            <option value="AB+">AB+</option>
                            <option value="O-">O-</option>
                            <option value="O+">O+</option>
                            <option value="AB-">AB-</option>
                        </select>
                    </div>
                    <div class="col-sm-4">
                        <label>Any health issue: <span class="required">*</span></label>
                        <input type="text" name="hissue" placeholder="mention if any health issue" class="form-control" onkeypress="javascript:return isString(event)" required>
                    </div>
                    <div class="col-sm-4">
                        <label>Any hostel friend: <span class="required">*</span></label>
                        <input type="text" name="hfriend" placeholder="enter your hostel friend" class="form-control" onkeypress="javascript:return isString(event)" required>
                    </div>
                    </div><br>
                    <input type="submit" name="btn_reg"  class="btn btn-primary" value="Submit" style="margin-left:490px;"/>
                    <input type="reset" name="btn_cancel"  class="btn btn-danger" value="Reset" style="margin-left: 50px;"/>
                    <br><br>
            </div>
        </form>
    </body>
</html>
