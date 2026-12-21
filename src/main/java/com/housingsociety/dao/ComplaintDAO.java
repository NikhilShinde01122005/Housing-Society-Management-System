package com.housingsociety.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.housingsociety.model.*;
import com.housingsociety.util.DBConnection;

public class ComplaintDAO {

    // 1. UPDATE COMPLAINT STATUS
    public static int updateComplaintStatus(int complaintId, ComplaintStatus newStatus) {
        int result = 0;
        String sql = "UPDATE complaint SET status = ?, resolution_date = ? WHERE complaint_id = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, newStatus.name());
            ps.setDate(2, Date.valueOf(LocalDate.now()));
            ps.setInt(3, complaintId);
            
            result = ps.executeUpdate();
        } catch (SQLException d) {
            System.out.println("SQL Exception in updateComplaintStatus: " + d.getMessage());
        } catch (Exception e) {
            System.out.println("Exception in updateComplaintStatus: " + e.getMessage());
        }
        return result;
    }

    // 2. GET COMPLAINTS BY STATUS (PENDING / RESOLVED)
    public static List<Complaint> getComplaintsByStatus(ComplaintStatus status) {
        List<Complaint> lst = new ArrayList<>();
        String sql = "SELECT c.complaint_id, c.flat_no, f.resident_name, r.mobile_number, "
                   + "c.description, c.complaint_date, c.status, c.resolution_date "
                   + "FROM complaint c "
                   + "LEFT JOIN flat f ON c.flat_no = f.flat_number "
                   + "LEFT JOIN residents r ON f.linked_resident_id = r.resident_id "
                   + "WHERE c.status = ? "
                   + "ORDER BY c.complaint_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status.name());
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                lst.add(extractComplaintFromResultSet(rs));
            }
        } catch (SQLException d) {
            System.out.println("SQL Exception in getComplaintsByStatus: " + d.getMessage());
        } catch (Exception e) {
            System.out.println("Exception in getComplaintsByStatus: " + e.getMessage());
        }
        return lst;
    }

    // 3. SEARCH COMPLAINTS BY FLAT NO
    public static List<Complaint> searchByFlatNo(String flatNo) {
        List<Complaint> lst = new ArrayList<>();
        String sql = "SELECT c.complaint_id, c.flat_no, f.resident_name, r.mobile_number, "
                   + "c.description, c.complaint_date, c.status, c.resolution_date "
                   + "FROM complaint c "
                   + "LEFT JOIN flat f ON c.flat_no = f.flat_number "
                   + "LEFT JOIN residents r ON f.linked_resident_id = r.resident_id "
                   + "WHERE c.flat_no LIKE ? "
                   + "ORDER BY c.complaint_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + flatNo.trim() + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                lst.add(extractComplaintFromResultSet(rs));
            }
        } catch (SQLException d) {
            System.out.println("SQL Exception in searchByFlatNo: " + d.getMessage());
        } catch (Exception e) {
            System.out.println("Exception in searchByFlatNo: " + e.getMessage());
        }
        return lst;
    }

    // 4. GET SINGLE COMPLAINT BY ID (FOR RESOLVE PAGE)
    public static Complaint getComplaintById(int complaintId) {
        Complaint c = null; // Returns null if ID not found
        String sql = "SELECT c.complaint_id, c.flat_no, f.resident_name, r.mobile_number, "
                   + "c.description, c.complaint_date, c.status, c.resolution_date "
                   + "FROM complaint c "
                   + "LEFT JOIN flat f ON c.flat_no = f.flat_number "
                   + "LEFT JOIN residents r ON f.linked_resident_id = r.resident_id "
                   + "WHERE c.complaint_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, complaintId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                c = extractComplaintFromResultSet(rs);
            }
        } catch (SQLException d) {
            System.out.println("SQL Exception in getComplaintById: " + d.getMessage());
        } catch (Exception e) {
            System.out.println("Exception in getComplaintById: " + e.getMessage());
        }
        return c;
    }

    // 5. GET ALL COMPLAINTS
    public static List<Complaint> getAllComplaints() {
        List<Complaint> lst = new ArrayList<>();
        String sql = "SELECT c.complaint_id, c.flat_no, f.resident_name, r.mobile_number, "
                   + "c.description, c.complaint_date, c.status, c.resolution_date "
                   + "FROM complaint c "
                   + "LEFT JOIN flat f ON c.flat_no = f.flat_number "
                   + "LEFT JOIN residents r ON f.linked_resident_id = r.resident_id "
                   + "ORDER BY c.complaint_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lst.add(extractComplaintFromResultSet(rs));
            }
        } catch (SQLException d) {
            System.out.println("SQL Exception in getAllComplaints: " + d.getMessage());
        } catch (Exception e) {
            System.out.println("Exception in getAllComplaints: " + e.getMessage());
        }
        return lst;
    }

    // HELPER METHOD TO MAP RESULTSET TO COMPLAINT OBJECT
    private static Complaint extractComplaintFromResultSet(ResultSet rs) {
        Complaint c = new Complaint();
        try {
            c.setComplaintId(rs.getInt("complaint_id"));
            c.setFlatNo(rs.getString("flat_no"));
            c.setResidentName(rs.getString("resident_name"));
            c.setContactNumber(rs.getString("mobile_number"));
            c.setDescription(rs.getString("description"));
            c.setComplaintDate(rs.getDate("complaint_date"));
            
            String statusStr = rs.getString("status");
            if (statusStr != null) {
                c.setStatus(ComplaintStatus.valueOf(statusStr));
            }
            c.setResolutionDate(rs.getDate("resolution_date"));
        } catch (SQLException e) {
            System.out.println("SQLException in extraction: " + e.getMessage());
        }
        return c;
    }
}