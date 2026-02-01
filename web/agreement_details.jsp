<%-- 
    Document   : agreement_details
    Created on : Nov 20, 2025, 10:04:53 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Agreement Details</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 70px;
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
             font-size: 30px;
            }
            input[type="radio"]
            {
                width: 25px;
                height: 30px;
                margin-left: 50px;
            }
            .content
            {
                margin-left: 10px;
            }
            input[type="submit"]
            {
                margin-left: 400px;
            }
        </style>
    </head>
    <body>
        <script src="validation1.js"></script>
        <form name="agreement_details" action="user_agreement" method="POST"  onsubmit="return validateAgreement();">
            <div class="main">
                <h1>Agreement Details <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
                <div class="content">
                    <input type="radio" name="agreement" value="6_month" onclick="setAgreement(28000)">
                    <label>&nbsp;&nbsp;&nbsp;&nbsp;6 month agreement        [21000+7000(deposit)=28000]</label><br>
                        <input type="radio" name="agreement" value="1_year" onclick="setAgreement(49000)">
                    <label>&nbsp;&nbsp;&nbsp;&nbsp;1 Year agreement     [42000+7000(deposit)=49000]</label><br><br>
            <!-- Hidden field -->
                    <input type="hidden" name="total_amount" id="total_amount">
                    <input type="submit" name="btn_agree" class="btn btn-primary" value="Continue">
                </div>
            </div>
        </form>
        <script>
            function setAgreement(amount) {
                document.getElementById("total_amount").value = amount;
            }
            function validateAgreement() {
                let radios = document.getElementsByName("agreement");
                let selected = false;
                for (let i = 0; i < radios.length; i++) {
                if (radios[i].checked) {
                    selected = true;
                    break;
                }
            }
            if (!selected) {
                alert("Please select at least one agreement option.");
                return false; // stop form submission
            }
                return true; // allow form submission
            }
        </script>
    </body>
</html>
