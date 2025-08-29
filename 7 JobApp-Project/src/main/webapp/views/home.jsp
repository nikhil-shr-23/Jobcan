<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Jobcan - Job Portal</title>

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
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
				aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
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

<div class="hero-section">
	<div class="container">
		<div class="row align-items-center min-vh-100">
			<div class="col-lg-6">
				<h1 class="display-4 fw-bold text-white mb-4">Find Your Dream Job</h1>
				<p class="lead text-white-50 mb-5">Discover amazing opportunities and take your career to the next level with Jobcan.</p>
			</div>
			<div class="col-lg-6">
				<div class="d-grid gap-4">
					<a href="/viewalljobs" class="btn btn-light btn-lg shadow-sm">
						<i class="bi bi-search me-2"></i>Browse All Jobs
					</a>
					<a href="/addjob" class="btn btn-outline-light btn-lg">
						<i class="bi bi-plus-circle me-2"></i>Post a Job
					</a>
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