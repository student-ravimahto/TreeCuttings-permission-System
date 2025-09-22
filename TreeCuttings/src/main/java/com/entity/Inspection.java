package com.entity;

import java.util.Date;

public class Inspection {
    private int id;
    private int applicationId;
    private String officerName;
    private Date inspectionDate;
    private String status;
    private String remarks;

    
    
    public Inspection() {
		super();
		// TODO Auto-generated constructor stub
	}
	// Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getApplicationId() { return applicationId; }
    public void setApplicationId(int applicationId) { this.applicationId = applicationId; }

    public String getOfficerName() { return officerName; }
    public void setOfficerName(String officerName) { this.officerName = officerName; }

    public Date getInspectionDate() { return inspectionDate; }
    public void setInspectionDate(Date inspectionDate) { this.inspectionDate = inspectionDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }
	@Override
	public String toString() {
		return "Inspection [id=" + id + ", applicationId=" + applicationId + ", officerName=" + officerName
				+ ", inspectionDate=" + inspectionDate + ", status=" + status + ", remarks=" + remarks + "]";
	}
    
    
}

