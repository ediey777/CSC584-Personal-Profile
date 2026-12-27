
package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        profile.setName(request.getParameter("name"));
        profile.setStudentId(request.getParameter("studentId"));
        profile.setProgramme(request.getParameter("program"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobby(request.getParameter("hobbies"));
        profile.setBio(request.getParameter("introduction"));

        String sql = "INSERT INTO profiles "
                + "(STUDENT_ID, NAME, EMAIL, PROGRAMME, HOBBY, BIO) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                     sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, profile.getStudentId());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getEmail());
            ps.setString(4, profile.getProgramme());
            ps.setString(5, profile.getHobby());
            ps.setString(6, profile.getBio());

            int result = ps.executeUpdate();

            if (result > 0) {

                // Get generated ID
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        profile.setId(rs.getInt(1));
                    }
                }

                request.setAttribute("profile", profile);

                request.getRequestDispatcher("profile.jsp")
                       .forward(request, response);

            } else {
                response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to save profile."
                );
            }

        } catch (Exception e) {
            e.printStackTrace();

            throw new ServletException(
                "Error saving profile to database.", e
            );
        }
    }
}
