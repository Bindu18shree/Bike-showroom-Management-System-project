<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %><!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Landing Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
body {
   background: url('https://www.royalenfield.com/content/dam/royal-enfield/shotgun-650/landing/desktop/shotgun-650-motorcycle.jpg') no-repeat center center/cover;
   height: 100vh;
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
            <a href="motorcyclePage" class="d-block mb-2 text-center text-black fw-medium text-decoration-none">Motorcycles</a>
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
<div class="container mt-5 pt-5">
    <div class="card rounded-1 mx-auto p-5 w-75">
    <span class="text-center" style="color:green;">${saved}</span>

        <h5 class="text-center">Add Bikes</h5>
        <form action="addBike" method="post" onsubmit = "return validateForm(event)" enctype="multipart/form-data">
            <div class="row mb-2">
                <div class="col-md-6">
                    <label class="form-label">Bike Name</label>
                    <input type="text" name="bikeName" id="bikeName" class="form-control form-control-sm" onChange="validateBikeName()">
                    <span id="invalidBikeName" class = "text-danger fs-6"></span>
                    <span id="bikeExists" class = "text-danger fs-6"></span>
                    <span class="text-center" style="color:red;">${bikeExistsAlready}</span>
                </div>

                <div class="col-md-6">

                    <label class="form-label">Engine Capacity (cc)</label>
                    <input type="numbers" name="engineCapacity" id="engineCapacity" class="form-control form-control-sm" onChange="validateEngineCapacity()">
                    <span id="invalidEngine" class = "text-danger fs-6"></span>
                </div>
            </div>

            <div class="row mb-2">
               <div class="col-md-6">
                    <label class="form-label">Mileage (kmpl)</label>
                    <input type="numbers" name="mileage" id="mileage" class="form-control form-control-sm" onChange="validateMileage()">
                    <span id="invalidMileage" class = "text-danger fs-6"></span>

               </div>

               <div class="col-md-6">
                    <label class="form-label">Kerb Weight (kg)</label>
                    <input type="numbers" name="kerbWeight" id="kerbWeight" class="form-control form-control-sm" onChange="validateKerbWeight()">
                    <span id="invalidKerbWeight" class = "text-danger fs-6"></span>
               </div>
            </div>

            <div class="row mb-2">
               <div class="col-md-6">
                <label class="form-label">Fuel Tank Capacity (litres)</label>
                <input type="numbers" name="fuelTankCapacity" id="fuelTankCapacity" class="form-control form-control-sm" onChange="validateFuelCapacity()">
                <span id="invalidFuel" class = "text-danger fs-6"></span>
               </div>

            <div class="col-md-6">
                <label class="form-label">Price (&#8377;)</label>
                <input type="numbers" name="price" id="price" class="form-control form-control-sm" onChange="validatePrice()">
                <span id="invalidPrice" class = "text-danger fs-6"></span>
            </div>
           </div>

            <div class="row mb-2">

                   <div class="col-md-6">
                    <label class="form-label">Upload 5 Images of Bike Views</label>
                    <input type="file" class="form-control" id="image" name="files" accept="image/*" multiple/ onChange="validateImage()">
                    <span id="invalidImage" class = "text-danger fs-6"></span>
                </div>
            </div>

            <div class="mt-2 pt-2 d-grid text-center">
                <button type="submit" id="submitButton" class="btn btn-danger btn-sm" disabled>Submit</button>
            </div>
        </form>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

function validateForm(event){

let valid = true;
valid &= validateBikeName();
valid &= validateEngineCapacity();
valid &= validateMileage();
valid &= validateKerbWeight();
valid &= validateFuelCapacity();
valid &= validatePrice();
valid &= validateImage();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

function validateBikeName(){

const bike = document.getElementById("bikeName");
const bikeValue = bike.value;
const regex = /^[A-Z][a-zA-Z0-9 ]*$/;

var xhttp = new XMLHttpRequest();

    if(bikeValue !== ""){
    xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/bikeName/" + bikeValue);
    xhttp.send();


    xhttp.onload = function () {
            document.getElementById("bikeExists").innerHTML = this.responseText;
    }
  }

if(bikeValue === "" || !regex.test(bikeValue) || bikeValue.length < 5 || bikeValue.length>30){
document.getElementById("invalidBikeName").innerHTML="Invalid Bike Name";
return false;
}else{
document.getElementById("invalidBikeName").innerHTML="";
return true;
}

}

function validateEngineCapacity(){

const engine = document.getElementById("engineCapacity");
const engineValue = engine.value;
const regex = /^[0-9]+$/;

if(engineValue === "" || engineValue.length<2 || !regex.test(engineValue)){
document.getElementById("invalidEngine").innerHTML="Invalid value";
return false;
}else{
document.getElementById("invalidEngine").innerHTML="";
return true;
}

}

function validateMileage(){

const mileage = document.getElementById("mileage");
const mileageValue = mileage.value;
const regex = /^[0-9]+$/;

if(mileageValue === "" || mileageValue.length<2 || mileageValue.length>4 || !regex.test(mileageValue)){
document.getElementById("invalidMileage").innerHTML="Invalid mileage value";
return false;
}else{
document.getElementById("invalidMileage").innerHTML="";
return true;
}

}

function validateKerbWeight(){

const kerbWeight = document.getElementById("kerbWeight");
const kerbWeightValue = kerbWeight.value;
const regex = /^[0-9]+$/;

if(kerbWeightValue === "" || kerbWeightValue.length<2 || kerbWeightValue.length>=4 || !regex.test(kerbWeightValue)){
document.getElementById("invalidKerbWeight").innerHTML="Invalid kerb weight value";
return false;
}else{
document.getElementById("invalidKerbWeight").innerHTML="";
return true;
}

}

function validateFuelCapacity(){

const fuelCapacity = document.getElementById("fuelTankCapacity");
const fuelCapacityValue = fuelCapacity.value;
const regex = /^[0-9]+$/;

if(fuelCapacityValue === "" || fuelCapacityValue.length<1 || fuelCapacityValue.length>=3 || !regex.test(fuelCapacityValue)){
document.getElementById("invalidFuel").innerHTML="Invalid fuel capacity value";
return false;
}else{
document.getElementById("invalidFuel").innerHTML="";
return true;
}

}

function validatePrice(){

const price = document.getElementById("price");
const priceValue = price.value;
const regex = /^[0-9]+$/;

if(priceValue === "" || priceValue.length<6 || !regex.test(priceValue)){
document.getElementById("invalidPrice").innerHTML="Invalid price value";
return false;
}else{
document.getElementById("invalidPrice").innerHTML="";
return true;
}
}

function validateImage(){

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
    if (validateBikeName() && validateEngineCapacity() && validateMileage() && validateKerbWeight() && validateFuelCapacity() && validatePrice() && validateImage()) {
        submitButton.disabled = false;
    } else {
        submitButton.disabled = true;
    }
}

document.getElementById("bikeName").addEventListener("input", enableSubmitButton);
document.getElementById("engineCapacity").addEventListener("input", enableSubmitButton);
document.getElementById("mileage").addEventListener("input", enableSubmitButton);
document.getElementById("kerbWeight").addEventListener("input", enableSubmitButton);
document.getElementById("fuelTankCapacity").addEventListener("input", enableSubmitButton);
document.getElementById("price").addEventListener("input", enableSubmitButton);
document.getElementById("image").addEventListener("input", enableSubmitButton);


</script>

</body>


</html>



