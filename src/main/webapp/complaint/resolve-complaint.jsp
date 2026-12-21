<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.housingsociety.model.Complaint" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Details - Society HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="/common/sidebar.jsp" />

    <%
        Complaint c = (Complaint) request.getAttribute("complaint");
        String ctx = request.getContextPath();
        //String todayStr = new SimpleDateFormat("dd MMM yyyy").format(new java.util.Date());
        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <div class="main">

        <!-- Top Header -->
        <% request.setAttribute("pageTitle", "View and resolve complaint information");
         request.setAttribute("pageDescription", "Manage, track and resolve complaints efficiently"); %>
		<jsp:include page="/common/pageHeader.jsp" />

        <% if (errorMessage != null) { %>
            <div style="background: rgba(239,68,68,0.12); border: 1px solid #ef4444; color: #fca5a5; padding: 12px 16px; border-radius: 8px; margin-bottom: 18px; font-size: 0.88rem;">
                <i class="bi bi-exclamation-triangle"></i> <%= errorMessage %>
            </div>
        <% } %>

        <% if (c != null) { %>
            <div class="detail-grid">
                <!-- Left Panel: Info -->
                <div class="table-container">
                    <div class="panel-title"><i class="bi bi-clipboard-data"></i> Incident Information</div>

                    <div class="info-row"><span class="label">Complaint ID</span><span class="value">#<%= c.getComplaintId() %></span></div>
                    <div class="info-row"><span class="label">Flat Number</span><span class="value"><%= c.getFlatNo() %></span></div>
                    <div class="info-row"><span class="label">Resident Name</span><span class="value"><%= c.getResidentName() %></span></div>
                    <div class="info-row"><span class="label">Contact Number</span><span class="value"><%= c.getContactNumber() %></span></div>
                    <div class="info-row"><span class="label">Date Reported</span><span class="value"><%= c.getComplaintDate() %></span></div>
                    <div class="info-row">
                        <span class="label">Current Status</span>
                        <span class="value">
                            <% if ("PENDING".equalsIgnoreCase(c.getStatus().name())) { %>
                                <span class="badge badge-pending">Pending</span>
                            <% } else { %>
                                <span class="badge badge-resolved">Resolved</span>
                            <% } %>
                        </span>
                    </div>

                    <p class="desc-label" style="margin-top: 18px;">DESCRIPTION</p>
                    <div class="desc-box"><%= c.getDescription() %></div>
                </div>

                <!-- Right Panel: Dynamic Form -->
                <div class="table-container">
                    <div class="panel-title"><i class="bi bi-gear"></i> Resolution Control</div>

                    <% if ("PENDING".equalsIgnoreCase(c.getStatus().name())) { %>
                        <form id="resolveStatusForm" action="<%= ctx %>/ComplaintServlet" method="POST">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>">

                            <label class="form-label">UPDATE STATUS TO</label>
                            <select name="status" class="form-control">
                                <option value="RESOLVED" selected>RESOLVED</option>
                            </select>

                            <button type="submit" class="btn-submit">
                                <i class="bi bi-check2-circle"></i> Mark as Resolved
                            </button>
                        </form>
                    <% } else { %>
                        <div class="resolved-box">
                            <i class="bi bi-check-circle-fill"></i>
                            <h4>Complaint Resolved</h4>
                            <p>This complaint has been processed and resolved.</p>
                        </div>
                    <% } %>
                </div>
            </div>
        <% } else { %>
            <div class="table-container">
                <div class="empty-state">
                    <i class="bi bi-exclamation-circle"></i>
                    Complaint not found.
                </div>
            </div>
        <% } %>
    </div>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
