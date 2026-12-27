
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.ProfileBean"%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile Details</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<%
    ProfileBean profile =
        (ProfileBean) request.getAttribute("profile");

    if (profile == null) {
        response.sendRedirect("index.html");
        return;
    }
%>

<div class="container">

    <div class="header">
        <h1>Profile Submitted Successfully!</h1>
        <p>Your profile has been saved to the database.</p>
    </div>

    <div class="form-card">

        <h2>Student Profile Details</h2>

        <p><strong>Profile ID:</strong>
            <%= profile.getId() %></p>

        <p><strong>Full Name:</strong>
            <%= profile.getName() %></p>

        <p><strong>Student ID:</strong>
            <%= profile.getStudentId() %></p>

        <p><strong>Programme:</strong>
            <%= profile.getProgramme() %></p>

        <p><strong>Email:</strong>
            <%= profile.getEmail() %></p>

        <p><strong>Hobbies:</strong>
            <%= profile.getHobby() %></p>

        <p><strong>Introduction:</strong>
            <%= profile.getBio() %></p>

        <a href="index.html">Back to Profile Form</a>

    </div>

</div>

</body>
</html>
