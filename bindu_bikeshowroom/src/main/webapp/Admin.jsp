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
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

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
            border: 1px solid white;
        }

        ::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        .signin-link a {
                    color: #2575fc;
                    font-weight: bold;
                    text-decoration: none;
                }

                .signin-link a:hover {
                    text-decoration: underline;
                }
                .navbar a:hover {
                    color: red !important;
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
                <a class="text-light fw-medium text-decoration-none" href="indexPage">
                    <i class="bi bi-house me-1 fs-4"></i>
                </a>
            </div>
        </div>
    </div>
</nav>

    <div class="login-container">
        <h3 class="mt-0 mb-3">Login to your account</h3>

        <form action="admin" method="post" onsubmit = "return validateForm(event)">
            <div class="mb-3 input-group">
                <input type="email" name="email" id="email" class="form-control" placeholder="Enter your Email" onChange="validateEmail()">
            </div>
            <span id="emailError" class = "text-danger fs-6"></span>
            <span id="invalidEmail" class = "text-danger fs-6"></span>
            <span class="text-center" style="color:red">${emailInvalid}</span>
            <span class="text-center" style="color:red">${emailNotExist}</span>
            <button type="submit" class="btn btn-primary w-100">Generate OTP</button>
            </form>
    </div>

</body>
<script>

function validateForm(event){

let valid = true;

valid &= validateEmail();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

function validateEmail(){

var email = document.getElementById("email");
var emailIdValue = email.value;
const emailPattern = /^(?!.*\.\.)[a-z0-9.]{6,30}@gmail\.com$/;

var xhttp = new XMLHttpRequest();
    if(emailIdValue !== ""){
    xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/email?email=" + emailIdValue);
    xhttp.send();

    xhttp.onload = function () {
            document.getElementById("emailError").innerHTML = this.responseText;

    }
}

if(emailIdValue === ""||emailIdValue.length <=6 || emailIdValue.length > 30 || /[A-Z]/.test(emailIdValue) || !emailPattern.test(emailIdValue)){
document.getElementById("invalidEmail").innerHTML="Invalid email: it must be more than 6 characters and must not contain uppercase letters.";
return false;
}else{
document.getElementById("invalidEmail").innerHTML="";
return true;
}

}
</script>
</html>
