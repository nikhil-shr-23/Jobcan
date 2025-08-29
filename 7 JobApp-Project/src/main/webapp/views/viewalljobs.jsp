<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jobcan - All Jobs</title>
    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet"
            integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
            crossorigin="anonymous">
    <link rel="stylesheet" type="text/css" href="style.css">
    <link rel="stylesheet" type="text/css" href="style1.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand fs-3 fw-bold text-primary" href="#">Jobcan</a>
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link text-dark" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link text-dark" href="viewalljobs">All Jobs</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fs-2 fw-bold text-white mb-0">Available Jobs</h2>
                <a href="/addjob" class="btn btn-light">
                    <i class="bi bi-plus-circle me-2"></i>Post New Job
                </a>
            </div>
        </div>
    </div>

    <div class="row">
        <c:forEach var="jobPost" items="${jobPosts}">
            <div class="col-lg-6 col-xl-4 mb-4">
                <div class="job-card">
                    <div class="job-title">${jobPost.postProfile}</div>
                    <div class="job-company">Post ID: ${jobPost.postId}</div>
                    <div class="job-description mb-3">
                        <strong>Description:</strong><br>
                        ${jobPost.postDesc}
                    </div>
                    <div class="row mb-3">
                        <div class="col-6">
                            <small class="text-muted">Experience Required:</small>
                            <div class="fw-semibold">${jobPost.reqExperience} years</div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <small class="text-muted">Tech Stack:</small>
                        <div class="mt-2">
                            <c:forEach var="tech" items="${jobPost.postTechStack}">
                                <span class="badge bg-primary me-1 mb-1">${tech}</span>
                            </c:forEach>
                        </div>
                    </div>
                    <div class="text-end">
                        <button class="btn btn-outline-primary btn-sm">Apply Now</button>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <c:if test="${empty jobPosts}">
        <div class="row">
            <div class="col-12">
                <div class="text-center py-5">
                    <div class="text-white-50 mb-3">
                        <i class="bi bi-briefcase" style="font-size: 3rem;"></i>
                    </div>
                    <h4 class="text-white mb-2">No jobs available</h4>
                    <p class="text-white-50">Be the first to post a job opportunity!</p>
                    <a href="/addjob" class="btn btn-light">
                        <i class="bi bi-plus-circle me-2"></i>Post Your First Job
                    </a>
                </div>
            </div>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>