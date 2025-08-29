<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Jobcan - Post a Job</title>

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
	<div class="row justify-content-center">
		<div class="col-md-8 col-lg-6">
			<div class="card">
				<div class="card-body p-4">
					<h2 class="mb-4 text-center fs-3 fw-bold text-primary">Post a New Job</h2>
					<form action="handleForm" method="post">
						<div class="mb-3">
							<label for="postId" class="form-label fw-semibold">Post ID</label>
							<input type="text" class="form-control" id="postId"
								   name="postId" required placeholder="Enter unique post ID">
						</div>

						<div class="mb-3">
							<label for="postProfile" class="form-label fw-semibold">Job Title</label>
							<input type="text" class="form-control" id="postProfile" name="postProfile" required placeholder="e.g., Senior Software Engineer">
						</div>

						<div class="mb-3">
							<label for="postDesc" class="form-label fw-semibold">Job Description</label>
							<textarea class="form-control" id="postDesc" name="postDesc" rows="4" required placeholder="Describe the role, responsibilities, and requirements..."></textarea>
						</div>

						<div class="mb-3">
							<label for="reqExperience" class="form-label fw-semibold">Required Experience (Years)</label>
							<input type="number" class="form-control" id="reqExperience" name="reqExperience" required min="0" placeholder="0">
						</div>

						<div class="mb-4">
							<label for="postTechStack" class="form-label fw-semibold">Tech Stack</label>
							<select multiple class="form-select" id="postTechStack" name="postTechStack" required>
								<option value="Java">Java</option>
								<option value="JavaScript">JavaScript</option>
								<option value="Python">Python</option>
								<option value="C++">C++</option>
								<option value="C#">C#</option>
								<option value="Ruby">Ruby</option>
								<option value="Swift">Swift</option>
								<option value="TypeScript">TypeScript</option>
								<option value="Go">Go</option>
								<option value="Kotlin">Kotlin</option>
								<option value="Rust">Rust</option>
								<option value="PHP">PHP</option>
								<option value="HTML5">HTML5</option>
								<option value="CSS3">CSS3</option>
								<option value="React">React</option>
								<option value="Angular">Angular</option>
								<option value="Vue.js">Vue.js</option>
								<option value="Node.js">Node.js</option>
								<option value="Spring Boot">Spring Boot</option>
								<option value="Django">Django</option>
								<option value="Flask">Flask</option>
								<option value="Express.js">Express.js</option>
								<option value="MongoDB">MongoDB</option>
								<option value="PostgreSQL">PostgreSQL</option>
								<option value="MySQL">MySQL</option>
								<option value="Redis">Redis</option>
								<option value="Docker">Docker</option>
								<option value="Kubernetes">Kubernetes</option>
								<option value="AWS">AWS</option>
								<option value="Azure">Azure</option>
								<option value="Google Cloud">Google Cloud</option>
								<option value="GraphQL">GraphQL</option>
								<option value="REST API">REST API</option>
								<option value="Microservices">Microservices</option>
								<option value="Agile">Agile</option>
								<option value="Scrum">Scrum</option>
								<option value="Git">Git</option>
								<option value="CI/CD">CI/CD</option>
								<option value="Jenkins">Jenkins</option>
								<option value="Jira">Jira</option>
								<option value="Slack">Slack</option>
								<option value="GraphQL">GraphQL</option>
								<option value="Raspberry Pi">Raspberry Pi</option>
								<option value="Arduino">Arduino</option>
								<option value="IoT (Internet of Things)">IoT (Internet of Things)</option>
								<option value="Apache Kafka">Apache Kafka</option>
								<option value="Elasticsearch">Elasticsearch</option>
								<option value="Unity">Unity</option>
								<option value="Game Development">Game Development</option>
							</select>
						</div>

						<button type="submit" class="btn btn-primary">Submit</button>
					</form>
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