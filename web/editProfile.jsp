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

<title>Edit Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow-lg">

        <div class="card-header bg-success text-white">

            <h3 class="text-center">
                Edit Profile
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
                            class="btn btn-success">

                        Search

                    </button>

                </div>

            </form>

            <%
                if(profile != null){
            %>

            <form action="UpdateProfileServlet" method="post">

                <div class="mb-3">

                    <label>Student ID</label>

                    <input type="text"
                           name="studentID"
                           class="form-control"
                           value="<%= profile.getStudentID() %>"
                           readonly>

                </div>

                <div class="mb-3">

                    <label>Name</label>

                    <input type="text"
                           name="name"
                           class="form-control"
                           value="<%= profile.getName() %>">

                </div>

                <div class="mb-3">

                    <label>Programme</label>

                    <input type="text"
                           name="programme"
                           class="form-control"
                           value="<%= profile.getProgramme() %>">

                </div>

                <div class="mb-3">

                    <label>Email</label>

                    <input type="text"
                           name="email"
                           class="form-control"
                           value="<%= profile.getEmail() %>">

                </div>

                <div class="mb-3">

                    <label>Hobbies</label>

                    <input type="text"
                           name="hobbies"
                           class="form-control"
                           value="<%= profile.getHobbies() %>">

                </div>

                <div class="mb-3">

                    <label>Introduction</label>

                    <textarea name="introduction"
                              class="form-control"><%= profile.getIntroduction() %></textarea>

                </div>

                <button type="submit"
                        class="btn btn-success">

                    Update Profile

                </button>

                <a href="viewProfiles.jsp"
                   class="btn btn-primary">

                    View Profiles

                </a>

                <a href="index.html"
                   class="btn btn-secondary">

                    Home

                </a>

            </form>

            <%
                }
            %>

        </div>

    </div>

</div>

</body>
</html>