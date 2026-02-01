<%-- 
    Document   : admin_header
    Created on : Dec 21, 2025, 6:26:04 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Header</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        nav
        {
           background-color:#007bff;
           height:120px;
           border-bottom: 1px solid #007bff;
           filter:drop-shadow(0 0 18px black);
        }
        a
        {
            color: #007bff;
            font-size: 16px;
            background-color:white;
            filter:drop-shadow(0 0 12px black);
            border: 1px solid black;
            margin: 5px;
            padding:2px;
            border-radius: 10px;
        }
        a:hover
        {
            background-color: #007bff;
            color: white;
            text-decoration: none;
        }
        h4
        {
            color: white;
        }
        .logo img
        {
            width: 230px;
            margin-top: 100px;
        }
    </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg fixed-top navbar-scroll">
            <div class="logo">
                 <img src="images/hostel_logo_transparent.png">
             </div>
  <div class="collapse navbar-collapse">
    <ul class="navbar-nav mr-auto">
        <li class="nav-item active" style="margin-left:10px;">
        <a class="nav-link" href="add_room_details.jsp" > Add Room </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_room_details.jsp"> View Rooms </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_complaint.jsp"> View Complaint </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_complaint_status.jsp">Resolve/Accept Complaint </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_holiday_and_notice.jsp">Holiday notice </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_holiday_notice_status.jsp">Holiday notice Accepted </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_visitors_meeting_call.jsp">Visitors call </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="admin_view_visitors_status.jsp">Visitors call Accepted</a>
      </li>
    </ul>
      <a  href="admin_login.jsp" class="btn btn-outline-black my-2 my-sm-0" style="background-color:white; font-size: 25px; color: #007bff;">Logout</a>
      </div>
        </nav>
    </body>
</html>
