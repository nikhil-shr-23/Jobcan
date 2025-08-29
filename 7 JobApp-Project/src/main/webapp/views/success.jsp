<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="com.telusko.JobApp.model.JobPost" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Jobcan - Job Posted Successfully</title>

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
                <li class="nav-item">
                    <a class="nav-link text-dark" href="home">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-dark" href="viewalljobs">All Jobs</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<%
    JobPost myJobPost = (JobPost) request.getAttribute("jobPost");
%>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="text-center mb-5">
                <div class="alert alert-success">
                    <h4 class="alert-heading mb-2">
                        <i class="bi bi-check-circle me-2"></i>Job Posted Successfully!
                    </h4>
                    <p class="mb-0">Your job has been added to our platform and is now visible to potential candidates.</p>
                </div>
            </div>

            <div class="card">
                <div class="card-body p-4">
                    <h3 class="card-title text-primary mb-4">Job Details</h3>
                    
                    <div class="row mb-4">
                        <div class="col-md-6">
                            <div class="job-title"><%= myJobPost.getPostProfile() %></div>
                            <div class="job-company">Post ID: <%= myJobPost.getPostId() %></div>
                        </div>
                        <div class="col-md-6 text-md-end">
                            <span class="badge bg-success fs-6">Active</span>
                        </div>
                    </div>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-muted mb-2">Description</h6>
                        <p class="job-description"><%= myJobPost.getPostDesc() %></p>
                    </div>

                    <div class="row mb-4">
                        <div class="col-md-6">
                            <h6 class="fw-semibold text-muted mb-2">Experience Required</h6>
                            <div class="fw-semibold"><%= myJobPost.getReqExperience() %> years</div>
                        </div>
                    </div>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-muted mb-2">Tech Stack</h6>
                        <div class="mt-2">
                            <% for (String tech : myJobPost.getPostTechStack()) { %>
                                <span class="badge bg-primary me-1 mb-1"><%= tech %></span>
                            <% } %>
                        </div>
                    </div>

                    <div class="d-flex gap-3">
                        <a href="/viewalljobs" class="btn btn-primary">
                            <i class="bi bi-eye me-2"></i>View All Jobs
                        </a>
                        <a href="/addjob" class="btn btn-outline-primary">
                            <i class="bi bi-plus-circle me-2"></i>Post Another Job
                        </a>
                        <a href="/home" class="btn btn-light">
                            <i class="bi bi-house me-2"></i>Go Home
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>