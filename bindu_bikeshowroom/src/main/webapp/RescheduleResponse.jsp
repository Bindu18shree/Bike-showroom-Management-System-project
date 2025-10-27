<%@ page language="java" contentType="text/html; charset=US-ASCII" pageEncoding="US-ASCII"%>
<%@ page isELIgnored = "false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
       body {
      background: url('https://www.royalenfield.com/content/dam/royal-enfield/india/login/login-banner.webp') no-repeat center center/cover;
      height: 100vh;
            }
      .small-icon {
         width: 80px;
         height: auto;
         transition: transform 0.3s ease, box-shadow 0.3s ease, filter 0.3s ease;
      }
      .d-inline-block:hover .small-icon {
          box-shadow: 0 0 10px 2px rgba(0, 0, 0, 0.6);
          transform: scale(1.05);
      }

    </style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg bg-black fixed-top">
    <div class="container">
        <a class="navbar-brand" href="#">
            <img src="	https://www.royalenfield.com/content/dam/royal-enfield/india/logos/logo.svg" width="150" height="50" alt="xworkz">
        </a>
        <div class="ms-auto d-flex align-items-center">
            <a class="text-light fst-normal text-decoration-none me-3" href="adminPage">Admin</a>
            <a class="btn btn-danger text-light fst-normal text-decoration-none rounded-2" href="user">Book test drive</a> &nbsp &nbsp
            <a class="btn btn-danger text-light fst-normal text-decoration-none rounded-2" href="followUp">Follow up user</a>

        </div>
    </div>
</nav>

    <div class="text-center mt-5 pt-5">
        <h5 class="text-light">${msg}</h5>
    </div>
    <div class="text-center mt-5 pt-5">
            <h5 class="text-light">${userNotSaved}</h5>
        </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
