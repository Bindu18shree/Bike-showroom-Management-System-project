<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %><!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Landing Page</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
      background: url('https://www.royalenfield.com/node/assets/Dealer/CoverImage/Cover_image_placeholder.jpg')
                  no-repeat center center/cover;
      min-height: 100vh;
    }
    .navbar {
      z-index: 1050;
      background-color: #000 !important;
      border-bottom: 1px solid #333;
    }

    .navbar-nav a:hover{
      color : red !important;
    }
    .navbar-toggler-icon {
      background-image: url(
        "data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E
         %3Cpath stroke='rgba%28255,255,255,1%29' stroke-width='2' stroke-linecap='round'
               stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E"
      );
    }
    .nav-link-custom {
      color: black;
      text-decoration: none;
      font-weight: 500;
    }
    .nav-link-custom:hover {
      color: red;
      text-decoration: none;
    }
    .main-container {
      margin-left: 50px; padding: 100px 30px 30px;
    }
    @media (max-width: 991.98px) {
      .main-container { margin-left: 0; }
    }
    .card {
      background: rgba(255,255,255,0.95);
      border-radius: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
      animation: fadeInUp .8s ease forwards;
      opacity: 0;
    }
    @keyframes fadeInUp {
      from { transform: translateY(30px); opacity: 0; }
      to   { transform: translateY(0);    opacity: 1; }
    }

    /* Reduced width for right offcanvas admin menu */
        #adminMenu.offcanvas {
          width: 250px;
        }

        /* Smaller font for links in admin menu for better fit */
        #adminMenu .offcanvas-body a {
          font-size: 17px;
        }

        #adminMenu .offcanvas-body a:hover {
             color: #ff3f2e !important;
            }

        .offcanvas-body a:hover {
                           color: #ff3f2e !important;
                           text-decoration: none;
                           border-bottom: 2px solid #ff3f2e;
                           transition: border-bottom 0.3s ease;
                         }
  </style>
</head>

<body>

