<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.housingsociety.model.Complaint"%>
<%@ page import="java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Complaints Dashboard - Society HMS</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

	<!-- Include Sidebar -->
	<jsp:include page="/common/sidebar.jsp" />

	<%
	List<Complaint> complaintList = (List<Complaint>) request.getAttribute("complaintList");

	Integer totalObj = (Integer) request.getAttribute("totalCount");
	Integer pendingObj = (Integer) request.getAttribute("pendingCount");
	Integer resolvedObj = (Integer) request.getAttribute("resolvedCount");
	int total = (totalObj != null) ? totalObj : 0;
	int pending = (pendingObj != null) ? pendingObj : 0;
	int resolved = (resolvedObj != null) ? resolvedObj : 0;

	double pendingPct = (total == 0) ? 0 : (pending * 100.0 / total);
	double resolvedPct = (total == 0) ? 0 : (resolved * 100.0 / total);

	String filter = (String) request.getAttribute("filter");
	if (filter == null)
		filter = "ALL";

	Integer currentPageObj = (Integer) request.getAttribute("currentPage");
	Integer totalPagesObj = (Integer) request.getAttribute("totalPages");
	Integer pageSizeObj = (Integer) request.getAttribute("pageSize");
	Integer totalFilteredObj = (Integer) request.getAttribute("totalFiltered");
	Integer showingFromObj = (Integer) request.getAttribute("showingFrom");
	Integer showingToObj = (Integer) request.getAttribute("showingTo");

	int currentPage = (currentPageObj != null) ? currentPageObj : 1;
	int totalPages = (totalPagesObj != null) ? totalPagesObj : 1;
	int pageSize = (pageSizeObj != null) ? pageSizeObj : 8;
	int totalFiltered = (totalFilteredObj != null) ? totalFilteredObj : 0;
	int showingFrom = (showingFromObj != null) ? showingFromObj : 0;
	int showingTo = (showingToObj != null) ? showingToObj : 0;

	String ctx = request.getContextPath();
	//String todayStr = new SimpleDateFormat("dd MMM yyyy").format(new java.util.Date());
	%>

	<div class="main">

		<!-- Top Header -->
		<%
		request.setAttribute("pageTitle", "Complaints Management");
		request.setAttribute("pageDescription", "Manage, track and resolve complaints efficiently");
		%>
		<jsp:include page="/common/pageHeader.jsp" />

		<!-- Metric Stat Cards (Excludes Closed Complaints) -->
		<div class="cards-grid">
			<div class="card">
				<div class="card-info">
					<p>Total Complaints</p>
					<h3><%=total%></h3>
					<small>All time complaints</small>
				</div>
				<div class="card-icon icon-purple">
					<i class="bi bi-file-earmark-text"></i>
				</div>
			</div>

			<div class="card">
				<div class="card-info">
					<p>Pending Complaints</p>
					<h3><%=pending%></h3>
					<small><%=String.format("%.2f", pendingPct)%>% of total</small>
				</div>
				<div class="card-icon icon-green">
					<i class="bi bi-clock-history"></i>
				</div>
			</div>

			<div class="card">
				<div class="card-info">
					<p>Resolved Complaints</p>
					<h3><%=resolved%></h3>
					<small><%=String.format("%.2f", resolvedPct)%>% of total</small>
				</div>
				<div class="card-icon icon-blue">
					<i class="bi bi-check-circle"></i>
				</div>
			</div>
		</div>

		<!-- Tabs -->
		<div class="tabs">
			 <a href="<%=ctx%>/ComplaintServlet?action=view&filter=ALL"
				class="tab-item <%="ALL".equals(filter) ? "active" : ""%>">All
				Complaints
			</a>
			 <a href="<%=ctx%>/ComplaintServlet?action=view&filter=PENDING"
				class="tab-item <%="PENDING".equals(filter) ? "active" : ""%>">Pending
			</a>
			<a 	href="<%=ctx%>/ComplaintServlet?action=view&filter=RESOLVED"
				class="tab-item <%="RESOLVED".equals(filter) ? "active" : ""%>">Resolved
			</a>
		</div>

		<!-- Main Table Section -->
		<div class="table-container">
			<div class="table-toolbar">
				<div>
					<h3><%=filter%> Complaints</h3>
					<p class="subtext">List of all complaints reported by residents</p>
				</div>
				<div class="search-box">
					<i class="bi bi-search"></i> <input type="text"
						id="quickSearchInput"
						placeholder="Search by complaint ID, flat no., or resident...">
				</div>
			</div>

			<div class="table-scroll">
				<table id="complaintsTable">
					<thead>
						<tr>
							<th>Complaint ID</th>
							<th>Flat No.</th>
							<th>Resident Details</th>
							<th>Description</th>
							<th>Date Reported</th>
							<th>Status</th>
							<th style="text-align: center;">Actions</th>
						</tr>
					</thead>
					<tbody>
						<%
						if (complaintList != null && !complaintList.isEmpty()) 
						{
							for (Complaint c : complaintList) {
								String searchKey = ("#" + c.getComplaintId() + " " + c.getFlatNo() + " " + c.getResidentName() + " "
								+ c.getDescription()).toLowerCase();
						%>
						<tr data-row data-search="<%=searchKey.replace("\"", "'")%>">
						
							<td style="color: #818cf8; font-weight: bold;">#<%=c.getComplaintId()%></td>
							<td><%=c.getFlatNo()%></td>
							<td><strong><%=c.getResidentName()%></strong><br> <small
								style="color: #94a3b8;"><i class="bi bi-telephone"></i>
									<%=c.getContactNumber()%></small></td>
							<td><%=c.getDescription()%></td>
							<td style="color: #94a3b8;"><%=c.getComplaintDate()%></td>
							<td>
								<%
								if ("PENDING".equalsIgnoreCase(c.getStatus().name())) {
								%> <span
								class="badge badge-pending">Pending</span> <%
 } else {
 %> <span
								class="badge badge-resolved">Resolved</span> <%
 }
 %>
							</td>
							<td style="text-align: center;"><a
								href="<%=ctx%>/ComplaintServlet?action=resolve&id=<%=c.getComplaintId()%>"
								class="btn-view"><i class="bi bi-eye"></i> View</a></td>
						</tr>
						<%
						}
						} else {
						%>
						<tr>
							<td colspan="7"
								style="text-align: center; color: #94a3b8; padding: 30px;">
								No complaints recorded .</td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

			<!-- Pagination -->
			<div class="pagination-bar">
				<div class="pagination-info">
					<%
					if (totalFiltered == 0) {
					%>
					Showing 0 of 0 complaints
					<%
					} else {
					%>
					Showing
					<%=showingFrom%>
					to
					<%=showingTo%>
					of
					<%=totalFiltered%>
					complaints
					<%
					}
					%>
				</div>

				<div class="pagination-controls">
					<div class="page-nav">
						<a class="page-arrow <%=(currentPage <= 1) ? "disabled" : ""%>"
							href="<%=ctx%>/ComplaintServlet?action=view&filter=<%=filter%>&page=<%=currentPage - 1%>&pageSize=<%=pageSize%>">
							<i class="bi bi-chevron-left"></i>
						</a>

						<%
						int startPage = Math.max(1, currentPage - 2);
						int endPage = Math.min(totalPages, startPage + 4);
						startPage = Math.max(1, endPage - 4);

						if (startPage > 1) {
						%>
						<a class="page-btn"
							href="<%=ctx%>/ComplaintServlet?action=view&filter=<%=filter%>&page=1&pageSize=<%=pageSize%>">1</a>
						<%
						if (startPage > 2) {
						%><span class="page-ellipsis">&hellip;</span>
						<%
						}
						%>
						<%
						}

						for (int p = startPage; p <= endPage; p++) {
						%>
						<a class="page-btn <%=(p == currentPage) ? "active" : ""%>"
							href="<%=ctx%>/ComplaintServlet?action=view&filter=<%=filter%>&page=<%=p%>&pageSize=<%=pageSize%>"><%=p%></a>
						<%
						}

						if (endPage < totalPages) {
						if (endPage < totalPages - 1) {
						%><span
							class="page-ellipsis">&hellip;</span>
						<%
						}
						%>
						<a class="page-btn"
							href="<%=ctx%>/ComplaintServlet?action=view&filter=<%=filter%>&page=<%=totalPages%>&pageSize=<%=pageSize%>"><%=totalPages%></a>
						<%
						}
						%>

						<a
							class="page-arrow <%=(currentPage >= totalPages) ? "disabled" : ""%>"
							href="<%=ctx%>/ComplaintServlet?action=view&filter=<%=filter%>&page=<%=currentPage + 1%>&pageSize=<%=pageSize%>">
							<i class="bi bi-chevron-right"></i>
						</a>
					</div>

					<div class="rows-per-page">
						<label for="rowsPerPageSelect">Rows per page:</label> <select
							id="rowsPerPageSelect"
							onchange="window.location.href='<%=ctx%>/ComplaintServlet?action=view&filter=<%=filter%>&page=1&pageSize=' + this.value;">
							<option value="8" <%=(pageSize == 8) ? "selected" : ""%>>8</option>
							<option value="10" <%=(pageSize == 10) ? "selected" : ""%>>10</option>
							<option value="25" <%=(pageSize == 25) ? "selected" : ""%>>25</option>
							<option value="50" <%=(pageSize == 50) ? "selected" : ""%>>50</option>
						</select>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
