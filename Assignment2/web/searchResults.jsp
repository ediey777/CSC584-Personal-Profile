
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.profile.ProfileBean"%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="container">

    <div class="header">
        <h1>Search Student Profiles</h1>
        <p>Search results from the database</p>
    </div>

    <div class="form-card">

        <h2>Search Results</h2>

        <p>
            Search keyword:
            <strong><%= request.getAttribute("keyword") %></strong>
        </p>

        <%
            List<ProfileBean> profiles =
                (List<ProfileBean>) request.getAttribute("profiles");

            if (profiles != null && !profiles.isEmpty()) {
        %>

        <div style="overflow-x:auto;">
            <table style="width:100%; border-collapse:collapse;">

                <tr style="background:#1e4770; color:white;">
                    <th>ID</th>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Programme</th>
                    <th>Hobby</th>
                </tr>

                <%
                    for (ProfileBean p : profiles) {
                %>

                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getStudentId() %></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getEmail() %></td>
                    <td><%= p.getProgramme() %></td>
                    <td><%= p.getHobby() %></td>
                </tr>

                <%
                    }
                %>

            </table>
        </div>

        <%
            } else {
        %>

        <p>No matching profiles found.</p>

        <%
            }
        %>

        <br>

        <a href="viewProfiles.jsp">View All Profiles</a>
        |
        <a href="index.html">Add New Profile</a>

    </div>

</div>

</body>
</html>
