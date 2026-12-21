/* =========================================================
   SOCIETY MENU
========================================================= */

function toggleSocietyMenu(event) {

	event.preventDefault();

	const submenu =
		document.getElementById("societySubmenu");

	const menu =
		document.getElementById("societyMenu");

	if (!submenu || !menu) {
		return;
	}

	const icon =
		menu.querySelector(".submenu-arrow");

	submenu.classList.toggle("show");

	/*
	 * Keep Society active when inside
	 * Society section.
	 */
	if (!menu.classList.contains("active")) {
		menu.classList.add("active");
	}

	/* Change arrow */

	if (submenu.classList.contains("show")) {

		if (icon) {

			icon.classList.remove(
				"bi-chevron-down"
			);

			icon.classList.add(
				"bi-chevron-up"
			);
		}

	} else {

		if (icon) {

			icon.classList.remove(
				"bi-chevron-up"
			);

			icon.classList.add(
				"bi-chevron-down"
			);
		}
	}
}


/* =========================================================
   CHAIRMAN MENU
========================================================= */

function toggleChairmanMenu(event) {

	event.preventDefault();

	const submenu =
		document.getElementById("chairmanSubmenu");

	const menu =
		document.getElementById("chairmanMenu");

	if (!submenu || !menu) {
		return;
	}

	const icon =
		menu.querySelector(".submenu-arrow");

	submenu.classList.toggle("show");

	/*
	 * Keep Chairman active when inside
	 * Chairman section.
	 */
	if (!menu.classList.contains("active")) {
		menu.classList.add("active");
	}

	/* Change arrow */

	if (submenu.classList.contains("show")) {

		if (icon) {

			icon.classList.remove(
				"bi-chevron-down"
			);

			icon.classList.add(
				"bi-chevron-up"
			);
		}

	} else {

		if (icon) {

			icon.classList.remove(
				"bi-chevron-up"
			);

			icon.classList.add(
				"bi-chevron-down"
			);
		}
	}
}


/* =========================================================
   DOM CONTENT LOADED
========================================================= */

