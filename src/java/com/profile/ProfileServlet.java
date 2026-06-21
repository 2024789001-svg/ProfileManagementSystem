package com.profile;

import com.profile.bean.ProfileBean;
import com.profile.dao.ProfileDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        ProfileBean profile = new ProfileBean();

        profile.setName(request.getParameter("name"));
        profile.setStudentID(request.getParameter("studentId"));
        profile.setProgramme(request.getParameter("program"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("intro"));

        int status = ProfileDAO.saveProfile(profile);

        if (status > 0) {

            request.setAttribute("profile", profile);

            request.getRequestDispatcher("result.jsp")
                    .forward(request, response);

        } else {

            response.getWriter().println("Failed to save profile.");

        }
    }
}