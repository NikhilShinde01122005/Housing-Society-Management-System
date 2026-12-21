package com.housingsociety.model;




import java.sql.Date;

public class Complaint {

    private int complaintId;
    private String flatNo;
    private String description;
    private Date complaintDate;
    public ComplaintStatus status;
    private Date resolutionDate;
    
    // Inside your Complaint.java
    private String residentName;   // Populated via JOIN with 'flat'
    private String contactNumber;  // Populated via JOIN with 'resident'    
    
    public Complaint() {
    }  

    @Override
	public String toString() {
		return "Complaint [complaintId=" + complaintId + ", flatNo=" + flatNo + ", description=" + description
				+ ", complaintDate=" + complaintDate + ", status=" + status + ", resolutionDate=" + resolutionDate
				+ ", residentName=" + residentName + ", contactNumber=" + contactNumber + "]";
	}

	public Complaint(int complaintId, String flatNo, String description, Date complaintDate, ComplaintStatus status,
			Date resolutionDate) {
		super();
		this.complaintId = complaintId;
		this.flatNo = flatNo;
		this.description = description;
		this.complaintDate = complaintDate;
		this.status = status;
		this.resolutionDate = resolutionDate;
	}
    
    
	public Complaint(int complaintId, String flatNo, String description, Date complaintDate, ComplaintStatus status,
			Date resolutionDate, String residentName, String contactNumber) {
		super();
		this.complaintId = complaintId;
		this.flatNo = flatNo;
		this.description = description;
		this.complaintDate = complaintDate;
		this.status = status;
		this.resolutionDate = resolutionDate;
		this.residentName = residentName;
		this.contactNumber = contactNumber;
	}

	public int getComplaintId() {
        return complaintId;
    }

    public void setComplaintId(int complaintId) {
        this.complaintId = complaintId;
    }

    public String getFlatNo() {
        return flatNo;
    }

    public void setFlatNo(String flatNo) {
        this.flatNo = flatNo;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Date getComplaintDate() {
        return complaintDate;
    }

    public void setComplaintDate(Date complaintDate) {
        this.complaintDate = complaintDate;
    }

    
    public ComplaintStatus getStatus() {
		return status;
	}


	public void setStatus(ComplaintStatus status) {
		this.status = status;
	}


	public Date getResolutionDate() {
        return resolutionDate;
    }

    public void setResolutionDate(Date resolutionDate) {
        this.resolutionDate = resolutionDate;
    }
    
    public String getResidentName() 
    {
    	return residentName; 
    }
    public void setResidentName(String residentName) 
    { 
    	this.residentName = residentName; 
    }

    public String getContactNumber() 
    { 
    	return contactNumber; 
    }
    
    public void setContactNumber(String contactNumber) 
    { 
    	this.contactNumber = contactNumber; 
    }
    
}


