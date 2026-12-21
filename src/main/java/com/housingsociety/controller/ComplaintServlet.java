package com.housingsociety.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.housingsociety.dao.ComplaintDAO;
import com.housingsociety.model.Complaint;
import com.housingsociety.model.ComplaintStatus;

@WebServlet("/ComplaintServlet")
public class ComplaintServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;


    @Override
    public void init() throws ServletException {
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "view";
        }

        switch (action) 
        {
            case "view":
                handleViewComplaints(request, response);
                break;
            case "search":
                handleSearchComplaints(request, response);
                break;
            case "resolve":
                handleViewSingleComplaint(request, response);
                break;
            default:
                handleViewComplaints(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        if ("updateStatus".equalsIgnoreCase(action)) {
            handleUpdateStatus(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/ComplaintServlet?action=view");
        }
    }

    private void handleViewComplaints(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String filter = request.getParameter("filter");
        if (filter == null) filter = "ALL";

        // Full list is used to compute the always-on stat cards (Total / Pending / Resolved),
        // independent of whichever tab/filter is currently selected.
        
        List<Complaint> allComplaints = ComplaintDAO.getAllComplaints();
        int totalCount = allComplaints.size();
        int pendingCount = 0;
        int resolvedCount = 0;
        for (Complaint c : allComplaints) {
            if (c.getStatus() != null && "PENDING".equalsIgnoreCase(c.getStatus().name())) pendingCount++;
            if (c.getStatus() != null && "RESOLVED".equalsIgnoreCase(c.getStatus().name())) resolvedCount++;
        }

        // Filtered list drives the table itself.
        List<Complaint> filteredComplaints;
        if ("PENDING".equalsIgnoreCase(filter)) 
        {
            filteredComplaints = ComplaintDAO.getComplaintsByStatus(ComplaintStatus.valueOf("PENDING"));
        } 
        else if ("RESOLVED".equalsIgnoreCase(filter)) 
        {
            filteredComplaints = ComplaintDAO.getComplaintsByStatus(ComplaintStatus.valueOf("RESOLVED"));
        } 
        else 
        {
            filteredComplaints = allComplaints;
        }
        
        // ---- Pagination ----
        int pageSize = 8;
        try {
            String pageSizeParam = request.getParameter("pageSize");
            if (pageSizeParam != null && !pageSizeParam.isEmpty()) {
                pageSize = Integer.parseInt(pageSizeParam);
            }
        } catch (NumberFormatException ignored) { /* keep default */ }
        if (pageSize <= 0) pageSize = 8;

        int totalFiltered = filteredComplaints.size();
        int totalPages = (int) Math.ceil(totalFiltered / (double) pageSize);
        if (totalPages < 1) totalPages = 1;

        int currentPage = 1;
        try {
            String pageParam = request.getParameter("page");
            if (pageParam != null && !pageParam.isEmpty()) {
                currentPage = Integer.parseInt(pageParam);
            }
        } catch (NumberFormatException ignored) { /* keep default */ }
        if (currentPage < 1) currentPage = 1;
        if (currentPage > totalPages) currentPage = totalPages;

        int fromIndex = (currentPage - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, totalFiltered);
        List<Complaint> pagedComplaints = (fromIndex < toIndex)
                ? filteredComplaints.subList(fromIndex, toIndex)
                : java.util.Collections.<Complaint>emptyList();

        request.setAttribute("complaintList", pagedComplaints);
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("pendingCount", pendingCount);
        request.setAttribute("resolvedCount", resolvedCount);
        request.setAttribute("filter", filter);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("pageSize", pageSize);
        request.setAttribute("totalFiltered", totalFiltered);
        request.setAttribute("showingFrom", totalFiltered == 0 ? 0 : fromIndex + 1);
        request.setAttribute("showingTo", toIndex);

        request.getRequestDispatcher("/complaint/complaint-list.jsp").forward(request, response);
    }

    private void handleSearchComplaints(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String flatNo = request.getParameter("flatNo");
        
        if (flatNo != null) {
            flatNo = flatNo.trim();
        }

        List<Complaint> results = ComplaintDAO.searchByFlatNo(flatNo);

        request.setAttribute("searchFlat", flatNo);
        request.setAttribute("searchResults", results);
        request.getRequestDispatcher("/complaint/search-complaint.jsp").forward(request, response);
    }

    private void handleViewSingleComplaint(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            int complaintId = Integer.parseInt(idParam);
            Complaint complaint = ComplaintDAO.getComplaintById(complaintId);
            request.setAttribute("complaint", complaint);
        }
        request.getRequestDispatcher("/complaint/resolve-complaint.jsp").forward(request, response);
    }

    private void handleUpdateStatus(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String idParam = request.getParameter("complaintId");
        String status = request.getParameter("status");

        if (idParam != null && !idParam.isEmpty()) {
            int complaintId = Integer.parseInt(idParam);
            int updated = ComplaintDAO.updateComplaintStatus(complaintId, ComplaintStatus.valueOf(status));

            if (updated !=0) {
                response.sendRedirect(request.getContextPath() + "/ComplaintServlet?action=resolve&id=" + complaintId);
                return;
            } else {
                request.setAttribute("errorMessage", "Failed to update status in the database.");
                handleViewSingleComplaint(request, response);
                return;
            }
        }
        response.sendRedirect(request.getContextPath() + "/ComplaintServlet?action=view");
    }
}