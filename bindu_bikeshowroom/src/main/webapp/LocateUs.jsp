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
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <!-- Brand Logo -->
        <a class="navbar-brand" href="indexPage">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>

        <!-- Toggler (hamburger menu button) -->
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
            aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Navbar links & dropdowns -->
        <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
            <!-- Center nav items -->
            <div class="d-flex justify-content-center w-100">
                <div class="navbar-nav text-center flex-lg-row flex-column">
                    <a class="nav-link text-light me-lg-1 fw-medium" href="motorcyclePage">Motorcycles</a>
                    <a class="nav-link text-light fw-medium" href="getLocation">Locate Us</a>
                </div>
            </div>


            <!-- Right dropdown -->
            <div class="navbar-nav ms-lg-auto text-center">
                <div class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle text-light fw-semibold" href="#" id="loginDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        Login
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end text-center" aria-labelledby="loginDropdown">
                        <li><a class="dropdown-item" href="adminPage">Admin</a></li>
                        <li><a class="dropdown-item" href="">User</a></li>
                    </ul>
                </div>
                <div class="ms-2">
                   <a class="text-light fw-medium text-decoration-none" href="indexPage">
                   <i class="bi bi-house me-1 fs-4"></i>
                   </a>
                </div>
            </div>
        </div>
    </div>
</nav>

<!-- Content -->
<div class="container mt-5 pt-5">
    <h2 class="text-center mb-4">Our Showrooms</h2>
    <div class="row">
        <c:forEach items="${LocationList}" var="location">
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
