
package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        List<ProfileBean> profiles = new ArrayList<>();

        String sql = "SELECT * FROM profiles "
                + "WHERE LOWER(NAME) LIKE LOWER(?) "
                + "OR LOWER(STUDENT_ID) LIKE LOWER(?) "
                + "ORDER BY ID";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    ProfileBean profile = new ProfileBean();

                    profile.setId(rs.getInt("ID"));
                    profile.setStudentId(rs.getString("STUDENT_ID"));
                    profile.setName(rs.getString("NAME"));
                    profile.setEmail(rs.getString("EMAIL"));
                    profile.setProgramme(rs.getString("PROGRAMME"));
                    profile.setHobby(rs.getString("HOBBY"));
                    profile.setBio(rs.getString("BIO"));

                    profiles.add(profile);
                }
            }

            request.setAttribute("profiles", profiles);
            request.setAttribute("keyword", keyword);

            request.getRequestDispatcher("searchResults.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Search failed.", e);
        }
    }
}
