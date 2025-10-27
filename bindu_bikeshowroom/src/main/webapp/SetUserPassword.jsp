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
            background-color: #ddd;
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
        <h3 class="mt-0 mb-3">Set new password</h3>
        <span class = "text-danger fs-6">${notUpdated}</span>
        <span class = "text-light fs-6">${successMsg}</span>
        <form action="setUserPassword" method="post" onsubmit = "return validateForm(event)">
         <input type="hidden" name="email" id="email" value="${userEmail}">

            <div class="mb-3 input-group">
                <input type="password" name="password" id="password" class="form-control" placeholder="Set your new password" onChange="validatePassword()">
            </div>
            <div class="mb-3 input-group">
                <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" placeholder="Re-enter your password" onChange="validateConfirmPassword()">
            </div>
            <span id="invalidPassword" class = "text-danger fs-6"></span>
            <button type="submit" class="btn btn-primary w-100">Set new password</button>
            </form>
    </div>

</body>
<script>

function validateForm(event){

let valid = true;

valid &= validatePassword();
valid &= validateConfirmPassword();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

function validatePassword(){

var password = document.getElementById("password");
var passwordValue = password.value;
const passwordPattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\W)(?=(?:.*\d){2,}).{6,}$/;

if(passwordValue === ""||passwordValue.length !=6 || !passwordPattern.test(passwordValue)){
document.getElementById("invalidPassword").innerHTML="Invalid password: it must be 6 characters, atleast 1 uppercase, 1 lowercase, 1 special characters, and 2 digits";
return false;
}else{
document.getElementById("invalidPassword").innerHTML="";
return true;
}

}

function validateConfirmPassword(){

var confirmPassword = document.getElementById("confirmPassword");
var confirmPasswordValue = confirmPassword.value;
var password = document.getElementById("password").value;

if (confirmPasswordValue === "" || confirmPasswordValue !== password) {
document.getElementById("invalidPassword").innerHTML="Passwords do not match";
return false;
}else{
document.getElementById("invalidPassword").innerHTML="";
return true;
}

}
</script>
</html>
