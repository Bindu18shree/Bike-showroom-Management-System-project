<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
      background-color: #fff;
    }

    .navbar {
      z-index: 1050;
      background-color: #000 !important;
      border-bottom: 1px solid #333;
    }

    .navbar .nav-link {
      transition: color 0.3s ease;
    }

    .navbar .nav-link:hover {
      color: #ff3f2e !important;
    }

    .navbar-toggler-icon {
      background-image: url("data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke='rgba%28255, 255, 255, 1%29' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E");
    }

    .card-box {
      padding: 20px;
      background-color: #fff;
      border-radius: 12px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      text-align: center;
      margin: 10px 0;
      animation: fadeInUp 1s ease forwards;
      opacity: 0;
    }

    .card-icon {
      font-size: 32px;
      color: red;
    }

    .card-title {
      margin-top: 10px;
      font-size: 20px;
      font-weight: 600;
    }

    .card-value {
      font-size: 26px;
      font-weight: bold;
      color: #333;
    }

    @keyframes fadeInUp {
      0% {
        transform: translateY(30px);
        opacity: 0;
      }
      100% {
        transform: translateY(0);
        opacity: 1;
      }
    }

    .card-box:nth-child(1) { animation-delay: 0.2s; }
    .card-box:nth-child(2) { animation-delay: 0.4s; }
    .card-box:nth-child(3) { animation-delay: 0.6s; }

    .main-content {
      padding: 100px 30px 30px;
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
      <h5 class="offcanvas-title" id="adminMenuLabel">Admin Menu</h5>
      <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    </div>
    <div class="offcanvas-body mt-2">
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

  <!-- Main Content -->
  <div class="main-content">
    <div class="container">

      <!-- Row 1 -->
      <div class="row justify-content-center">
        <div class="col-md-4 mb-4">
          <div class="card-box">
            <div class="card-icon"><i class="bi bi-bicycle"></i></div>
            <div class="card-title">Total Bikes</div>
            <div class="card-value">${totalBikes}</div>
          </div>
        </div>
        <div class="col-md-4 mb-4">
          <div class="card-box">
            <div class="card-icon"><i class="bi bi-shop-window"></i></div>
            <div class="card-title">Total Showrooms</div>
            <div class="card-value">${totalShowrooms}</div>
          </div>
        </div>
      </div>

      <!-- Row 2 -->
      <div class="row justify-content-center">
        <div class="col-md-4 mb-4">
          <div class="card-box">
            <div class="card-icon"><i class="bi bi-people"></i></div>
            <div class="card-title">Total Users</div>
            <div class="card-value">${totalUsers}</div>
          </div>
        </div>
      </div>

    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
