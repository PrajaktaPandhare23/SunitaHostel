<%-- 
    Document   : home_page
    Created on : Dec 13, 2025, 8:19:28 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>HOME PAGE</title>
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
        .main 
        {
            position: relative;
            width: 100%;
            min-height: 100vh;
            overflow: hidden;
        }
        .main::before   
        {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;

            background-image: url("images/hostel_image.jpg");
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            background-attachment: fixed;

            filter: blur(2px);       /* 👈 blur strength */
            transform: scale(1.1);   /* avoids edge blur cut */
            z-index: -1;
        }
        .box1 h1
        {
            margin-top: 150px;
            font-weight: bold;
            text-align: center;
            font-size: 100px;
            color: #007bff;
            font-style: italic;
            -webkit-text-stroke: 2px white;
        }
        .box1 h3
        {
            text-align: center;
            background-color: #007bff;
            color: white;
            width: 100%;
            height: 200px;
            padding-top:45px;
            font-size: 45px;
            margin-bottom: 2px;
            font-weight: bold;
        }
        .innerbox
        {
            border: 5px solid white;
            width: 30%;
            padding: 5px;
            padding-bottom: 5px;
            margin-left: 530px;
        }
        .box1 h2
        {
            font-size: 60px;
            text-align: center;
            color: black;
            -webkit-text-stroke: 2.5px white;
            font-weight: bold;
        }
        .logo img
        {
            width: 230px;
            margin-top: 100px;
        }
        <%--unknown icon profile --%>
        .profile-menu 
        {
            position: relative;
            display: inline-block;
            margin-left:860px;
        }
        /* Icon image */
        .profile-icon 
        {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            cursor: pointer;
        }
        /* Dropdown box */
        .dropdown 
        {
            position: absolute;
            top: 53px;
            left: 50%;
            transform: translateX(-50%);
            width: 130px;
            display: none;
            text-align: center;
            padding: 6px 0;
            z-index: 1000;
        }
        /* Dropdown links */
        .dropdown a 
        {
            display: block;
            padding: 6px 10px;
            text-decoration: none;
            font-size: 14px;
            color: black;
        }
        .dropdown a:hover 
        {
            background-color: #007bff;
            color: white;
            border-radius: 6px;
        }
        /* Show on hover */
        .profile-menu:hover .dropdown 
        {
        display: block;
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
        <a class="nav-link" href="home_page.jsp" >HOME </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href=""> ABOUT US </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href=""> CONTACT US </a>
      </li>
    <%--unknown icon profile --%>
      <div class="profile-menu">
        <img src="images/unknown_icon_login.jpg" alt="Profile" class="profile-icon">
            <div class="dropdown">
                <a href="user_login.jsp">USER LOGIN</a>
                <a href="admin_login.jsp">ADMIN LOGIN</a>
            </div>
      </div>
    </ul>
     </div>
        </nav>
        <div class="main">
            <div class="box1">
                <h1>SUNITA GIRLS HOSTEL</h1><br>
                <div class="innerbox">
                    <h3>WELCOME TO <br>OUR HOSTEL</h3>
                </div><br>
                <h2>Hostel life is the art of turning <br> strangers into lifelong travel friends</h2>
            </div>
        </div>
      <script>
        document.getElementById("profileIcon").onclick = function () {
        let menu = document.getElementById("dropdownMenu");
            menu.style.display = menu.style.display === "block" ? "none" : "block";
        };
</script>

    </body>
</html>
