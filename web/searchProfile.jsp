<%@page import="com.profile.bean.ProfileBean"%>
<%@page import="com.profile.dao.ProfileDAO"%>

<%
    String studentID = request.getParameter("studentID");
    ProfileBean profile = null;

    if(studentID != null && !studentID.equals("")){
        profile = ProfileDAO.searchProfile(studentID);
    }
%>

<!DOCTYPE html>
<html>
<head>

<title>Search Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow-lg">

        <div class="card-header bg-primary text-white">

            <h3 class="text-center">
                Search Profile
            </h3>

        </div>

        <div class="card-body">

            <form method="get">

                <div class="input-group mb-3">

                    <input type="text"
                           name="studentID"
                           class="form-control"
                           placeholder="Enter Student ID">

                    <button type="submit"
                            class="btn btn-primary">

                        Search

                    </button>

                </div>

            </form>

            <%
                if(profile != null){
            %>

            <div class="alert alert-success">

                Profile Found Successfully

            </div>

            <table class="table table-bordered">

                <tr>
                    <th>Student ID</th>
                    <td><%= profile.getStudentID() %></td>
                </tr>

                <tr>
                    <th>Name</th>
                    <td><%= profile.getName() %></td>
                </tr>

                <tr>
                    <th>Programme</th>
                    <td><%= profile.getProgramme() %></td>
                </tr>

                <tr>
                    <th>Email</th>
                    <td><%= profile.getEmail() %></td>
                </tr>

                <tr>
                    <th>Hobbies</th>
                    <td><%= profile.getHobbies() %></td>
                </tr>

                <tr>
                    <th>Introduction</th>
                    <td><%= profile.getIntroduction() %></td>
                </tr>

            </table>

            <%
                }
            %>

            <a href="index.html"
               class="btn btn-secondary">

                Back Home

            </a>

        </div>

    </div>

</div>

</body>
</html>