package com.DAO;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.DB.DBConnect;
import com.entity.Apply;

public class applyDAOImpl implements ApplyDAO {
    private Connection conn;

    public applyDAOImpl(Connection conn) {
        this.conn = conn;
    }

    public boolean submitApplication(Apply app) {
        boolean f = false;
        try {
            String sql = "INSERT INTO tree_application(applicant_type, applicant_name, email, phone, tree_species,  tree_count, location, reason, document_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, app.getApplicantType());   // ✅ Corrected
            ps.setString(2, app.getApplicantName());
            ps.setString(3, app.getEmail());
            ps.setString(4, app.getPhone());
            ps.setString(5, app.getTreeSpecies());
            ps.setInt(6, app.getTreeCount());
            ps.setString(7, app.getLocation());
            ps.setString(8, app.getReason());
            ps.setString(9, app.getDocumentPath());

            int i = ps.executeUpdate();
            f = (i == 1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

	@Override
    public List<Apply> getViewApplication() {
        List<Apply> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM tree_application";  // table name
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Apply app = new Apply();
                app.setId(rs.getInt("id"));
                app.setApplicantName(rs.getString("applicant_name"));
                app.setTreeSpecies(rs.getString("tree_species"));
                app.setReason(rs.getString("reason"));
                app.setStatus(rs.getString("status"));
                app.setSubmittedDate(rs.getDate("submitted_date").toString());


                list.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
	
    public String getApplicationStatus(String appIdOrEmail) {
        String status = null;
        try (Connection conn = DBConnect.getConn()) {
            String sql = "SELECT status FROM tree_application WHERE id = ? OR email = ?";
            PreparedStatement ps = conn.prepareStatement(sql);

            // Try to check if input is numeric (application ID) or email
            try {
                int id = Integer.parseInt(appIdOrEmail);
                ps.setInt(1, id);
            } catch (NumberFormatException e) {
                ps.setInt(1, -1); // invalid id
            }

            ps.setString(2, appIdOrEmail);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                status = rs.getString("status");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public Apply getApplicationByEmail(String email) {
        Apply app = null;
        try {
            String sql = "SELECT * FROM tree_application WHERE email = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                app = new Apply();
                app.setId(rs.getInt("id"));
                app.setApplicantName(rs.getString("applicant_name"));
                app.setEmail(rs.getString("email"));
                app.setTreeSpecies(rs.getString("tree_species"));
                app.setReason(rs.getString("reason"));
                app.setSubmittedDate(rs.getString("submitted_date"));
                app.setStatus(rs.getString("status"));
                // add other fields if needed
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return app;
    }

	@Override
	public boolean updateStatus(int id, String status) {
		
		    boolean f = false;
		    try {
		        String sql = "UPDATE tree_application SET status=? WHERE id=?";
		        PreparedStatement ps = conn.prepareStatement(sql);
		        ps.setString(1, status);
		        ps.setInt(2, id);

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
	public Map<String, Integer> getApplicationStats() {
		
		
		   Map<String, Integer> stats = new HashMap<>();
		    String sql = "SELECT status, COUNT(*) as count FROM tree_application GROUP BY status";
		    String totalSql = "SELECT COUNT(*) as total FROM tree_application";

		    try (Connection conn = DBConnect.getConn();
		         Statement st = conn.createStatement()) {

		        // Total count
		        ResultSet rsTotal = st.executeQuery(totalSql);
		        if (rsTotal.next()) {
		            stats.put("Total", rsTotal.getInt("total"));
		        }

		        // Status counts
		        ResultSet rs = st.executeQuery(sql);
		        while (rs.next()) {
		            String status = rs.getString("status");
		            int count = rs.getInt("count");
		            stats.put(status, count);
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return stats;
	
	
	
	}
	
	
	   @Override
	    public int getTotalApplications() {
	        int count = 0;
	        String sql = "SELECT COUNT(*) FROM tree_application";  // ✅ Table name must match your DB
	        try (PreparedStatement ps = conn.prepareStatement(sql);
	             ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) {
	                count = rs.getInt(1);
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return count;
	    }

	    @Override
	    public int getApplicationsByStatus(String status) {
	        int count = 0;
	        String sql = "SELECT COUNT(*) FROM tree_application WHERE  status = ?";
	        try (PreparedStatement ps = conn.prepareStatement(sql)) {
	            ps.setString(1, status);
	            try (ResultSet rs = ps.executeQuery()) {
	                if (rs.next()) {
	                    count = rs.getInt(1);
	                }
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return count;
	    }
	}
	



    
    
	


