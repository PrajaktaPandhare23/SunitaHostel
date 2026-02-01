<%-- 
    Document   : admin_register
    Created on : Nov 17, 2025, 8:43:37 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Register</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 80px;
                padding: 6px 25px 6px 6px;
                width: 50%;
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
                width: 40%;
                height: 50px;
                filter:drop-shadow(0 0 5px black);
                font-size: 20px;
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
        <form name="admin_register" action="admin_register" method="POST">
            <div class="main">
                <h1>Register Here <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
                <fieldset>
                <div class="row">
                    <div class="col-sm-4">
                        <label>First Name: <span class="required">*</span></label>
                        <input type="text" name="fname" placeholder="enter first name" class="form-control" onkeypress="javascript:return isString(event)">
                    </div>
                    <div class="col-sm-4">
                        <label>Middle Name: <span class="required">*</span></label>
                        <input type="text" name="mname" placeholder="enter middle name" class="form-control" onkeypress="javascript:return isString(event)">
                    </div>
                    <div class="col-sm-4">
                        <label>Last Name: <span class="required">*</span></label>
                        <input type="text" name="lname" placeholder="enter last name" class="form-control" onkeypress="javascript:return isString(event)">
                    </div>
                </div><br>
                    <div class="row">
                    <div class="col-sm-4">
                        <label>Email-id: <span class="required">*</span></label>
                        <input type="email" name="emailid" placeholder="enter your email-id" class="form-control">
                    </div>
                    <div class="col-sm-4">
                        <label>Password: <span class="required">*</span></label>
                        <input type="password" name="pwd" placeholder="enter your password" class="form-control">
                    </div>
                    <div class="col-sm-4">
                        <label>Contact: <span class="required">*</span></label>
                        <input type="text" name="contact" placeholder="enter your contact" class="form-control" onkeypress="javascript:return isContactno(event)">
                    </div>
                    </div><br>
                    <div class="row">
                    <div class="col-sm-4">
                        <label>Gender: <span class="required">*</span></label><br>
                        <input type="radio" name="radio" value="Female">Female
                        <input type="radio" name="radio" value="Male">Male
                    </div>
                    <div class="col-sm-4">
                        <label>Date of Birth: <span class="required">*</span></label>
                        <input type="date" name="dob"  class="form-control" required>
                    </div>
                    <div class="col-sm-4">
                        <label>Age: <span class="required">*</span></label>
                        <input type="number" name="age" class="form-control" required>
                    </div>
                    </div><br>
                    <div class="row">
                    <div class="col-sm-4">
                        <label>State: <span class="required">*</span></label>
                        <input type="text" name="state" placeholder="enter your state name" class="form-control" required="">
                    </div>
                    <div class="col-sm-4">
                        <label>District: <span class="required">*</span></label>
                        <input type="text" name="district" placeholder="enter your district name" class="form-control" required="">
                    </div>
                    <div class="col-sm-4">
                        <label>City: <span class="required">*</span></label>
                        <input type="text" name="city" placeholder="enter your city name" class="form-control"required>
                    </div>
                    </div><br>
                    <div class="row">
                        <div class="col-sm-4">
                            <label>Local Address : <span class="required">*</span></label>
                            <textarea name="laddress" class="form-control" onkeypress="javascript:return isAlphanumric(event)"></textarea>
                        </div>
                        <div class="col-sm-8" style="margin-top:40px;">
                            <input type="submit" name="btn_reg"  class="btn btn-primary" value="Register"/>
                            <input type="reset" name="btn_cancel"  class="btn btn-danger" value="Reset" style="margin-left: 50px;"/>
                        </div>
                    </div><br>
            </div>
        </form>
    </body>
</html>
