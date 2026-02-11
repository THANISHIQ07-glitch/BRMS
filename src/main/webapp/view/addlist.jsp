<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, java.text.SimpleDateFormat, com.my.master.model.LockerModel" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add List</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Datepicker CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-datepicker@1.10.0/dist/css/bootstrap-datepicker.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    background-color: #f4f6f9;
    font-family: Arial, Helvetica, sans-serif;
}

.container-box {
    margin: 30px;
    background: white;
    padding: 20px;
    border-radius: 6px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
}

.table thead {
    background-color: #2c3e50;
    color: white;
}

.table-controls {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 15px 0;
}

.left-controls,
.right-controls {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 14px;
}

.control-select {
    width: 70px;
    height: 32px;
}

.control-input {
    width: 200px;
    height: 32px;
}

.date-filter-bar {
    display: flex;
    justify-content: flex-end;
    align-items: center;
    gap: 8px;
    margin: 15px 30px 0 30px;
    font-size: 14px;
}

.date-input {
    height: 38px;                /* 🔥 SAME as Home button */
    padding: 4px 8px;
    font-size: 14px;
}
.date-label {
    margin: 0 6px 0 12px;
    font-size: 14px;
    line-height: 38px;            /* 🔥 match button height */
}
.home-btn {
    height: 38px;
    display: flex;
    align-items: center;
}
.top-left,
.top-right {
    display: flex;
    align-items: center;          /* 🔥 same vertical center */
}
.top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;          /* 🔥 aligns vertically */
    margin: 15px 30px 0 30px;
}
.bottom-buttons {
    margin-top: 25px;
    text-align: center;
}

.bottom-buttons button {
    margin: 0 8px;
    min-width: 100px;
}
</style>

</head>
<body>

<%
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
%>
<div class="top-bar">
    <!-- LEFT : HOME -->
    <div class="top-left">
        <button type="button"
                class="btn btn-outline-primary home-btn"
                onclick="location.href='<%= request.getContextPath() %>/dashboard'">
            <i class="bi bi-house-fill"></i> Home
        </button>
    </div>

    <!-- RIGHT : FROM / TO -->
    <form method="get"
          action="<%= request.getContextPath() %>/addlist"
          class="top-right">

        <label class="date-label">From</label>
        <input type="date"
               name="fromDate"
               class="date-input">

        <label class="date-label">To</label>
        <input type="date"
               name="toDate"
               class="date-input">
    </form>
</div>


<div class="container-box">

    <h4 class="mb-3">Add List</h4>

    <div class="table-controls">

        <!-- SHOW ENTRIES -->
        <div class="left-controls">
            <span>Show</span>
            <select id="entriesSelect" class="control-select" onchange="applyEntries()">
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="all">All</option>
            </select>
            <span>entries</span>
        </div>

        <!-- SEARCH -->
        <div class="right-controls">
            <span>Search:</span>
            <input type="text"
                   id="searchInput"
                   class="control-input"
                   placeholder="Shop No"
                   onkeyup="filterTable()">
        </div>

    </div>

    <table class="table table-bordered table-striped" id="dataTable">
        <thead>
            <tr>
                <th>Shop No</th>
                <th>Locker No</th>
                <th>Name</th>
                <th>Bank</th>
                <th>Amount</th>
                <th>Txn Date</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>

        <%
            List<LockerModel> lockerList =
                    (List<LockerModel>) request.getAttribute("lockerList");

            if (lockerList != null && !lockerList.isEmpty()) {
                for (LockerModel l : lockerList) {
        %>
            <tr>
                <td><%= l.getShopNo() %></td>
                <td><%= l.getLockerNo() %></td>
                <td><%= l.getName() %></td>
                <td><%= l.getBankname() %></td>
                <td><%= l.getAmount() %></td>
                <td><%= l.getTxnDate() != null ? sdf.format(l.getTxnDate()) : "" %></td>
                <td>
					<button type="button"
					        class="btn btn-sm btn-warning"
					        onclick="location.href='<%= request.getContextPath() %>/edit?id=<%= l.getId() %>'">
					    Edit
					</button>

					<button type="button"
					        class="btn btn-sm btn-danger"
					        onclick="confirmDelete(<%= l.getId() %>)">
					    Delete
					</button>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="6" class="text-center text-danger">
                    No records found
                </td>
            </tr>
        <%
            }
        %>

        </tbody>
    </table>

    <div class="bottom-buttons">
        <button class="btn btn-success"
                onclick="location.href='<%= request.getContextPath() %>/add'">
            Add
        </button>
        <button class="btn btn-secondary"
                onclick="location.href='<%= request.getContextPath() %>/dashboard'">
            Back
        </button>
    </div>

</div>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<!-- Bootstrap Datepicker JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap-datepicker@1.10.0/dist/js/bootstrap-datepicker.min.js"></script>

<script>
$(function () {
    $('.datepicker').datepicker({
        format: 'yyyy-mm-dd',
        autoclose: true,
        todayHighlight: true,
        endDate: new Date(),

        startView: 0,     // open in DAY view
        minViewMode: 0,  // minimum = DAY selection
        maxViewMode: 2   // ✅ allow YEAR, ❌ block DECADE
    }).on('changeDate', function () {
        document.getElementById("dateForm").submit();
    });
});
</script>

<script>
function applyEntries() {
    let value = document.getElementById("entriesSelect").value;
    let rows = document.querySelectorAll("#dataTable tbody tr");
    rows.forEach((row, index) => {
        row.style.display =
            (value === "all" || index < value) ? "" : "none";
    });
}

function filterTable() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let rows = document.querySelectorAll("#dataTable tbody tr");

    rows.forEach(row => {
        row.style.display =
            row.innerText.toLowerCase().includes(input) ? "" : "none";
    });
}
function confirmDelete(id) {
    if (confirm("Are you sure you want to delete this record?")) {
        window.location.href =
            "<%= request.getContextPath() %>/delete?id=" + id;
    }
}
</script>

</body>
</html>