<!-- Navbar -->
  <nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
      <a class="navbar-brand" href="indexPage">
        <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
      </a>

      <!-- Toggle button for small screens -->
      <button class="navbar-toggler border-0 d-block d-lg-none" type="button" data-bs-toggle="offcanvas" data-bs-target="#sidebarMenu" aria-controls="sidebarMenu">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
        <div class="d-flex justify-content-center w-100">
          <div class="navbar-nav text-center flex-lg-row flex-column">
            <a class="nav-link text-light me-lg-1 fw-medium" href="motorcycleAfterAdminLogin">Motorcycles</a>
            <a class="nav-link text-light fw-medium" href="getLocationAfterLogin">Locate Us</a>
          </div>
        </div>

        <!-- Menu Button on Right without border -->
        <div class="d-flex align-items-center">
          <button class="btn text-white p-0" style="border:none;" type="button" data-bs-toggle="offcanvas" data-bs-target="#adminMenu" aria-controls="adminMenu">
            <i class="bi bi-list fs-4"></i>
          </button>
        </div>
      </div>
    </div>
  </nav>

  <!-- Offcanvas Sidebar for small screens (Main Nav) -->
    <div class="offcanvas offcanvas-start" tabindex="-1" id="sidebarMenu" aria-labelledby="sidebarMenuLabel">

      <div class="offcanvas-body">
        <a href="motorcycleAfterAdminLogin" class="d-block mb-2 text-center text-black fw-medium text-decoration-none">Motorcycles</a>
        <a href="getLocation" class="d-block mb-2 text-center text-black fw-medium text-decoration-none">Locate Us</a>
        <a href="indexPage" class="d-block mb-2 text-center text-black fw-medium text-decoration-none">Home</a>
      </div>
    </div>

    <!-- Right Offcanvas Admin Menu with reduced width -->
    <div class="offcanvas offcanvas-end" tabindex="-1" id="adminMenu" aria-labelledby="adminMenuLabel">
      <div class="offcanvas-header">

        <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
      </div>
      <div class="offcanvas-body mt-3">
        <a href="adminResponsePage" class="d-block mb-2 text-black fw-medium text-decoration-none">Dashboard</a>
        <a href="addLocationPage" class="d-block mb-2 text-black fw-medium text-decoration-none">Add Showrooms</a>
        <a href="AddBikePage" class="d-block mb-2 text-black fw-medium text-decoration-none">Add Bikes</a>
        <a href="getBikes" class="d-block mb-2 text-black fw-medium text-decoration-none">Assign Bikes</a>
        <a href="user" class="d-block mb-2 text-black fw-medium text-decoration-none">Book Test Ride</a>
        <a href="followUp" class="d-block mb-2 text-black fw-medium text-decoration-none">Follow Up User</a>
        <a href="rescheduleRecords" class="d-block mb-2 text-black fw-medium text-decoration-none">Rescheduled Records</a>
        <hr>
        <a href="indexPage" class="d-block mb-2 text-black fw-medium text-decoration-none">Logout</a>
      </div>
    </div>

  <!-- Main Content -->
  <div class="main-container">
    <div class="container mt-2 pt-2">
      <div class="card mx-auto p-5 w-75">
        <span class="text-success">${saved}</span>
        <h5 class="text-center mb-4">Add Showrooms</h5>

        <form action="addShowroom"
              method="post"
              onsubmit="return validateForm(event)"
              enctype="multipart/form-data">

          <div class="row mb-3">
            <div class="col-md-6">
              <label class="form-label">Showroom Name</label>
              <input type="text" id="showRoomName" name="showRoomName"
                     class="form-control form-control-sm"
                     onchange="validateShowroomName()">
              <span id="invalidShowroomName" class="text-danger fs-6"></span>
            </div>
            <div class="col-md-6">
              <label class="form-label">Branch</label>
              <input type="text" id="branch" name="branch"
                     class="form-control form-control-sm"
                     onchange="validateBranch()">
              <span class="text-danger">${branchExists}</span>
              <span id="existsBranch" class="text-danger fs-6"></span>
              <span id="invalidBranch" class="text-danger fs-6"></span>
            </div>
          </div>

          <div class="row mb-3">
            <div class="col-md-6">
              <label class="form-label">City</label>
              <input type="text" id="city" name="city"
                     class="form-control form-control-sm"
                     onchange="validateCity()">
              <span id="invalidCity" class="text-danger fs-6"></span>
            </div>
            <div class="col-md-6">
              <label class="form-label">Pincode</label>
              <input type="number" id="pincode" name="pincode"
                     class="form-control form-control-sm"
                     onchange="validatePincode()">
              <span id="invalidPincode" class="text-danger fs-6"></span>
            </div>
          </div>

          <div class="row mb-3">
            <div class="col-md-6">
              <label class="form-label">Contact Number</label>
              <input type="number" id="contactNumber" name="contactNumber"
                     class="form-control form-control-sm"
                     onchange="validatePhoneNumber()">
              <span id="phoneNumberError" class="text-danger fs-6"></span>
              <span id="invalidPhoneNumber" class="text-danger fs-6"></span>
            </div>
            <div class="col-md-6">
              <label class="form-label">Add Image</label>
              <input type="file" id="image" name="multipartFile"
                     class="form-control form-control-sm"
                     accept="image/*" onchange="validateImage()">
              <span id="invalidImage" class="text-danger fs-6"></span>
            </div>
          </div>

          <div class="d-grid">
            <button type="submit" id="submitButton"
                    class="btn btn-danger btn-sm" disabled>Submit</button>
          </div>
        </form>
      </div>
    </div>
  </div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

