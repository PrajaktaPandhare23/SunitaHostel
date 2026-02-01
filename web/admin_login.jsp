<%-- 
    Document   : admin_login
    Created on : Nov 17, 2025, 8:37:22 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Login</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 140px;
                padding: 6px 25px 6px 6px;
                width: 50%;
                filter:drop-shadow(0 0 18px black);
                border: 1px solid blue;
                border-radius: 20px;
            }
            input[type="submit"]
            {
                margin-top: 40px;
                margin-left: 10px;
                border-radius: 18px;
                padding-top: 0px;
                width: 40%;
                height: 50px;
                font-size: 30px;
                filter:drop-shadow(0 0 18px black);
            }
            input[type="reset"]
            {
                margin-top: 40px;
                margin-left: 20px;
                color: blue;
                border-radius: 18px;
                width: 50%;
                height: 50px;
                font-size: 20px;
            }
            input[type="email"],[type="password"]
            {
                 filter:drop-shadow(0 0 5px blue);
                 box-sizing: border-box;
            }
            h1
            {
                background-color:#007bff; 
                text-align: center; 
                height: 55px;
                border-radius: 10px;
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
        <form name="admin_Login" action="admin_login" method="POST">
            <div class="main">
                <div class="row">
                    <div class="col-sm-5">
                        <img src="images/hostel_image.jpg" width="300" height="400" style="border:2px solid skyblue; margin-left:5px;" />
                    </div>
                    <div class="col-sm-7">
                        <h1 style="color:white;">Login Here <i class="fa-solid fa-hand-point-down"></i></h1>
                         <i class="fa-solid fa-envelope"></i>     <label style="font-weight:bold;font-size: 20px;">Email-Id : <span class="required">*</span></label><br>
                         <input type="email" name="txt_email" class="form-control" placeholder="enter email-id" required/><br>
                         <i class="fa-solid fa-key"></i>    <label style="font-weight:bold;font-size: 20px;">Password : <span class="required">*</span></label><br>
                         <input type="password" name="txt_pass"  class="form-control" placeholder="enter password" required/>
                         <input type="submit" name="btn_login"  class="btn btn-primary" value="Login"/>
                         <input type="reset" class="btn btn-light" value="Forget Password ?"><br><br>
                      <label> Do you have an account ? </label><a href="admin_register.jsp" style="color:blue;"> Register here</a>
                    </div>
            </div>
            </div>
        </form>
    </body>
</html>
