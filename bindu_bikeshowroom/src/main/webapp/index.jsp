<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Landing Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar a:hover {
            color: red !important;
        }

        /* Default carousel image settings */
        .carousel-item img {
            object-fit: cover;
            width: 100%;
            height: 100vh;
        }

        /* For tablets (landscape and below) */
        @media (max-width: 991.98px) {
            .carousel-item img {
                height: 80vh;
            }
        }

        /* For small devices (phones) */
        @media (max-width: 767.98px) {
            .carousel-item img {
                height: 60vh;
            }
        }

        /* For extra small devices */
        @media (max-width: 575.98px) {
            .carousel-item img {
                height: 50vh;
            }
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
                        <li><a class="dropdown-item" href="userSignInPage">User</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</nav>

<!-- Carousel -->
<div id="carouselExampleAutoplaying" class="carousel slide" data-bs-ride="carousel">
    <div class="carousel-inner">
        <div class="carousel-item active">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/home/apparel/desktop/royal-enfield-x-alpinestar.jpg" class="d-block w-100 pt-5 mt-4" alt="...">

        </div>
        <div class="carousel-item">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/images/29-04-25/gt-cup-25-1.jpg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
        <div class="carousel-item">
            <img src="https://d3qcs6cwduhvzs.cloudfront.net/gudsho-upload-new_thumbnail_images/11-04-2025/1744370498005-blob.jpg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
        <div class="carousel-item">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/motorcycles/shotgun-650/desktop/royal-enfield-wingman.jpg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
        <div class="carousel-item">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/motorcycles/himalayan/home/desktop/himalayan-home-motorcycle.jpg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
        <div class="carousel-item">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/bullet/bullet-350.jpeg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
        <div class="carousel-item">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/shotgun-650/landing/desktop/shotgun-650-motorcycle.jpg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
        <div class="carousel-item">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/wingman/himalayan-wingman-home.jpg" class="d-block w-100 pt-5 mt-4" alt="...">
        </div>
    </div>
    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleAutoplaying" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleAutoplaying" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