function validateForm(event){

let valid = true;
valid &= validateShowroomName();
valid &= validateBranch();
valid &= validateCity();
valid &= validatePincode();
valid &= validatePhoneNumber();
valid &= validateImage();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

function validateShowroomName() {

    var name = document.getElementById("showRoomName");
    var nameValue = showRoomName.value;
    const regex = /^[A-Z][a-z]*(\s[A-Z][a-z]*)*\s*$/;

    if(nameValue === "" || nameValue.length <3 || nameValue.length > 15 || !regex.test(nameValue)){
        document.getElementById("invalidShowroomName").innerHTML="Invalid Showroom Name";
        return false;
        }else{
        document.getElementById("invalidShowroomName").innerHTML="";
        return true;
        }
}

function validateBranch(){

const branches = document.getElementById("branch");
const branchValue = branches.value;
const regex = /^[A-Z][a-z]*(\s[A-Z][a-z]*)*\s*$/;

var xhttp = new XMLHttpRequest();

    if(branchValue !== ""){
    xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/branch/" + branchValue);
    xhttp.send();


    xhttp.onload = function () {
            document.getElementById("existsBranch").innerHTML = this.responseText;
    }
  }


if(branchValue === "" || branchValue.length<5 || branchValue.length>30 || !regex.test(branchValue)){
document.getElementById("invalidBranch").innerHTML="Invalid branch";
return false;
}else{
document.getElementById("invalidBranch").innerHTML="";
return true;
}
}

function validateCity(){

const city = document.getElementById("city");
const cityValue = city.value;
const regex = /^[A-Z][a-z]+$/;

if(cityValue === "" || cityValue.length<5 || cityValue.length>20 || !regex.test(cityValue)){
document.getElementById("invalidCity").innerHTML="Invalid city name";
return false;
}else{
document.getElementById("invalidCity").innerHTML="";
return true;
}
}

function validatePincode(){
     var pincode = document.getElementById("pincode");
     var pincodeValue = pincode.value;

     if(pincodeValue.length !=6 || !/^[0-9]+$/.test(pincodeValue)){
     document.getElementById("invalidPincode").innerHTML="Invalid pincode";
       return false;
       }else{
       document.getElementById("invalidPincode").innerHTML="";
       return true;
       }
}

function validatePhoneNumber() {
    var phoneNumber = document.getElementById("contactNumber");
    var phoneNumberValue = phoneNumber.value;

    var xhttp = new XMLHttpRequest();

    if(phoneNumberValue !== ""){
    xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/contactNumber/" + phoneNumberValue);
    xhttp.send();

    xhttp.onload = function () {
            document.getElementById("phoneNumberError").innerHTML = this.responseText;
    }
  }

  if(phoneNumberValue.length != 10 || !/^[9876]/.test(phoneNumberValue)){
  document.getElementById("invalidPhoneNumber").innerHTML="Invalid number,it must be 10 digits and start with 9,8,7 or 6.";
  return false;
  }else{
  document.getElementById("invalidPhoneNumber").innerHTML="";
  return true;
  }
}

function validateImage() {
    const imageInput = document.getElementById("image");

    if (!imageInput.files || imageInput.files.length === 0){
    document.getElementById("invalidImage").innerHTML="Please select the image";
    return false;
    }else{
    document.getElementById("invalidImage").innerHTML="";
    return true;
    }

}

function enableSubmitButton() {
    const submitButton = document.getElementById("submitButton");
    if (validateShowroomName() && validateBranch() && validateCity() && validatePincode() && validatePhoneNumber() && validateImage() ) {
        submitButton.disabled = false;
    } else {
        submitButton.disabled = true;
    }
}

document.getElementById("showRoomName").addEventListener("input", enableSubmitButton);
document.getElementById("branch").addEventListener("input", enableSubmitButton);
document.getElementById("city").addEventListener("input", enableSubmitButton);
document.getElementById("pincode").addEventListener("input", enableSubmitButton);
document.getElementById("contactNumber").addEventListener("input", enableSubmitButton);
document.getElementById("image").addEventListener("input", enableSubmitButton);


</script>

</body>


</html>



