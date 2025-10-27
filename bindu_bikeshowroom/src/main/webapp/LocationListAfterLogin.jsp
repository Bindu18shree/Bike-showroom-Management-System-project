<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Locate Us</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        a:hover {
            color: red !important;
        }
        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke='rgba%28255, 255, 255, 1%29' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E");
        }

        .dropdown-menu .dropdown-item {
            color: black;
            background-color: white;
        }

        .dropdown-menu .dropdown-item:hover {
            color: red;
            background-color: white;
        }

        .dropdown-menu .dropdown-item:active,
        .dropdown-menu .dropdown-item:focus {
            color: red;
            background-color: white;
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

  <!-- Right Offcanvas Admin Menu with reduced width -->
    <div class="offcanvas offcanvas-end" tabindex="-1" id="adminMenu" aria-labelledby="adminMenuLabel">

      <div class="offcanvas-body mt-2">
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

<!-- Content -->
<div class="container mt-5 pt-5">
    <h2 class="text-center mb-4">Our Showrooms</h2>
    <div class="row">
        <c:forEach items="${LocationListAfterLogin}" var="location">
            <!-- Change from col-md-4 to col-md-3 to fit 4 cards per row -->
            <div class="col-md-3 mb-4">
                <div class="card shadow-sm" style="height: 350px;">
                    <img src="downloadLocationImage?fileName=${location.image}" class="card-img-top" alt="${location.branch}" style="height: 200px; object-fit: cover;">
                    <div class="card-body" style="height: 100px; overflow: hidden;">
                        <h5 class="card-title">${location.showRoomName}</h5>
                        <p class="card-text">
                             ${location.branch} <br>
                             ${location.city} -
                             ${location.pincode} <br>
                             ${location.contactNumber}
                        </p>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>


<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
