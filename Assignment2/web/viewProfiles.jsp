
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.profile.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
    <title>View All Profiles</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/style.css">

    <style>
        .table-container {
            overflow-x: auto;
            margin-top: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #1e4770;
            color: white;
        }

        tr:nth-child(even) {
            background: #f2f2f2;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1>Student Profile Management</h1>
        <p>All Registered Student Profiles</p>
    </div>

    <div class="form-card">

        <h2>View All Profiles</h2>
        
        
            <form action="SearchServlet" method="GET">

                <input type="text"
                       name="keyword"
                       placeholder="Enter Name or Student ID"
                       required>

                <button type="submit">Search Profile</button>

            </form>

            <br>


        <div class="table-container">

            <table>
                <tr>
                    <th>ID</th>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Programme</th>
                    <th>Hobby</th>
                    <th>Bio</th>
                    <th>Action</th>
                </tr>

                <%
                    String sql = "SELECT * FROM profiles ORDER BY ID";

                    try (Connection conn =
                            DBConnection.getConnection();
                         PreparedStatement ps =
                            conn.prepareStatement(sql);
                         ResultSet rs = ps.executeQuery()) {

                        boolean hasRecords = false;

                        while (rs.next()) {
                            hasRecords = true;
                %>

                <tr>
                    <td><%= rs.getInt("ID") %></td>
                    <td><%= rs.getString("STUDENT_ID") %></td>
                    <td><%= rs.getString("NAME") %></td>
                    <td><%= rs.getString("EMAIL") %></td>
                    <td><%= rs.getString("PROGRAMME") %></td>
                    <td><%= rs.getString("HOBBY") %></td>
                    <td><%= rs.getString("BIO") %></td>
                    
                <td>
                    <a href="EditServlet?id=<%= rs.getInt("ID") %>">
                        Edit
                    </a>

                    <form action="DeleteServlet" method="POST"
                          style="display:inline;"
                          onsubmit="return confirm('Are you sure you want to delete this profile?');">

                        <input type="hidden" name="id"
                               value="<%= rs.getInt("ID") %>">

                        <button type="submit"
                                style="background:#dc3545;">
                            Delete
                        </button>

                    </form>
                </td>

                </tr>

                <%
                        }

                        if (!hasRecords) {
                %>
                <tr>
                    <td colspan="7">No profiles found.</td>
                </tr>
                <%
                        }

                    } catch (Exception e) {
                        out.println("<tr><td colspan='7'>");
                        out.println("Error: " + e.getMessage());
                        out.println("</td></tr>");
                    }
                %>

            </table>

        </div>

        <p>
            <a href="index.html">Add New Profile</a>
        </p>

    </div>

</div>

</body>
</html>
