<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Landing Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
   background: url('https://www.royalenfield.com/content/dam/royal-enfield/india/login/login-banner.webp') no-repeat center center/cover;
   height: 100vh;
        }

   .form-container {
       margin-top: 100px; /* Adjust this value as needed */
   }
</style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <a class="navbar-brand" href="#">
            <img src="	https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>
        <div class="d-flex">
            <div class="me-2">
                <a class="text-light fst-normal text-decoration-none"
                   href="">Admin</a>
            </div>
        </div>
    </div>
</nav>

<div class="container form-container mt-5 pt-5">
    <div class="card rounded-1 mx-auto p-3 w-50">
        <h5 class="text-center pb-2 w-50 mx-auto" style="border-bottom: 3px solid red;">Reschedule Test Drive</h5>
            <span class="text-center" style="color:green">${msg} ${userRegisteredName} ${userSaved}</span>
            <span class="text-center" style="color:red">${userNotSaved}</span>
        <form action="rescheduleTestDrive" method="post" onsubmit="return validateForm(event)">

           <input type="hidden" name="id" value="${userId}">
            <!-- Reason Field -->
            <div class="mb-3 text-center">
                <label class="form-label">Reason</label>
                <input type="text" name="reason" id="reason" class="form-control form-control-sm w-75 mx-auto border border-1 border-danger rounded-0" oninput="validateReason()">
                <span id="invalidReason" class="text-danger fs-6"></span>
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

function validateForm(event){

let valid = true;

valid &= validateReason()
valid &= validateScheduleDate();
valid &= validateScheduleTime();

if(!valid){
   event.preventDefault();
}else{
return valid;
}

}

function validateReason() {

    var reason = document.getElementById("reason");
    var reasonValue = reason.value;

    if(reasonValue === "" || reasonValue.length>30){
        document.getElementById("invalidReason").innerHTML="Please enter the reason";
        return false;
        }else{
        document.getElementById("invalidReason").innerHTML="";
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



