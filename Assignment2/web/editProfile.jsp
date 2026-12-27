
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.ProfileBean"%>

<%
    ProfileBean p = (ProfileBean) request.getAttribute("profile");

    if (p == null) {
        response.sendRedirect("viewProfiles.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student Profile</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">

    <div class="header">
        <h1>Edit Student Profile</h1>
        <p>Update your personal information</p>
    </div>

    <div class="form-card">

        <h2>Update Information</h2>

        <form action="EditServlet" method="POST">

            <input type="hidden" name="id"
                   value="<%= p.getId() %>">

            <label>Full Name</label>
            <input type="text" name="name"
                   value="<%= p.getName() %>" required>

            <label>Student ID</label>
            <input type="text" name="studentId"
                   value="<%= p.getStudentId() %>" required>

            <label>Email</label>
            <input type="email" name="email"
                   value="<%= p.getEmail() %>" required>

            <label>Programme</label>
            <input type="text" name="programme"
                   value="<%= p.getProgramme() %>" required>

            <label>Hobbies</label>
            <input type="text" name="hobby"
                   value="<%= p.getHobby() %>" required>

            <label>Introduction</label>
            <textarea name="bio" rows="4"
                      required><%= p.getBio() %></textarea>

            <button type="submit">Update Profile</button>

        </form>

        <p><a href="viewProfiles.jsp">Cancel</a></p>

    </div>

</div>

</body>
</html>
