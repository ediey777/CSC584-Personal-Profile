
package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditServlet")
public class EditServlet extends HttpServlet {

    // Display existing profile
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        String sql = "SELECT * FROM profiles WHERE ID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, Integer.parseInt(id));

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    ProfileBean profile = new ProfileBean();

                    profile.setId(rs.getInt("ID"));
                    profile.setStudentId(rs.getString("STUDENT_ID"));
                    profile.setName(rs.getString("NAME"));
                    profile.setEmail(rs.getString("EMAIL"));
                    profile.setProgramme(rs.getString("PROGRAMME"));
                    profile.setHobby(rs.getString("HOBBY"));
                    profile.setBio(rs.getString("BIO"));

                    request.setAttribute("profile", profile);

                    request.getRequestDispatcher("editProfile.jsp")
                            .forward(request, response);

                } else {
                    response.sendError(404, "Profile not found.");
                }
            }

        } catch (Exception e) {
            throw new ServletException("Unable to load profile.", e);
        }
    }

    // Update profile
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String sql = "UPDATE profiles SET "
                + "STUDENT_ID = ?, NAME = ?, EMAIL = ?, "
                + "PROGRAMME = ?, HOBBY = ?, BIO = ? "
                + "WHERE ID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, request.getParameter("studentId"));
            ps.setString(2, request.getParameter("name"));
            ps.setString(3, request.getParameter("email"));
            ps.setString(4, request.getParameter("programme"));
            ps.setString(5, request.getParameter("hobby"));
            ps.setString(6, request.getParameter("bio"));
            ps.setInt(7, Integer.parseInt(request.getParameter("id")));

            ps.executeUpdate();

            response.sendRedirect("viewProfiles.jsp");

        } catch (Exception e) {
            throw new ServletException("Unable to update profile.", e);
        }
    }
}
