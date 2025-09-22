package com.entity;

public class Apply {
    private int id;
    private String applicantType;
    private String applicantName;
    private String email;
    private String phone;
    private String treeSpecies;
    private int treeCount;
    private String location;
    private String reason;
    private String documentPath;
    private String status;
    private String submittedDate;
    
    
    
	public Apply() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getApplicantType() {
		return applicantType;
	}
	public void setApplicantType(String applicantType) {
		this.applicantType = applicantType;
	}
	public String getApplicantName() {
		return applicantName;
	}
	public void setApplicantName(String applicantName) {
		this.applicantName = applicantName;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getTreeSpecies() {
		return treeSpecies;
	}
	public void setTreeSpecies(String treeSpecies) {
		this.treeSpecies = treeSpecies;
	}
	public int getTreeCount() {
		return treeCount;
	}
	public void setTreeCount(int treeCount) {
		this.treeCount = treeCount;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getReason() {
		return reason;
	}
	public void setReason(String reason) {
		this.reason = reason;
	}
	public String getDocumentPath() {
		return documentPath;
	}
	public void setDocumentPath(String documentPath) {
		this.documentPath = documentPath;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getSubmittedDate() {
		return submittedDate;
	}
	public void setSubmittedDate(String submittedDate) {
		this.submittedDate = submittedDate;
	}
	@Override
	public String toString() {
		return "apply [id=" + id + ", applicantType=" + applicantType + ", applicantName=" + applicantName + ", email="
				+ email + ", phone=" + phone + ", treeSpecies=" + treeSpecies + ", treeCount=" + treeCount
				+ ", location=" + location + ", reason=" + reason + ", documentPath=" + documentPath + ", status="
				+ status + ", submittedDate=" + submittedDate + "]";
	}

    // Getters and Setters for all fields
    // ... (auto-generate in IDE)
	
	
    
    
}

