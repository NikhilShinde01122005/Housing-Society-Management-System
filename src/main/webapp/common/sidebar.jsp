<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Housing Society Management System</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/sidebar.css">

</head>

<body>

	<div class="sidebar">

		<div class="logo-area">

			<div class="logo-title">

				<span class="logo-icon" id="sidebarToggle"> <i
					class="bi bi-buildings"></i>

				</span> <span>Society HMS</span>

			</div>

			<div class="logo-subtitle">Housing Management System</div>

		</div>


		<div class="menu">

			<a href="<%=request.getContextPath()%>/index.jsp" class="menu-item">

				<div class="menu-left">

					<span class="menu-icon"> <i class="bi bi-house-door"></i>
					</span> <span>Dashboard</span>

				</div>

			</a>


			<!-- =================================================
                 SOCIETY
            ================================================== -->

			<li class="society-menu">

				<a href="#" class="menu-link" id="societyMenu">

					<i class="bi bi-buildings"></i>

					<span>Society</span>

					<i class="bi bi-chevron-down submenu-arrow"></i>

				</a>

				<ul class="submenu" id="societySubmenu">

					<li>
						<a href="${pageContext.request.contextPath}/Society/viewSociety.jsp"
						   class="submenu-link">
							<i class="bi bi-eye"></i>
							<span>View Society</span>
						</a>
					</li>

					<li>
						<a href="${pageContext.request.contextPath}/Society/addSociety.jsp"
						   class="submenu-link">
							<i class="bi bi-plus-circle"></i>
							<span>Add Society</span>
						</a>
					</li>

					<li>
						<a href="${pageContext.request.contextPath}/SocietyServlet?action=edit"
						   class="submenu-link">
							<i class="bi bi-pencil-square"></i>
							<span>Update Society</span>
						</a>
					</li>

				</ul>

			</li>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-people"></i>
					</span> <span>Residents</span>
				</div>
				<span> <i class="bi bi-chevron-down"></i> </span>
			</a>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-file-earmark-text"></i>
					</span> <span>Share Certificates</span>
				</div>
			</a>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-car-front"></i>
					</span> <span>Parking</span>
				</div>
				<span> <i class="bi bi-chevron-down"></i> </span>
			</a>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-tools"></i>
					</span> <span>Maintenance</span>
				</div>
				<span> <i class="bi bi-chevron-down"></i> </span>
			</a>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-grid-3x3-gap"></i>
					</span> <span>Flats</span>
				</div>
			</a>


			<!-- =================================================
                 COMPLAINTS
            ================================================== -->

			<li class="society-menu">

				<a href="#" class="menu-link" id="complaintsMenu">

					<i class="bi bi-chat-square-text"></i>

					<span>Complaints</span>

					<i class="bi bi-chevron-down submenu-arrow"></i>

				</a>

				<ul class="submenu" id="complaintsSubmenu">

					<li>
						<a href="${pageContext.request.contextPath}/ComplaintServlet?action=view"
						   class="submenu-link">
							<i class="bi bi-clipboard-data"></i>
							<span>Complaints Dashboard</span>
						</a>
					</li>

					<li>
						<a href="${pageContext.request.contextPath}/complaint/search-complaint.jsp"
						   class="submenu-link">
							<i class="bi bi-search"></i>
							<span>Search Complaints</span>
						</a>
					</li>

				</ul>

			</li>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-bar-chart"></i>
					</span> <span>Reports</span>
				</div>
			</a>


			<a href="#" class="menu-item">
				<div class="menu-left">
					<span class="menu-icon"> <i class="bi bi-gear"></i>
					</span> <span>Settings</span>
				</div>
				<span> <i class="bi bi-chevron-down"></i> </span>
			</a>

		</div>


		<div class="user-area">

			<div class="user">
				<div class="avatar">A</div>
				<div class="user-info">
					<div class="user-name">Administrator</div>
					<div class="user-role">admin@society.com</div>
				</div>
				<span> <i class="bi bi-chevron-down"></i> </span>
			</div>

			<div class="logout">
				<i class="bi bi-box-arrow-right"></i> &nbsp; Logout
			</div>

		</div>

	</div>

	<script src="<%=request.getContextPath()%>/js/sidebar.js"></script>

</body>

</html>