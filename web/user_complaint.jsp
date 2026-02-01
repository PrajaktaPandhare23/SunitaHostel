<%-- 
    Document   : user_complaint
    Created on : Nov 27, 2025, 8:14:53 AM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Complaint</title>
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
                border: 1px solid #007bff;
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
                padding: 5px;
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
        <%@include file="user_header.jsp" %>
        <script src="validation1.js"></script>
        <form name="user_complaint" action="complaint_action" method="POST">
            <div class="main">
                <div class="row">
                    <div class="col-sm-5">
                        <img src="images/hostel_image.jpg" width="420" height="470"/>
                    </div><br>
                    <div class="col-sm-7">
                      <h1 style="color:white;font-size:30px;">  Add Complaint here  <i class="fa-solid fa-hand-point-down"></i></h1>
                      <div class="row">
                          <div class="col-sm-6">
                              <label>Complaint Category Name : <span class="required">*</span></label><br>
                              <input type="text" name="comp_categ_name" value="<%=request.getParameter("comp_cat")%>" class="form-control" style="margin-top:30px;" onkeypress="javascript:return isString(event)" required><br>
                          </div>
                          <div class="col-sm-6">
                              <label>Complaint Sub-Category Name : <span class="required">*</span></label><br>
                              <input type="text" name="comp_sub_categ_name" value="<%=request.getParameter("comp_sub_cat")%>" class="form-control" onkeypress="javascript:return isString(event)" required><br>
                          </div>
                      </div>
                      <label> Upload Image : <span class="required">*</span></label>
                      <input type="file" name="comp_sub_c_image" class="form-control" required><br>
                      <label>Complaint Description : <span class="required">*</span></label><br>
                      <textarea name="complaint_details" rols="4" cols="20" class="form-control" placeholder="enter complaint  details" onkeypress="javascript:return isAlphanumric(event)" style="filter:drop-shadow(0 0 5px blue);" required></textarea><br>
                      <input type="submit" name="btn_save"  class="btn btn-primary" value="SUBMIT">
                    </div>
                </div>
            </div>
        </form>
    </body>
</html>
