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
    </style>
</head>
<body>

<!-- Navigation Bar -->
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
                    <a class="nav-link dropdown-toggle text-light fw-medium" href="#" id="loginDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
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

<!-- Page Content -->
<div class="container mt-5 pt-5">
<div class="mb-3 bg-tertiary">
<h4 class="text-center text-light fs-6 fw-semibold">Motorcycles</h4>
</div>
    <div class="row g-2">
        <c:forEach items="${bikesList}" var="bike">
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
