<%-- 
    Document   : complaint_sub_category
    Created on : Nov 27, 2025, 8:05:09 AM
    Author     : HP
--%>

<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Complaint Sub-Category</title>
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
                filter:drop-shadow(0 0 5px black);
            }
            label
            {
             font-weight: bold;
             font-size: 20px;
            }
            h1
            {
                background-color:blue;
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
        <script src="validation1.js"></script>
        <form name="admin_add_complaint_sub_category" action="complaint_sub_category" method="POST">
            <div class="main">
                <div class="row">
                    <div class="col-sm-5">
                        <img src="images/hostel_image.jpg" width="420" height="470"/>
                    </div><br>
                    <div class="col-sm-7">
                      <h1 style="color:white;font-size:30px;">  Add Complaint Sub-Category  <i class="fa-solid fa-hand-point-down"></i></h1>
                      <div class="row">
                          <div class="col-sm-6">
                              <label>Complaint Sub-Category Name : <span class="required">*</span></label><br>
                              <input type="text" name="comp_sub_categ_name" class="form-control" onkeypress="javascript:return isString(event)" placeholder="enter complaint sub-category name" required><br>
                          </div>
                          <div class="col-sm-6">
                              <label>Complaint Category Name : <span class="required">*</span></label><br>
                              <select name="comp_categ_name" style="margin-top:30px;">
                                  <%
                                      Connection cn=null;
                                      Statement st=null;  
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/SunitaHostel","root","root");
                        st=cn.createStatement();
                        String sql= "select complaint_cat_name from add_complaint_category";
                        ResultSet result=st.executeQuery(sql);
                        while(result.next())
                        {
                            %>
                            <option><%=result.getString("complaint_cat_name")%></option>
                            <%
                        }
                    }
                    catch(Exception ex)
                    {
                              
                    }
                %> 
                              </select>
                          </div>
                      </div>
                      <label> Upload Image : <span class="required">*</span></label>
                      <input type="file" name="comp_sub_c_image" class="form-control" required><br>
                      <label>Complaint Sub-Category details  : <span class="required">*</span></label><br>
                      <textarea name="comp_category_details" rols="4" cols="20" class="form-control" placeholder="enter complaint sub-category details" onkeypress="javascript:return isAlphanumric(event)" style="filter:drop-shadow(0 0 5px blue);" required></textarea><br>
                      <input type="submit" name="add_comp_sub_categ"  class="btn btn-primary" value="+ Add Sub Category">
                    </div>
                </div>
            </div>
        </form>
    </body>
</html>
