/* ============================================================
   Society HMS - Complaints module behaviour
   (Sidebar collapse/expand, submenu toggle, and active-link
   detection now live entirely in js/sidebar.js. Do not
   duplicate that logic here.)
   ============================================================ */

document.addEventListener('DOMContentLoaded', function () 
{

    /* ---------- Confirmation before marking a complaint resolved ---------- */
    var resolveForm = document.getElementById('resolveStatusForm');
    if (resolveForm) {
        resolveForm.addEventListener('submit', function (e) {
            var confirmed = window.confirm(
                'Are you sure you want to mark this complaint as RESOLVED?\n' +
                'This action will update the complaint status and cannot be undone from here.'
            );
            if (!confirmed) {
                e.preventDefault();
            }
        });
    }

    /* ---------- Quick client-side table search (Complaints Dashboard) ---------- */
    var quickSearch = document.getElementById('quickSearchInput');
    var quickSearchTable = document.getElementById('complaintsTable');
    if (quickSearch && quickSearchTable) {
        quickSearch.addEventListener('input', function () {
            var term = quickSearch.value.trim().toLowerCase();
            var rows = quickSearchTable.querySelectorAll('tbody tr[data-row]');
            rows.forEach(function (row) {
                var haystack = (row.getAttribute('data-search') || '').toLowerCase();
                row.style.display = haystack.indexOf(term) === -1 ? 'none' : '';
            });
        });
    }
});