document.addEventListener(
	"DOMContentLoaded",
	function() {


		/* =====================================================
   COMPLAINTS MENU CLICK
====================================================== */

		const complaintsMenu =
			document.getElementById("complaintsMenu");

		if (complaintsMenu) {

			complaintsMenu.addEventListener(
				"click",
				function(event) {

					event.preventDefault();

					const submenu =
						document.getElementById("complaintsSubmenu");

					if (!submenu) {
						return;
					}

					const icon =
						complaintsMenu.querySelector(".submenu-arrow");

					submenu.classList.toggle("show");

					if (!complaintsMenu.classList.contains("active")) {
						complaintsMenu.classList.add("active");
					}

					if (submenu.classList.contains("show")) {
						if (icon) {
							icon.classList.remove("bi-chevron-down");
							icon.classList.add("bi-chevron-up");
						}
					} else {
						if (icon) {
							icon.classList.remove("bi-chevron-up");
							icon.classList.add("bi-chevron-down");
						}
					}
				}
			);
		}


		/* =====================================================
		   SIDEBAR COLLAPSE
		====================================================== */

		const sidebarToggle =
			document.getElementById("sidebarToggle");

		const sidebar =
			document.querySelector(".sidebar");

		const main =
			document.querySelector(".main");


		if (sidebarToggle && sidebar) {

			const icon =
				sidebarToggle.querySelector("i");


			/* =================================================
			   HOVER → SHOW SIDEBAR ICON
			================================================== */

			sidebarToggle.addEventListener(
				"mouseenter",
				function() {

					if (
						!sidebar.classList.contains(
							"collapsed"
						)
					) {

						icon.classList.remove(
							"bi-buildings"
						);

						icon.classList.add(
							"bi-layout-sidebar"
						);
					}
				}
			);


			/* =================================================
			   MOUSE LEAVE → RESTORE BUILDING ICON
			================================================== */

			sidebarToggle.addEventListener(
				"mouseleave",
				function() {

					if (
						!sidebar.classList.contains(
							"collapsed"
						)
					) {

						icon.classList.remove(
							"bi-layout-sidebar"
						);

						icon.classList.add(
							"bi-buildings"
						);
					}
				}
			);


			/* =================================================
			   CLICK → COLLAPSE / EXPAND
			================================================== */

			sidebarToggle.addEventListener(
				"click",
				function() {

					sidebar.classList.toggle(
						"collapsed"
					);


					if (main) {

						main.classList.toggle(
							"sidebar-collapsed"
						);
					}


					/* SIDEBAR COLLAPSED */

					if (
						sidebar.classList.contains(
							"collapsed"
						)
					) {

						icon.classList.remove(
							"bi-buildings"
						);

						icon.classList.remove(
							"bi-layout-sidebar"
						);

						icon.classList.add(
							"bi-layout-sidebar"
						);

					}


					/* SIDEBAR EXPANDED */

					else {

						icon.classList.remove(
							"bi-layout-sidebar"
						);

						icon.classList.add(
							"bi-buildings"
						);
					}
				}
			);
		}


		/* =====================================================
		   SOCIETY MENU CLICK
		====================================================== */

		const societyMenu =
			document.getElementById(
				"societyMenu"
			);

		if (societyMenu) {

			societyMenu.addEventListener(
				"click",
				toggleSocietyMenu
			);
		}


		/* =====================================================
		   CHAIRMAN MENU CLICK
		====================================================== */

		const chairmanMenu =
			document.getElementById(
				"chairmanMenu"
			);

		if (chairmanMenu) {

			chairmanMenu.addEventListener(
				"click",
				toggleChairmanMenu
			);
		}


		/* =====================================================
		   CURRENT PAGE ACTIVE INDICATOR
		====================================================== */

		const currentPath =
			window.location.pathname;

		const currentURL =
			new URL(
				window.location.href
			);

		const currentAction =
			currentURL.searchParams.get(
				"action"
			);


		/* =====================================================
		   ALL SUBMENU LINKS
		====================================================== */

		const submenuLinks =
			document.querySelectorAll(
				".submenu-link"
			);


		submenuLinks.forEach(
			function(link) {

				const href =
					link.getAttribute(
						"href"
					);

				if (!href) {
					return;
				}


				const linkURL =
					new URL(
						href,
						window.location.origin
					);


				const linkPath =
					linkURL.pathname;

				const linkAction =
					linkURL.searchParams.get(
						"action"
					);


				let isActive = false;


				/* =================================================
				   NORMAL JSP PAGE
				================================================== */

				if (
					linkPath === currentPath
					&&
					!linkAction
				) {

					isActive = true;
				}


				/* =================================================
				   SERVLET + ACTION
				================================================== */

				if (
					linkPath === currentPath
					&&
					linkAction
					&&
					linkAction === currentAction
				) {

					isActive = true;
				}


				if (!isActive) {
					return;
				}


				/* =================================================
				   ACTIVE SUBMENU
				================================================== */

				link.classList.add(
					"active"
				);


				const submenu =
					link.closest(
						".submenu"
					);


				if (!submenu) {
					return;
				}


				/* Open submenu */

				submenu.classList.add(
					"show"
				);


				/* =================================================
				   FIND PARENT MENU
				================================================== */

				const parent =
					submenu.parentElement;


				if (!parent) {
					return;
				}


				/*
				 * Because both Society and Chairman
				 * use .society-menu structure,
				 * find the direct .menu-link.
				 */

				const parentMenu =
					parent.querySelector(
						":scope > .menu-link"
					);


				if (!parentMenu) {
					return;
				}


				/* Activate parent */

				parentMenu.classList.add(
					"active"
				);


				/* =================================================
				   CHANGE ARROW
				================================================== */

				const arrow =
					parentMenu.querySelector(
						".submenu-arrow"
					);


				if (arrow) {

					arrow.classList.remove(
						"bi-chevron-down"
					);

					arrow.classList.add(
						"bi-chevron-up"
					);
				}

			}
		);

	}
);