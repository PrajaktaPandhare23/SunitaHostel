<%-- 
    Document   : add_room_details
    Created on : Nov 25, 2025, 9:15:04 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Room Details</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 190px;
                padding: 10px 25px 10px 10px;
                width: 70%;
                filter:drop-shadow(0 0 18px black);
                border: 1px solid green;
                border-radius: 20px;
            }
            input[type="text"],[type="file"]
            {
                height: 40px;
                box-sizing: border-box;
                padding: 10px;
                filter:drop-shadow(0 0 5px blue);
            }
            input[type="submit"]
            {
                width: 50%;
                height: 50px;
                font-size: 25px;
                text-align: center;
                background-color: #007bff;
                filter:drop-shadow(0 0 5px black);
            }
            label
            {
             font-weight: bold;
             font-size: 20px;
            }
            h1
            {
                background-color:#007bff;
                color:white; 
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
        <%@include file="admin_header.jsp" %>
        <script src="validation1.js"></script>
        <form name="admin_add_room_details" action="room_details" method="POST">
            <div class="main">
                <div class="row">
                    <div class="col-sm-5">
                        <img src="images/hostel_image.jpg" width="400" height="465"/>
                    </div><br>
                    <div class="col-sm-7">
                      <h1 style="color:white;">  Add Room Details  <i class="fa-solid fa-hand-point-down"></i></h1>
                      <div class="row">
                          <div class="col-sm-6">
                                <label>Room No : <span class="required">*</span></label><br>
                                <input type="text" name="room_no" class="form-control" onkeypress="javascript:return isNumber(event)" placeholder="enter room no" required><br>
                          </div>
                          <div class="col-sm-6">
                                <label>Price : <span class="required">*</span></label><br>
                                <input type="text" name="price" class="form-control" onkeypress="javascript:return isFloat(event)" placeholder="enter price" required>
                          </div>
                      </div>
                      <div class="row">
                          <div class="col-sm-6">
                                <label>No of Beds : <span class="required">*</span></label><br>
                                <input type="text" name="no_of_beds" class="form-control" onkeypress="javascript:return isNumber(event)" placeholder="enter no of beds" required>
                          </div>
                          <div class="col-sm-6">
                                <label>No of Available Beds : <span class="required">*</span></label><br>
                                <input type="text" name="no_of_avail_beds" class="form-control" onkeypress="javascript:return isNumber(event)" placeholder="enter no of available beds" required>
                          </div>
                      </div><br>
                      <div class="row">
                          <div class="col-sm-6">
                                <label> Upload Image : <span class="required">*</span></label>
                                <input type="file" name="r_image" class="form-control" required><br>
                          </div>
                          <div class="col-sm-6">
                              <label> Room details  : <span class="required">*</span></label><br>
                                <textarea name="room_details" rols="4" cols="20" class="form-control" placeholder="enter category details" onkeypress="javascript:return isAlphanumric(event)" style="filter:drop-shadow(0 0 5px blue);" required></textarea><br>
                          </div>
                      </div>
                                <input type="submit" name="btn_save"  value="+ Add Room">
                    </div>
                </div>
        </div>
        </form>
    </body>
</html>
