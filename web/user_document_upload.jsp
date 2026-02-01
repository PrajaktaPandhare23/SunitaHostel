<%-- 
    Document   : user_document_upload
    Created on : Nov 18, 2025, 9:31:38 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Document Upload</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <style type="text/css">
            .main
            {
                background-color: white;
                margin: auto auto auto auto;
                margin-top: 80px;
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
             font-size: 20px;
            }
            .content
            {
                margin-left: 10px;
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
        <script>
            function validateFiles() {
                const allowedExtensions = /(\.pdf|\.doc|\.docx)$/i;
                const files = document.querySelectorAll('input[type="file"]');
                for (let i = 0; i < files.length; i++) {
                let fileName = files[i].value;
                    if (!allowedExtensions.test(fileName)) {
                        alert("Only PDF, DOC, or DOCX files are allowed.\nImages like PNG, JPG, JPEG are NOT allowed.");
                        files[i].value = ""; // clear invalid file
                        return false; // stop form submission
                    }
                }
                return true; // allow submission
            }
        </script>
        <form name="user_document" action="upoad_document" method="POST" onsubmit="return validateFiles();">
            <div class="main">
                <h1>Document upload  <i class="fa-solid fa-hand-point-down"></i></h1><hr/>
                <div class="content">
                    <h3>Upload only file don't upload png,jpeg,etc.</h3>
                <label>Aadhaar Card : <span class="required">*</span></label>
                <input type="file" name="aadhaarcard" accept=".pdf,.doc,.docx" class="form-control" required ><br>
                <label>College Recipt : <span class="required">*</span></label>
                <input type="file" name="collegerecipt" accept=".pdf,.doc,.docx" class="form-control" required><br>
                <label>Id Card : <span class="required">*</span></label>
                <input type="file" name="idcard" accept=".pdf,.doc,.docx" class="form-control" required><br>
                <label>Photo : <span class="required">*</span></label>
                <input type="file" name="photo" accept=".pdf,.doc,.docx" class="form-control" required><br>
                <input type="submit" name="btn_upload"  class="btn btn-primary" value="Upload" style="margin-left:300px;"/>
                <input type="reset" name="btn_cancel"  class="btn btn-danger" value="Reset" style="margin-left: 50px;"/>
                <br><br>
                </div>
            </div>
        </form>
    </body>
</html>
