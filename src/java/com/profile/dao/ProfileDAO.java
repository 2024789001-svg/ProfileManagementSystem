package com.profile.dao;

import com.profile.bean.ProfileBean;
import com.profile.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProfileDAO {

    public static int saveProfile(ProfileBean profile) {

        int status = 0;

        try {

            Connection conn = DBConnection.getConnection();

            String sql = "INSERT INTO APP.PROFILE "
                    + "(STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) "
                    + "VALUES (?,?,?,?,?,?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            status = ps.executeUpdate();

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public static List<ProfileBean> getAllProfiles() {

        List<ProfileBean> list = new ArrayList<ProfileBean>();

        try {

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement("SELECT * FROM APP.PROFILE");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                ProfileBean p = new ProfileBean();

                p.setStudentID(rs.getString("STUDENTID"));
                p.setName(rs.getString("NAME"));
                p.setProgramme(rs.getString("PROGRAMME"));
                p.setEmail(rs.getString("EMAIL"));
                p.setHobbies(rs.getString("HOBBIES"));
                p.setIntroduction(rs.getString("INTRODUCTION"));

                list.add(p);
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public static ProfileBean searchProfile(String studentID) {

        ProfileBean p = null;

        try {

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(
                    "SELECT * FROM APP.PROFILE WHERE STUDENTID=?");

            ps.setString(1, studentID);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                p = new ProfileBean();

                p.setStudentID(rs.getString("STUDENTID"));
                p.setName(rs.getString("NAME"));
                p.setProgramme(rs.getString("PROGRAMME"));
                p.setEmail(rs.getString("EMAIL"));
                p.setHobbies(rs.getString("HOBBIES"));
                p.setIntroduction(rs.getString("INTRODUCTION"));
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return p;
    }

    public static int updateProfile(ProfileBean p) {

        int status = 0;

        try {

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(
                    "UPDATE APP.PROFILE SET "
                    + "NAME=?, PROGRAMME=?, EMAIL=?, "
                    + "HOBBIES=?, INTRODUCTION=? "
                    + "WHERE STUDENTID=?");

            ps.setString(1, p.getName());
            ps.setString(2, p.getProgramme());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getHobbies());
            ps.setString(5, p.getIntroduction());
            ps.setString(6, p.getStudentID());

            status = ps.executeUpdate();

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }public static int deleteProfile(String studentID) {

    int status = 0;

    try {

        Connection conn = DBConnection.getConnection();

        PreparedStatement ps =
                conn.prepareStatement(
                "DELETE FROM APP.PROFILE WHERE STUDENTID=?");

        ps.setString(1, studentID);

        status = ps.executeUpdate();

        conn.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return status;
}
}