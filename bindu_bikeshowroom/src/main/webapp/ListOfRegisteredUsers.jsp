<%@ page language="java" contentType="text/html; charset=US-ASCII"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Registered Users</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: url('https://www.royalenfield.com/content/dam/royal-enfield/india/login/login-banner.webp') no-repeat center center/cover;
            height: 100vh;
        }

        .table-container {
            background-color: rgba(255, 255, 255, 0.85);
            border-radius: 12px;
            padding: 20px;
        }

        th, td {
            vertical-align: middle !important;
        }

        .navbar-brand img {
            width: 150px;
            height: 50px;
        }

        .hidden {
            display: none;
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

<!-- Page Content -->
<div class="container mt-5 pt-5">
    <h4 class="text-center mt-3 text-light">List of Registered Users</h4>
<!-- Search Bar -->
<div class="d-flex justify-content-start mb-3">
    <div class="input-group" style="max-width: 300px;">
        <input type="text" id="dateSearch" class="form-control" placeholder="Search by Scheduled Date (YYYY-MM-DD)">
        <a onclick="filterByDate()" class="input-group-text bg-white" style="padding: 6px 10px; cursor: pointer;">
            <img src="https://static.thenounproject.com/png/4009566-200.png" style="width: 18px; height: 18px;" alt="Search">
        </a>
    </div>
</div>

    <div class="table-responsive mt-4 table-container">

        <table class="table table-bordered border border-2 border-danger">
            <thead>
                <tr>
                    <th class="text-danger">Sl. No.</th>
                    <th class="text-danger hidden">Id</th>
                    <th class="text-danger">Name</th>
                    <th class="text-danger">Mobile Number</th>
                    <th class="text-danger">Email</th>
                    <th class="text-danger">DL Number</th>
                    <th class="text-danger">Bike</th>
                    <th class="text-danger">Showroom</th>
                    <th class="text-danger">Scheduled Date</th>
                    <th class="text-danger">Scheduled Time</th>
                     <th class="text-danger">Reason</th>
                    <th class="text-danger">Follow Up</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="getAllUsers" items="${usersList}" varStatus="status">
                    <tr class="table-secondary">
                        <td>${status.index + 1}</td>
                        <td class="hidden">${getAllUsers.getId()}</td>
                        <td>${getAllUsers.getName()}</td>
                        <td>${getAllUsers.getPhoneNumber()}</td>
                        <td>${getAllUsers.getEmail()}</td>
                        <td>${getAllUsers.getDlNumber()}</td>
                        <td>${getAllUsers.getBike()}</td>
                        <td>${getAllUsers.getShowroom()}</td>
                        <td>${getAllUsers.getScheduleDate()}</td>
                        <td>${getAllUsers.getScheduleTime()}</td>
                        <td>${getAllUsers.getReason()}</td>

                        <td>
                            <a href="reschedule?id=${getAllUsers.getId()}" class="text-danger fw-bold">Reschedule</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div class="d-flex justify-content-center mb-3">
            <a class="btn btn-danger" href="index.jsp" role="button">Back</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
function filterByDate() {
        const input = document.getElementById("dateSearch").value.toLowerCase();
        const rows = document.querySelectorAll("tbody tr");

        rows.forEach(row => {
            const dateCell = row.children[8]; // Scheduled Date column index
            const dateText = dateCell.textContent.toLowerCase();

            if (dateText.includes(input)) {
                row.style.display = "";
            } else {
                row.style.display = "none";
            }
        });
    }

</script>
</body>
</html>
