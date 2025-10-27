<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Landing Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<style>
body {
   background: url('https://www.royalenfield.com/content/dam/royal-enfield/india/login/login-banner.webp') no-repeat center center/cover;
   height: 100vh;
        }

   .form-container {
       margin-top: 100px; /* Adjust this value as needed */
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

           .navbar .rounded-circle {
                        object-fit: cover;

                   }
</style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="indexPage">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>

        <!-- Centered Nav Links -->
                <div class="mx-auto d-flex gap-4">
                    <a class="nav-link text-light fw-medium" href="exploreShowroom" style="font-size: 1rem;">Locate Us</a>
                    <a class="nav-link text-light fw-medium" href="signInResponse" style="font-size: 1rem;">Home</a>
                </div>

        <!-- Profile Dropdown on the right -->
        <div class="d-flex align-items-center">
            <div class="dropdown">
                <a href="#" class="text-light text-decoration-none dropdown-toggle d-flex align-items-center" role="button" id="profileDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                    <c:choose>
                        <c:when test="${not empty sessionScope.pic}">
                            <img src="downloadUserProfileImage?fileName=${sessionScope.pic}" class="rounded-circle me-2" width="30" height="30" alt="Profile">
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-person-circle fs-4 me-2 text-light"></i>
                        </c:otherwise>
                    </c:choose>
                    <span class="text-light small fw-medium">${sessionScope.email}</span>
                </a>
                <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileDropdown">
                    <li><a class="dropdown-item" href="getByUserEmail?userEmail=${sessionScope.email}">My Profile</a></li>
                    <li><a class="dropdown-item" href="logout">Logout</a></li>
                </ul>
            </div>
        </div>

    </div>
</nav>

<div class="container form-container mt-5 pt-5">
    <div class="card rounded-1 mx-auto p-3 w-50">
        <h5 class="text-center pb-2 w-50 mx-auto" style="border-bottom: 3px solid red;">Reschedule Test Drive</h5>
            <span class="text-center" style="color:green">${updatedReschedule}</span>
            <span class="text-center" style="color:red">${notUpdatedReschedule}</span>
        <form action="userReschedule" method="post" onsubmit="return validateForm(event)">

           <input type="hidden" name="id" value="${userDetails.getId()}">

           <div class="mb-3 text-center">
           <label class="form-label">Email</label>
           <input type="text" name="email" id="email" value="${sessionScope.email}" class="form-control form-control-sm w-75 mx-auto border border-1 border-danger rounded-0" readonly>
           </div>


            <div class="mb-3 text-center">
                <label for="bikeId" class="form-label">Choose Bike</label>
                <select class="form-select form-select-sm w-75 mx-auto border border-1 border-danger rounded-0" name="bike" id="bikeName" onchange="validateBike()">
                    <option value="" disabled selected>Select Bike</option>
                    <c:forEach var="getAllBikes" items="${bikesList}">
                        <option value="${getAllBikes.bikeName}">${getAllBikes.bikeName}</option>
                    </c:forEach>
                </select>
                <span id="bikeError" class="text-danger fs-6"></span>
            </div>


            <div class="mb-3 text-center">
                <label class="form-label">Branch of Showroom</label>
                <input type="text" class="form-control form-control-sm w-75 mx-auto border border-1 border-danger rounded-0" id="showroom" name="showroom" readonly />
            </div>


            <!-- Date Field -->
            <div class="mb-3 text-center">
                <label class="form-label">Select Date</label>
                <input type="date" class="form-control form-control-sm w-75 mx-auto border border-1 border-danger rounded-0" id="scheduleDate" name="scheduleDate" onchange="validateScheduleDate()">
                <span id="scheduleDateError" class="text-danger fs-6"></span>
            </div>

            <!-- Time Field -->
            <div class="mb-3 text-center">
                <label class="form-label">Select Timings</label>
                <select class="form-select form-select-sm w-75 mx-auto border border-1 border-danger rounded-0" name="scheduleTime" id="scheduleTime" onchange="validateScheduleTime()">
                    <option value="" disabled selected>Choose a time slot</option>
                    <option value="2 PM - 3 PM">2 PM - 3 PM</option>
                    <option value="3 PM - 4 PM">3 PM - 4 PM</option>
                    <option value="4 PM - 5 PM">4 PM - 5 PM</option>
                </select>
                <span id="scheduleTimeError" class="text-danger fs-6"></span>
            </div>

            <!-- Submit Button -->
            <div class="text-center mt-3">
                <button type="submit" id="submitButton" class="btn btn-danger btn-sm">Reschedule Test Drive</button>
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

function validateForm(event){

let valid = true;

valid &= validateBike();
valid &= validateScheduleDate();
valid &= validateScheduleTime();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

document.addEventListener("DOMContentLoaded", function () {
    const today = new Date();
    today.setDate(today.getDate() + 1); // Add 1 day to today's date
    const nextDay = today.toISOString().split("T")[0];
    document.getElementById("scheduleDate").setAttribute("min", nextDay);
});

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


function validateScheduleDate() {
    const scheduleDateInput = document.getElementById("scheduleDate");
    const scheduleDateValue = scheduleDateInput.value;

    if (!scheduleDateValue) {

            document.getElementById("scheduleDateError").innerHTML = "Please select a date.";
            return false;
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



