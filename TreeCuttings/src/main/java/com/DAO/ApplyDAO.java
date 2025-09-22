package com.DAO;

import java.util.List;
import java.util.Map;

import com.entity.Apply;

public interface ApplyDAO {
	
	public boolean submitApplication(Apply app);
	
	public List<Apply> getViewApplication();
	
	public String getApplicationStatus(String appIdOrEmail);
	
	public Apply getApplicationByEmail(String email);
	
	public boolean updateStatus(int id, String status);
	
	public Map<String, Integer> getApplicationStats();
	
	public int getTotalApplications();

	public int getApplicationsByStatus(String status);
}
