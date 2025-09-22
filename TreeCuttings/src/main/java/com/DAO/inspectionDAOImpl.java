package com.DAO;

import com.entity.Inspection;
import java.sql.*;
import java.util.*;

public class inspectionDAOImpl implements InspectionDAO {
    private Connection conn;

    public inspectionDAOImpl(Connection conn) {
        this.conn = conn;
    }

    @Override
    public boolean scheduleInspection(Inspection insp) {
        boolean f = false;
        try {
            String sql = "INSERT INTO inspections(application_id, officer_name, inspection_date, status, remarks) VALUES(?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, insp.getApplicationId());
            ps.setString(2, insp.getOfficerName());
            ps.setDate(3, new java.sql.Date(insp.getInspectionDate().getTime()));
            ps.setString(4, insp.getStatus());
            ps.setString(5, insp.getRemarks());

            int i = ps.executeUpdate();
            f = (i == 1);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    @Override
    public List<Inspection> addInspection() {
        List<Inspection> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM inspections";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Inspection insp = new Inspection();
                insp.setId(rs.getInt("id"));
                insp.setApplicationId(rs.getInt("application_id"));
                insp.setOfficerName(rs.getString("officer_name"));
                insp.setInspectionDate(rs.getDate("inspection_date"));
                insp.setStatus(rs.getString("status"));
                insp.setRemarks(rs.getString("remarks"));
                list.add(insp);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}

