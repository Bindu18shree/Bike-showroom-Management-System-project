<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Assign Bike to Showroom</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: url('https://www.royalenfield.com/content/dam/royal-enfield/shotgun-650/landing/desktop/shotgun-650-motorcycle.jpg') no-repeat center center/cover;
            height: 100vh;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <a class="navbar-brand" href="#">
            <img src="https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="Logo">
        </a>
        <div class="d-flex">
            <div class="me-2">
                <a class="text-light fst-normal text-decoration-none" href="adminPage">Admin</a>
            </div>
        </div>
    </div>
</nav>

<!-- Main Form -->
<div class="container mt-5 pt-5">
    <div class="card rounded-1 mx-auto p-5 w-75">
    <span class="text-center" style="color:green;">${message}</span>
    <span class="text-center" style="color:green;">${error}</span>
    <span class="text-center" style="color:green;">${bikesAssignedComplete}</span>
        <h5 class="text-center">Assign Bike to Showroom</h5>
        <form action="assignBike" method="post">
            <input type="hidden" name="bikeId" value="${bike.id}"/>
            <input type="hidden" name="bikeName" value="${bike.bikeName}"/>

            <div class="mb-3">
                <label for="showroomId" class="form-label">Select Showroom:</label>
                <select class="form-select" name="showroomId" id="showroomId" required>
                    <option value="">Select Showroom to assign bike</option>
                    <c:forEach items="${showroomsWithUnassignedBike}" var="showroom">
                        <option value="${showroom.id}">${showroom.branch}</option>
                    </c:forEach>
                </select>
                <span id="bikeLimitExceeds"  class = "text-danger fs-6"></span>
                <span id="bikeLimitExceeded"  class = "text-danger fs-6"></span>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-danger">Assign</button>
            </div>
        </form>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
