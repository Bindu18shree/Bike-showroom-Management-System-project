<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Update Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        .form-container {
            max-width: 600px;
            margin-top: 100px;
        }

        .navbar .rounded-circle {
             object-fit: cover;

        }

        .navbar .nav-link {
            transition: color 0.3s ease;
        }

        .navbar .nav-link:hover {
                    color: #ff3f2e !important;
                }

                .dropdown-menu .dropdown-item:hover {
                    background-color: #ffffff;
                    color: #ff3f2e;
                }
    </style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container d-flex justify-content-between align-items-center">
        <!-- Logo -->
        <a class="navbar-brand" href="indexPage">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>

        <!-- Centered Nav Links -->
        <div class="mx-auto d-flex gap-4">
            <a class="nav-link text-light fw-medium" href="exploreShowroom" style="font-size: 1rem;">Locate Us</a>
            <a class="nav-link text-light fw-medium" href="signInResponse" style="font-size: 1rem;">Home</a>
        </div>

        <!-- Profile Dropdown on Right -->
        <div class="dropdown">
            <a href="#" class="text-light text-decoration-none dropdown-toggle" role="button" id="profileDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                <c:choose>
                    <c:when test="${not empty pic}">
                        <img src="downloadUserProfileImage?fileName=${pic}" class="rounded-circle" width="30" height="30" alt="Profile">
                    </c:when>
                    <c:otherwise>
                        <i class="bi bi-person-circle fs-4 text-light"></i>
                    </c:otherwise>
                </c:choose>
            </a>
            <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileDropdown">

                <li><a class="dropdown-item" href="rescheduleUserTestDrive">Reschedule Test Drive</a></li>
                <li><a class="dropdown-item" href="logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="card p-4 shadow form-container mx-auto">

    <!-- Back Button -->
        <div class="mb-0">
            <a href="signInResponse" class="btn btn-emphasis btn-outline-emphasis rounded-pill">
                <i class="bi bi-arrow-left"></i>
            </a>
        </div>

        <h4 class="mb-1 text-center">Profile</h4>
        <form action="myProfilePage" method="post" onsubmit="return validateForm(event)" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${userDetails.getId()}">

            <input type="hidden" name="scheduleTime" value="${userDetails.getScheduleTime()}">

            <input type="hidden" name="reason" value="${userDetails.getReason()}">

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" id="name" class="form-control" value="${userDetails.getName()}" onChange="validateName()">
                <span id="invalidName" class="text-danger"></span>
            </div>

            <input type="hidden" name="bike" value="${userDetails.getBike()}">

            <div class="mb-3">
                <label class="form-label">Mobile Number</label>
                <div class="input-group">
                    <span class="input-group-text">+91</span>
                    <input type="numbers" name="phoneNumber" id="phoneNumber" class="form-control" value="${userDetails.getPhoneNumber()}" onChange="validatePhoneNumber()">

                </div>
                <span id="invalidPhoneNumber" class="text-danger"></span>
            </div>
            <input type="hidden" name="showroom" value="${userDetails.getShowroom()}">
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" value="${userDetails.getEmail()}" readonly>
            </div>

            <input type="hidden" name="password" value="${userDetails.getPassword()}">

            <div class="mb-3">
                <label class="form-label">Address</label>
                <input type="text" name="address" id="address" class="form-control" value="${userDetails.getAddress()}" onChange="validateAddress()">
                <span id="invalidAddress" class="text-danger"></span>
            </div>
            <input type="hidden" name="scheduleDate" value="${userDetails.getScheduleDate()}">
            <div class="mb-3">
                 <label class="form-label">DL Number</label>
                 <input type="text" name="dlNumber" id="dlNumber" class="form-control" value="${userDetails.getDlNumber()}" onChange="validateDlNumber()">
                 <span id="invalidDL" class="text-danger"></span>
            </div>

            <div class="mb-3">
                <label class="form-label">Date of Birth</label>
                <input type="date" name="dateOfBirth" id="dateOfBirth" class="form-control" value="${userDetails.getDateOfBirth()}" onChange="validateDob()">
                <span id="invalidDOB" class="text-danger"></span>
            </div>

            <div class="mb-3">
                <label class="form-label d-block">Profile Image</label>

                <!-- File Upload with Icon -->
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-person-bounding-box"></i></span>
                    <input type="file" class="form-control" id="profileImage" name="multipartFile" accept="image/*"/ onChange="validateImage()">
                </div>

                <span id="invalidImage" class="text-danger"></span>
            </div>


            <span style="color:green">${updated}</span>
            <span style="color:red">${updateFailed}</span>

            <div class="d-grid">
                <button type="submit" class="btn btn-danger btn-lg">UPDATE PROFILE</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
function validateForm(event){

let valid = true;

valid &= validateName()
valid &= validatePhoneNumber();
valid &= validateDob();
valid &= validateDlNumber();
valid &= validateAddress();
valid &= validateImage();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

function validateName() {

    var name = document.getElementById("name");
    var nameValue = name.value;
    const regex = /^[A-Z][a-z]*(\s[A-Z][a-z]*)*$/;

    if(nameValue === "" || nameValue.length <3 || nameValue.length > 15 || !regex.test(nameValue)){
        document.getElementById("invalidName").innerHTML="Must start with uppercase letter and min characters of 3.";
        return false;
        }else{
        document.getElementById("invalidName").innerHTML="";
        return true;
        }
}

function validatePhoneNumber() {
    var phoneNumber = document.getElementById("phoneNumber");
    var phoneNumberValue = phoneNumber.value;

  if(phoneNumberValue.length != 10 || !/^[9876]/.test(phoneNumberValue)){
  document.getElementById("invalidPhoneNumber").innerHTML="Must be 10 digits and start with 9,8,7 or 6.";
  return false;
  }else{
  document.getElementById("invalidPhoneNumber").innerHTML="";
  return true;
  }
}

function validateDob(){

const dobInput = document.getElementById("dateOfBirth").value.trim();
const dob = new Date(dobInput);
const today = new Date();
const age = today.getFullYear()-dob.getFullYear();

if(!dobInput || age<18){
document.getElementById("invalidDOB").innerHTML="Age must be more than 18";
return false;
}else{
document.getElementById("invalidDOB").innerHTML="";
return true;
}

}

function validateDlNumber(){

const dl = document.getElementById("dlNumber");
const dlValue = dl.value;

if(dlValue === ""){
document.getElementById("invalidDL").innerHTML="Please enter your DL Number";
return false;
}else{
document.getElementById("invalidDL").innerHTML="";
return true;
}
}

function validateAddress(){

const address = document.getElementById("address");
const addressValue = address.value;

if(addressValue === ""){
document.getElementById("invalidAddress").innerHTML="Please enter your address";
return false;
}else{
document.getElementById("invalidAddress").innerHTML="";
return true;
}
}

function validateImage() {
    const imageInput = document.getElementById("profileImage");

    if (imageInput.files.length === 0) {
        document.getElementById("invalidImage").innerHTML = "Please select an image.";
        return false;
    } else {
        document.getElementById("invalidImage").innerHTML = "";
        return true;
    }
}

</script>
</body>
</html>
