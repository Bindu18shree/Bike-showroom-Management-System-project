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

        .exploreBikeBtn{
          width: 100px;
          border-radius: 8px;
        }
    </style>
</head>
<body>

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
                    <li><a class="dropdown-item" href="rescheduleUserTestDrive">Reschedule Test Drive</a></li>
                    <li><a class="dropdown-item" href="logout">Logout</a></li>
                </ul>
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
            <div class="col-12 mb-4">
                <div class="card shadow-sm d-flex flex-row" style="height: 220px; border-radius: 15px; overflow: hidden;">
                    <div style="flex: 0 0 300px;">
                        <img src="downloadLocationImage?fileName=${location.image}" class="img-fluid h-100" style="object-fit: cover; border-top-left-radius: 15px; border-bottom-left-radius: 15px;" alt="${location.showRoomName}">
                    </div>

                    <input type="hidden" name="showroomId" value="${location.id}" />
                    <div class="card-body d-flex flex-column justify-content-center">
                        <h5 class="card-title fw-bold">${location.showRoomName}</h5>
                        <p class="card-text mb-1"><strong>Branch:</strong> ${location.branch}</p>
                        <p class="card-text mb-1"><strong>City:</strong> ${location.city}</p>
                        <p class="card-text mb-2"><strong>Contact number:</strong> ${location.contactNumber}</p>
                        <a href="getBikesByShowroomId?showroomId=${location.id}" class="btn btn-danger btn-sm exploreBikeBtn">Explore Bikes</a>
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
