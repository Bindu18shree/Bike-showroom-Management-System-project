<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: url('https://www.royalenfield.com/content/dam/re-aom/new-assets/gif/1512x982.gif') no-repeat center center/cover;
            height: 100vh;
        }

        .navbar .rounded-circle {
            object-fit: cover;
        }

        .navbar .nav-link {
            transition: color 0.3s ease;
        }

        .navbar .nav-link:hover {
            color: #ff3f2e !important;
        }

        .dropdown-menu .dropdown-item:hover {
            background-color: #ffffff;
            color: #ff3f2e;
        }
    </style>


</head>
<body class="d-flex justify-content-center align-items-center">
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="indexPage">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>

        <!-- Centered Link -->
        <div class="mx-auto">
            <a class="nav-link text-light fw-medium" href="exploreShowroom">Locate Us</a>
        </div>

        <!-- Profile Dropdown on the right -->
        <div class="d-flex align-items-center">
            <!-- Profile Icon with Dropdown -->
            <div class="dropdown d-flex align-items-center">
                <!-- Profile Icon -->
                <a href="#" class="text-light text-decoration-none dropdown-toggle d-flex align-items-center" role="button" id="profileDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                    <c:choose>
                        <c:when test="${not empty pic}">
                            <img src="downloadUserProfileImage?fileName=${pic}" class="rounded-circle me-2" width="30" height="30" alt="Profile">
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-person-circle fs-4 me-2 text-light"></i>
                        </c:otherwise>
                    </c:choose>
                    <span class="text-light small">${email}</span>
                </a>

                <!-- Dropdown Menu -->
                <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileDropdown">
                    <li><a class="dropdown-item" href="getByUserEmail?userEmail=${email}">My Profile</a></li>
                    <li><a class="dropdown-item" href="rescheduleUserTestDrive">Reschedule Test Drive</a></li>
                    <li><a class="dropdown-item" href="indexPage">Logout</a></li>

                </ul>
            </div>
        </div>

    </div>
</nav>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
