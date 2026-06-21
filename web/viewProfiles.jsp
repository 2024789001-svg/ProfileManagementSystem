<%@page import="java.util.List"%>
<%@page import="com.profile.bean.ProfileBean"%>
<%@page import="com.profile.dao.ProfileDAO"%>

<%
    List<ProfileBean> list = ProfileDAO.getAllProfiles();
%>

<!DOCTYPE html>
<html>
<head>

    <title>All Profiles</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow-lg">

        <div class="card-header bg-dark text-white">

            <h2 class="text-center mb-0">
                All Profiles
            </h2>

        </div>

        <div class="card-body">

            <a href="index.html"
               class="btn btn-success mb-3">

                Add New Profile

            </a>

            <table class="table table-bordered table-striped table-hover">

                <thead class="table-dark">

                <tr>

                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Action</th>

                </tr>

                </thead>

                <tbody>

                <%
                    for(ProfileBean p : list){
                %>

                <tr>

                    <td><%= p.getStudentID() %></td>

                    <td><%= p.getName() %></td>

                    <td><%= p.getProgramme() %></td>

                    <td><%= p.getEmail() %></td>

                    <td><%= p.getHobbies() %></td>

                    <td>

                        <a href="editProfile.jsp?studentID=<%= p.getStudentID() %>"
                           class="btn btn-primary btn-sm">

                            Edit

                        </a>

                        <a href="DeleteProfileServlet?studentID=<%= p.getStudentID() %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure you want to delete this profile?')">

                            Delete

                        </a>

                    </td>

                </tr>

                <%
                    }
                %>

                </tbody>

            </table>

        </div>

    </div>

</div>

</body>
</html>
