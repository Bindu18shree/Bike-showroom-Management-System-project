<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Motorcycles</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>

        .navbar a:hover {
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
        body {
            background-color: #000;
            color: #fff;
            font-family: sans-serif;
        }
        .bike-card {
            position: relative;
            overflow: hidden;
        }
        .bike-card img {
            object-fit: cover;
            height: 250px;
            transition: transform 0.3s ease;
        }
        .bike-card:hover img {
            transform: scale(1.05);
        }
        .bike-overlay {
            background: rgba(0, 0, 0, 0.5);
            position: absolute;
            bottom: 0;
            width: 100%;
            padding: 10px;
        }
        .bike-title {
            font-size: 18px;
            font-weight: 600;
        }
        .bike-buttons {
            margin-top: 5px;
        }
        .bike-buttons .btn {
            font-size: 14px;
            padding: 4px 10px;
            margin-right: 5px;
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
            <a class="nav-link text-light fw-medium" href="getLocation">Locate Us</a>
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

<!-- Page Content -->
<div class="container mt-5 pt-5">
<div class="mb-3 bg-tertiary">
<h4 class="text-center text-light fs-6 fw-semibold">Motorcycles</h4>
</div>
    <div class="row g-2">
        <c:forEach items="${bikesListForAdmin}" var="bike">
            <div class="col-md-4 mb-1">
                <div class="bike-card">
                    <div id="carousel${bike.id}" class="carousel slide" data-bs-ride="carousel">
                        <div class="carousel-inner">
                            <c:forEach var="image" items="${bike.bikeImages}" varStatus="loop">
                                <div class="carousel-item ${loop.first ? 'active' : ''}">
                                    <img src="downloadLocationImage?fileName=${image}" class="d-block w-100" alt="Bike Image">
                                </div>
                            </c:forEach>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#carousel${bike.id}" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="visually-hidden">Previous</span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#carousel${bike.id}" data-bs-slide="next">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="visually-hidden">Next</span>
                        </button>
                    </div>
                    <div class="bike-overlay text-white text-center">
                        <div class="bike-title">${bike.bikeName}</div>
                        <div class="bike-buttons mt-2">
                            <button class="btn btn-danger" type="button" data-bs-toggle="collapse" data-bs-target="#details${bike.id}">
                                View Details
                            </button>
                        </div>
                        <div class="collapse mt-2 text-start bg-white text-dark p-3 rounded" id="details${bike.id}">
                            <p class="card-text mb-0 fs-6 fw-semibold">
                                Engine Capacity: ${bike.engineCapacity} cc<br>
                                Mileage: ${bike.mileage} kmpl<br>
                                Kerb weight: ${bike.kerbWeight} kg<br>
                                Fuel tank capacity: ${bike.fuelTankCapacity} L<br>
                                Price: ${bike.price}
                            </p>
                        </div>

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
