<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Select Bike</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: url('https://www.royalenfield.com/content/dam/royal-enfield/shotgun-650/landing/desktop/shotgun-650-motorcycle.jpg') no-repeat center center/cover;
            height: 100vh;
        }
        .card {
            background-color: white;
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


<!-- Bike Selection Card -->
<div class="container mt-5 pt-5">
    <div class="card mx-auto p-4 mt-5 rounded-2 w-50">
        <h4 class="text-center text-dark mb-4">Select a Bike to Assign</h4>

        <form action="assignBikeForm" method="get" onsubmit = "return validateForm(event)">
            <div class="mb-3">
                <label for="bikeId" class="form-label">Choose Bike</label>
                <select class="form-select" name="bikeId" id="bikeName">
                    <option value="" disabled selected>Select Bike</option>
                    <c:forEach var="getAllBikes" items="${bikes}">
                        <option value="${getAllBikes.id}">${getAllBikes.bikeName}</option>
                    </c:forEach>
                </select>
                <span id="bikeExists"  class = "text-danger fs-6"></span>
            </div>
            <div class="text-center">
                <button type="submit" id= "submitButton" class="btn btn-danger">Assign</button>
            </div>
        </form>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.getElementById("bikeName").addEventListener("change", validateBike);

    function validateForm(event) {
        event.preventDefault(); // prevent immediate form submit

        const bikeSelect = document.getElementById("bikeName");
        const selectedOption = bikeSelect.options[bikeSelect.selectedIndex].text;

        if (selectedOption === "Select Bike") {
            document.getElementById("bikeExists").innerText = "Please select a bike to assign.";
            return;
        }

        const xhttp = new XMLHttpRequest();
        xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/showroom/bikeName/" + selectedOption, true);

        xhttp.onload = function () {
            const response = this.responseText.trim();
            document.getElementById("bikeExists").innerHTML = response;

            if (response === "") {
                // Submit the form only if the bike is not already assigned
                document.querySelector("form").submit();
            }
        };

        xhttp.send();
    }

    function validateBike() {
        const bikeSelect = document.getElementById("bikeName");
        const selectedOption = bikeSelect.options[bikeSelect.selectedIndex].text;

        if (selectedOption === "Select Bike") {
            document.getElementById("bikeExists").innerText = "";
            return;
        }

        const xhttp = new XMLHttpRequest();
        xhttp.open("GET", "http://localhost:8080/bindu_bikeshowroom/showroom/bikeName/" + selectedOption, true);
        xhttp.onload = function () {
            document.getElementById("bikeExists").innerText = this.responseText.trim();
        };
        xhttp.send();
    }
</script>

</body>
</html>
