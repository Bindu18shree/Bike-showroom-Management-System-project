<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Landing Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
body {
   background: url('https://www.royalenfield.com/content/dam/royal-enfield/india/login/login-banner.webp') no-repeat center center/cover;
   height: 100vh;
        }

   .form-container {
       margin-top: 100px; /* Adjust this value as needed */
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

<div class="container form-container mt-5 pt-5">
    <div class="card rounded-1 mx-auto p-3 w-50">
        <h5 class="text-center">Book a Test Drive</h5>
            <span class="text-center" style="color:green">${msg} ${userName} ${userSaved}</span>
            <span class="text-center" style="color:red">${userNotSaved}</span>
        <form action="registerUser" method="post" onsubmit = "return validateForm(event)">
            <div class="row mb-1">
                <div class="col-md-6">
                    <label class="form-label">Name</label>
                    <input type="text" name="name" id="name" class="form-control form-control-sm" onChange="validateName()">
                    <span id="invalidName" class = "text-danger fs-6"></span>
                </div>

                <div class="col-md-6">

                    <label class="form-label">Mobile Number</label>
                    <input type="numbers" name="phoneNumber" id="phoneNumber" class="form-control form-control-sm" onChange="validatePhoneNumber()">
                    <span id="phoneNumberError" class = "text-danger fs-6"></span>
                    <span id="invalidPhoneNumber" class = "text-danger fs-6"></span>
                    <span class="text-center" style="color:red;">${userContactExists}</span>
                </div>
            </div>

            <div class="row mb-1">
               <div class="col-md-6">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" id="email" class="form-control form-control-sm" onChange="validateEmail()">
                    <span id="emailError" class = "text-danger fs-6"></span>
                    <span id="invalidEmail" class = "text-danger fs-6"></span>
                    <span class="text-center" style="color:red;">${userEmailExists}</span>

               </div>

               <div class="col-md-6">
                    <label class="form-label">Date of Birth</label>
                    <input type="date" name="dateOfBirth" id="dateOfBirth" class="form-control form-control-sm" onChange="validateDob()">
                    <span id="invalidDOB" class = "text-danger fs-6"></span>
               </div>
            </div>

            <div class="row mb-1">
               <div class="col-md-6">
                <label class="form-label">DL Number</label>
                <input type="text" name="dlNumber" id="dlNumber" class="form-control form-control-sm" onChange="validateDlNumber()">
                <span id="invalidDL" class = "text-danger fs-6"></span>
               </div>

            <div class="col-md-6">
                <label class="form-label">Address</label>
                <input type="text" name="address" id="address" class="form-control form-control-sm" onChange="validateAddress()">
                <span id="invalidAddress" class = "text-danger fs-6"></span>
            </div>
           </div>

            <div class="row mb-1">
                <div class="col-md-6">
                <label for="bikeId" class="form-label">Choose Bike</label>
                <select class="form-select" name="bike" id="bikeName" onChange="validateBike()">
                <option value="" disabled selected>Select Bike</option>
                <c:forEach var="getAllBikes" items="${bikesList}">
                <option value="${getAllBikes.bikeName}">${getAllBikes.bikeName}</option>
                </c:forEach>
                </select>
                <span id="bikeError" class = "text-danger fs-6"></span>
                </div>

                <div class="col-md-6">
                <label class="form-label">Branch of Showroom</label>
                <input type="test" class="form-control form-control-sm" id="showroom" name="showroom" readonly/>

                </div>
            </div>

            <div class="row mb-1">
                <div class="col-md-6">
                <label for="bikeId" class="form-label">Schedule Test Drive</label>
                <select class="form-select" name="scheduleRide" id="scheduleRide" onChange="validateScheduleRide()">
                <option value="" disabled selected>Schedule</option>
                <option value="Schedule Today">Schedule Today</option>
                <option value="Schedule Later">Schedule Later</option>
                </select>
                <span id="scheduleError" class = "text-danger fs-6"></span>
                </div>
                </div>
                <!-- Placeholder for schedule-specific fields -->
                <div class="row mb-2" id="scheduleFields" style="display: none;">
                    <!-- Date Field -->
                    <div class="col-md-6" id="dateField">
                        <label class="form-label">Select Date</label>
                        <input type="date" class="form-control form-control-sm" id="scheduleDate" name="scheduleDate" onchange="validateScheduleDate()">
                        <span id="scheduleDateError" class="text-danger fs-6"></span>
                    </div>

                    <!-- Time Slot Field -->
                    <div class="col-md-6" id="timingField">
                        <label class="form-label">Select Timings</label>
                        <select class="form-select form-select-sm" name="scheduleTime" id="scheduleTime" onchange="validateScheduleTime()">
                            <option value="" disabled selected>What is your preferred time slot for a test drive</option>
                            <option value="2 PM - 3 PM">2 PM - 3 PM</option>
                            <option value="3 PM - 4 PM">3 PM - 4 PM</option>
                            <option value="4 PM - 5 PM">4 PM - 5 PM</option>
                        </select>
                        <span id="scheduleTimeError" class="text-danger fs-6"></span>
                    </div>
                </div>


            <div class="mt-2 pt-2 d-grid text-center">
                <button type="submit" id="submitButton" class="btn btn-danger btn-sm">Submit</button>
            </div>
        </form>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
document.getElementById("bikeName").addEventListener("change", function () {
    var bikeIdValue = this.value;

    if (bikeIdValue !== "") {
        var xhttp = new XMLHttpRequest();
        xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/user/bikeName/" + bikeIdValue, true);
        xhttp.send();

        xhttp.onload = function () {
            document.getElementById("showroom").value = this.responseText;
        }

        xhttp.onerror = function () {
            document.getElementById("showroom").value = "Error fetching showroom";
        }
    } else {
        document.getElementById("showroom").value = "";
    }
});

document.getElementById("scheduleRide").addEventListener("change", function () {
    const selectedValue = this.value;
    const scheduleFields = document.getElementById("scheduleFields");
    const dateInput = document.getElementById("scheduleDate");
    const timeInput = document.getElementById("scheduleTime");
    const submitButton = document.getElementById("submitButton");

    if (selectedValue === "Schedule Today") {
        scheduleFields.style.display = "flex";
        dateInput.valueAsDate = new Date();
        dateInput.readOnly = true;
        dateInput.disabled = false;
        timeInput.disabled = false;
        submitButton.innerText = "Schedule Today";
    } else if (selectedValue === "Schedule Later") {
        scheduleFields.style.display = "flex";
        dateInput.value = "";
        dateInput.readOnly = false;
        dateInput.disabled = false;
        timeInput.disabled = false;
        submitButton.innerText = "Schedule Later";
    } else {
        scheduleFields.style.display = "none";
        submitButton.innerText = "Submit";
    }
});

function validateForm(event){

let valid = true;

valid &= validateName()
valid &= validatePhoneNumber();
valid &= validateEmail();
valid &= validateDob();
valid &= validateDlNumber();
valid &= validateAddress();
valid &= validateBike();
valid &= validateScheduleRide();
valid &= validateScheduleDate();
valid &= validateScheduleTime();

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

    var xhttp = new XMLHttpRequest();

    if(phoneNumberValue !== ""){
    xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/phoneNumber/" + phoneNumberValue);
    xhttp.send();


    xhttp.onload = function () {
            document.getElementById("phoneNumberError").innerHTML = this.responseText;
    }
  }

  if(phoneNumberValue.length != 10 || !/^[9876]/.test(phoneNumberValue)){
  document.getElementById("invalidPhoneNumber").innerHTML="Must be 10 digits and start with 9,8,7 or 6.";
  return false;
  }else{
  document.getElementById("invalidPhoneNumber").innerHTML="";
  return true;
  }
}

function validateEmail(){

var email = document.getElementById("email");
var emailIdValue = email.value;
const emailPattern = /^(?!.*\.\.)[a-z0-9.]{6,30}@gmail\.com$/;

var xhttp = new XMLHttpRequest();
    if(emailIdValue !== ""){
    xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/user/email?email=" + emailIdValue);
    xhttp.send();

    xhttp.onload = function () {
            document.getElementById("emailError").innerHTML = this.responseText;

    }
}

if(emailIdValue === ""||emailIdValue.length <=6 || emailIdValue.length > 30 || /[A-Z]/.test(emailIdValue) || !emailPattern.test(emailIdValue)){
document.getElementById("invalidEmail").innerHTML="Must be more than 6 characters and no use of uppercase.";
return false;
}else{
document.getElementById("invalidEmail").innerHTML="";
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

function validateBike() {
    const bikeDropdown = document.getElementById("bikeName");
    const selectedBike = bikeDropdown.value;

    if (!selectedBike) {
        document.getElementById("bikeError").innerHTML = "Please select a bike.";
        return false;
    } else {
        document.getElementById("bikeError").innerHTML = "";
        return true;
    }
}

function validateScheduleRide(){
    const schedule = document.getElementById("scheduleRide");
    const scheduleValue = schedule.value;

    if (!scheduleValue) {
        document.getElementById("scheduleError").innerHTML = "Please select a schedule test drive.";
        return false;
    } else {
        document.getElementById("scheduleError").innerHTML = "";
        return true;
    }
}

document.addEventListener("DOMContentLoaded", function () {
    const today = new Date();
    today.setDate(today.getDate() + 1); // Add 1 day to today's date
    const nextDay = today.toISOString().split("T")[0];
    document.getElementById("scheduleDate").setAttribute("min", nextDay);
});


function validateScheduleDate() {
    const scheduleRideValue = document.getElementById("scheduleRide").value;
    const scheduleDateInput = document.getElementById("scheduleDate");
    const scheduleDateValue = scheduleDateInput.value;

    if (scheduleRideValue === "Schedule Later") {
        if (!scheduleDateValue) {
            document.getElementById("scheduleDateError").innerHTML = "Please select a date.";
            return false;
        }

        const selectedDate = new Date(scheduleDateValue);
        const today = new Date();
        today.setDate(today.getDate() + 1); // Tomorrow

        // Set time to 0 for comparison without time
        selectedDate.setHours(0, 0, 0, 0);
        today.setHours(0, 0, 0, 0);

        if (selectedDate < today) {
            document.getElementById("scheduleDateError").innerHTML = "Please select a date from tomorrow onward.";
            return false;
        } else {
            document.getElementById("scheduleDateError").innerHTML = "";
            return true;
        }
    } else {
        document.getElementById("scheduleDateError").innerHTML = "";
        return true;
    }
}


function validateScheduleTime(){
    const scheduleTime = document.getElementById("scheduleTime");
    const scheduleTimeValue = scheduleTime.value;

    if (!scheduleTimeValue) {
        document.getElementById("scheduleTimeError").innerHTML = "Please select a schedule time.";
        return false;
    } else {
        document.getElementById("scheduleTimeError").innerHTML = "";
        return true;
    }
}


</script>

</body>
</html>



