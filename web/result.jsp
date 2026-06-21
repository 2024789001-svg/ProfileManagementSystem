<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Profile Result</title>

    <link rel="stylesheet" type="text/css" href="style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>

<div class="container mt-5">

    <div class="card shadow p-4">

        <h1 class="text-center text-success mb-4">
            User Profile Information
        </h1>

        <table class="table table-bordered">

            <tr>
                <th>Full Name</th>
                <td>${profile.name}</td>
            </tr>

            <tr>
                <th>Student ID</th>
                <td>${profile.studentID}</td>
            </tr>

            <tr>
                <th>Program</th>
                <td>${profile.programme}</td>
            </tr>

            <tr>
                <th>Email</th>
                <td>${profile.email}</td>
            </tr>

            <tr>
                <th>Hobbies</th>
                <td>${profile.hobbies}</td>
            </tr>

            <tr>
                <th>Introduction</th>
                <td>${profile.introduction}</td>
            </tr>

        </table>

    </div>

</div>

</body>
</html>
