package com.DAO;

import com.entity.Settings;
import java.sql.*;
import java.util.*;

public class SettingsDAOImpl implements SettingsDAOI {

    private Connection conn;

    public SettingsDAOImpl(Connection conn) {
        this.conn = conn;
    }

    @Override
    public List<Settings> getAll() {
        List<Settings> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM system_settings";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Settings s = new Settings();
                s.setId(rs.getInt("id"));
                s.setParameterName(rs.getString("parameter_name"));
                s.setParameterValue(rs.getString("parameter_value"));
                list.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean update(int id, String value) {
        boolean f = false;
        try {
            String sql = "UPDATE system_settings SET parameter_value=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, value);
            ps.setInt(2, id);
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // 🔹 New Insert Method
    @Override
    public boolean insert(Settings s) {
        boolean f = false;
        try {
            String sql = "INSERT INTO system_settings(parameter_name, parameter_value) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, s.getParameterName());
            ps.setString(2, s.getParameterValue());
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (SQLIntegrityConstraintViolationException dup) {
            System.err.println("Duplicate parameter name: " + s.getParameterName());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
}
