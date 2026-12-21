<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.housingsociety.model.Complaint" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Complaints - Society HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <!-- Include Common Sidebar -->
    <jsp:include page="/common/sidebar.jsp" />

    <%
        String searchFlat = (String) request.getAttribute("searchFlat");
        List<Complaint> searchResults = (List<Complaint>) request.getAttribute("searchResults");
        if (searchFlat == null) searchFlat = "";
        String ctx = request.getContextPath();
        //String todayStr = new SimpleDateFormat("dd MMM yyyy").format(new java.util.Date());
    %>

    <!-- Main Content Area -->
    <div class="main">

        <!-- Top Header -->
        <% request.setAttribute("pageTitle", "Search Complaints");
         request.setAttribute("pageDescription", "Manage, track and resolve complaints efficiently"); %>
		<jsp:include page="/common/pageHeader.jsp" />

        <!-- Search Input Card -->
        <div class="table-container" style="margin-bottom: 25px;">
            <h3 style="font-size: 1.05rem; margin-bottom: 4px;">Search by Flat Number</h3>
            <p class="subtext" style="margin-bottom: 20px;">Enter flat number to search complaints</p>

            <form action="<%= ctx %>/ComplaintServlet" method="GET" class="search-form">
                <input type="hidden" name="action" value="search">

                <div class="field-group">
                    <label class="form-label">FLAT NUMBER <span class="required-star">*</span></label>
                    <input type="text" name="flatNo" value="<%= searchFlat %>" class="form-control" placeholder="e.g. A-101" required>
                </div>

                <button type="submit" class="btn-primary"><i class="bi bi-search"></i> Search</button>
                <a href="<%= ctx %>/complaint/search-complaint.jsp" class="btn-outline"><i class="bi bi-arrow-clockwise"></i> Reset</a>
            </form>
        </div>

        <!-- Search Results Table Section -->
        <% if (searchResults != null) { %>
            <div class="table-container">
                <div class="table-toolbar">
                    <div>
                        <h3>Search Results</h3>
                        <p class="subtext">
                            Found <strong><%= searchResults.size() %></strong> complaint(s) for flat number:
                            <span style="color: #818cf8; font-weight: 600;"><%= searchFlat %></span>
                        </p>
                    </div>
                </div>

                <div class="table-scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>Complaint ID</th>
                                <th>Resident Name</th>
                                <th>Description</th>
                                <th>Status</th>
                                <th>Date Reported</th>
                                <th style="text-align: center;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (!searchResults.isEmpty()) {
                                for (Complaint c : searchResults) { %>
                                    <tr>
                                        <td style="color: #818cf8; font-weight: bold;">#<%= c.getComplaintId() %></td>
                                        <td>
                                            <strong><%= c.getResidentName() %></strong><br>
                                            <small style="color: #94a3b8;"><i class="bi bi-telephone"></i> <%= c.getContactNumber() %></small>
                                        </td>
                                        <td><%= c.getDescription() %></td>
                                        <td>
                                            <% if ("PENDING".equalsIgnoreCase(c.getStatus().name())) { %>
                                                <span class="badge badge-pending">Pending</span>
                                            <% } else { %>
                                                <span class="badge badge-resolved">Resolved</span>
                                            <% } %>
                                        </td>
                                        <td style="color: #94a3b8;"><%= c.getComplaintDate() %></td>
                                        <td style="text-align: center;">
                                            <a href="<%= ctx %>/ComplaintServlet?action=resolve&id=<%= c.getComplaintId() %>"
                                               class="btn-view"><i class="bi bi-eye"></i> View</a>
                                        </td>
                                    </tr>
                            <%  }
                               } else { %>
                                    <tr>
                                        <td colspan="6">
                                            <div class="empty-state">
                                                <i class="bi bi-inbox"></i>
                                                No complaints found for flat number "<%= searchFlat %>".
                                            </div>
                                        </td>
                                    </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        <% } %>

    </div>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
