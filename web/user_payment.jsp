<%-- 
    Document   : user_payment
    Created on : Nov 20, 2025, 10:46:37 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Payment</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                padding: 6px 25px 6px 6px;
                width: 60%;
                filter:drop-shadow(0 0 18px black);
                border: 1px solid blue;
                border-radius: 20px;
            }
            label
            {
             font-weight: bold;
             font-size: 20px;
            }
            input[type="radio"]
            {
                width: 25px;
                height: 30px;
            }
            #netbanking_pay
            {
                display: none;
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
            input[type="submit"]
            {
                margin-left: 400px;
            }
            .content
            {
                margin-left: 20px;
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
            <input type="radio" id="upi" name="radio" value="upi"  style="margin-left: 45%;margin-top: 150px;" onclick="toggleForms()"> <label>UPI </label>
          <input type="radio" name="radio" id="netbanking" value="net_banking" style="margin-left:20px;" onclick="toggleForms()"> <label>NET BANKING</label><br><br>
          <div class="main" id="upi_pay">
            <form action="user_payment"  method="POST" onsubmit="return validateUPI();">
                      <h1 style="color:white;">  UPI <i class="fa-solid fa-hand-point-down"></i></h1>
                      <div class="content">
                      <label> UPI id : <span class="required">*</span></label>
                      <input type="text" name="txt_upi" id="txt_upi" class="form-control" placeholder="enter upi id" required><br>
                      <label> Calculated Amount : <span class="required">*</span></label>
                      <input type="number" name="total_amount" id="uptotal" value="<%=session.getAttribute("total_amt")%>" class="form-control" onkeypress="javascript:return isNumber(event)" required=""><br>
                      <input type="submit" name="btn_pay"  class="btn btn-primary" value="Pay">
                      <input type="hidden" name="mode" value="UPI"/>
                      </div>
            </form>
        </div><br>
        <div class="main" id="netbanking_pay">
                <form action="user_payment"  method="POST" onsubmit="return validateAccount();">
                    <input type="hidden" name="mode" value="Net-Banking"/>
                      <h1 style="color:white;"> NET BANKING <i class="fa-solid fa-hand-point-down"></i></h1>
                      <div class="content">
                      <div class="row">
                          <div class="col-sm-6">
                      <label>Account holder name : </label><br>
                      <input type="text" name="txt_holder" class="form-control" onkeypress="javascript:return isString(event)" placeholder="enter account holder name" required=""><br>
                          </div>
                          <div class="col-sm-6">
                      <label> Account number : </label><br>
                      <input type="number" name="txt_anumber" id="account" maxlength="18" minlength="9" pattern="[0-9]{9,18}" class="form-control" onkeypress="javascript:return isNumber(event)" placeholder="enter account number" required=""><br>
                          </div>
                      </div>
                      <div class="row">
                          <div class="col-sm-4">
                      <label> CVV : </label>
                      <input type="number" name="txt_cvv" class="form-control" onkeypress="javascript:return isNumber(event)" placeholder="enter CVV number" required=""><br>
                          </div>
                          <div class="col-sm-4">
                      <label> Expiry Date  : </label><br>
                      <input type="date" name="txt_date" min="2024-12-11" max="2024-12-30" class="form-control" required=""/><br>
                          </div>
                          <div class="col-sm-4">
                      <label> Amount : </label>
                       <input type="number" name="total_amount" id="ctotal" value="<%=session.getAttribute("total_amt")%>" class="form-control" onkeypress="javascript:return isNumber(event)" required=""><br>
                          </div>
                      </div>
                      <input type="submit" name="btn_pay"  class="btn btn-primary" value="Pay">
                      </div>
                </form>
        </div>
            <script>
        function toggleForms() {
            const upi = document.getElementById("upi");
            const netbanking = document.getElementById("netbanking");
            const upi_pay = document.getElementById("upi_pay");
            const netbanking_pay = document.getElementById("netbanking_pay");
            if (upi.checked) {
                upi_pay.style.display = "block";
                netbanking_pay.style.display = "none"; 
            }
            else if (netbanking.checked) {
                upi_pay.style.display = "none"; 
                netbanking_pay.style.display = "block";
            }
        }
    </script>
<script>
function validateUPI() {
    let upi = document.getElementById("txt_upi").value;
    let upiPattern = /^[a-zA-Z0-9._]{2,}@[a-zA-Z0-9]{2,}$/;

    if (!upiPattern.test(upi)) {
        alert("Invalid UPI ID format!");
        return false;
    }
    alert("Valid UPI ID");
    return true;
}
</script>
<script>
function validateAccount() {
    let acc = document.getElementById("account").value;
    let pattern = /^[0-9]{9,18}$/;

    if (!pattern.test(acc)) {
        alert("Account number must be minimum 9 and maximum 18 digits");
        return false;
    }
    return true;
}
</script>

    </body>
</html>
