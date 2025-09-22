package com.DAO;


import com.entity.HelpRequest;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HelpRequestDAOImpl implements HelpRequestDAO {

    private Connection conn;

    public HelpRequestDAOImpl(Connection conn) {
        this.conn = conn;
    }

    @Override
    public boolean saveHelpRequest(HelpRequest request) {
        boolean f = false;
        try {
            String sql = "INSERT INTO help_requests(name, email, message) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, request.getName());
            ps.setString(2, request.getEmail());
            ps.setString(3, request.getMessage());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    @Override
    public List<HelpRequest> getAllRequests() {
        List<HelpRequest> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM help_requests ORDER BY created_at DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                HelpRequest hr = new HelpRequest();
                hr.setId(rs.getInt("id"));
                hr.setName(rs.getString("name"));
                hr.setEmail(rs.getString("email"));
                hr.setMessage(rs.getString("message"));
                hr.setCreatedAt(rs.getString("created_at"));
                list.add(hr);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
