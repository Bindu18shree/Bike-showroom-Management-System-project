<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url('https://www.royalenfield.com/content/dam/royal-enfield/india/login/login-banner.webp') no-repeat center center/cover;
            height: 100vh;
        }
        .login-container {
            background: transparent;
            padding: 40px;
            border-radius: 1px;
            color: white;
            max-width: 400px;
            width: 100%;
            text-align: center;
        }
        .form-control {
            background: transparent;
            color: white;
            border: 1px solid white;
        }
        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }
        .btn-primary {
            background-color: white;
            color: black;
            border: none;
        }
        .btn-primary:hover {
            background-color: #ff3f2e !important;
                color: white !important;
        }

        input:hover,
        input:focus {
            background: transparent !important;
            outline: none;
            box-shadow: none;
            border: 1px solid white; /* Optional: Keep the border color consistent */
        }

        ::placeholder {
            color: rgba(255, 255, 255, 0.7); /* Adjust placeholder color for visibility */
        }

        .signin-link a {
                    color: #2575fc;
                    font-weight: bold;
                    text-decoration: none;
                }

        .signin-link a:hover {
                    text-decoration: underline;
                }

    </style>
</head>
<body class="d-flex justify-content-center align-items-center">

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <a class="navbar-brand" href="indexPage">
            <img src="	https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>
        <div class="d-flex">
            <div class="me-2">
                <a class="text-light fst-normal text-decoration-none"
                   href="indexPage">Home</a>
            </div>
        </div>
    </div>
</nav>

    <div class="login-container">
    <span class="text-center" style="color:green">${successMsg}</span>
    <span class="text-center" style="color:green; display:none;">${successMail}</span>
    <p id="resendMessage" style="text-align: center; font-size: 20px; color: red; display: none;">Time expired! Please click on resend OTP.</p>
    <span class="text-center" style="color:red">${failed}</span>
        <h3 class="mt-0 mb-3">Verify email</h3>
        <form action="otp" method="post" onsubmit = "return validateForm(event)">
        <input type="hidden" name="email" class="form-control" value="${successMail}">
            <div class="mb-3 input-group">
                <input type="password" name="otp" id="otp" class="form-control" placeholder="Enter the OTP sent to your email" onChange="validateOtp()">
            </div>
            <span class="text-center" style="color:red">${otpInvalid}</span>
            <span class="text-center" style="color:green">${resent}</span>
            <p id="demo" class="text-center fs-6 text-danger"></p>
            <span id="invalidOtp" class = "text-danger fs-6"></span>
            <button type="submit"  id="submitOtp" class="btn btn-primary w-100">Verify OTP</button>
            </form>

            <a id="resendOtp" class="btn btn-primary mt-3" href="resendOtp?email=${successMail}" style="display: none; margin: auto; display: block; text-align: center;">Resend OTP</a>
    </div>

</body>
<script>

function validateForm(event){

let valid = true;

valid &= validateOtp();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

document.getElementById("resendOtp").disabled = true;
var countDownDate = new Date().getTime() + 2 * 60 * 1000;

var x = setInterval(function() {
    var now = new Date().getTime();
    var time = countDownDate - now;
    var minutes = Math.floor((time % (1000 * 60 * 60)) / (1000 * 60));
    var seconds = Math.floor((time % (1000 * 60)) / 1000);

    document.getElementById("demo").innerHTML ="OTP expires in " + minutes + "m " + seconds + "s ";

    if (time < 0) {
            clearInterval(x);
            document.getElementById("demo").innerHTML = "EXPIRED";
            document.getElementById("resendMessage").style.display = "block";
            document.getElementById("resendOtp").style.display = "block";
            document.getElementById("resendOtp").disabled = false;
            document.getElementById("otp").disabled = true;
            document.getElementById("submitOtp").disabled = true;
        }
    }, 1000);

function validateOtp(){

var otp = document.getElementById("otp");
var otpValue = otp.value;
const otpPattern = /^[0-9]+$/;

if(otpValue === ""||otpValue.length !=6 || !otpPattern.test(otpValue)){
document.getElementById("invalidOtp").innerHTML="Invalid OTP";
return false;
}else{
document.getElementById("invalidOtp").innerHTML="";
return true;
}

}
</script>
</html>
