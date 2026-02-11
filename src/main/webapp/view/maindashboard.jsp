<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Main Dashboard</title>

<style>
    body {
        font-family: Arial, Helvetica, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 0;
    }


 /* ===== HEADER ===== */
/* ===== TOP HEADER ===== */
	.top-header {
	    background: linear-gradient(to right, #2f6fb3, #4a98c9);
	    color: white;
	    padding: 14px 25px;
	    display: flex;
	    justify-content: space-between;
	    align-items: center;
	    font-size: 20px;
	    font-weight: 600;
	}
	
	.header-right {
	    display: flex;
	    align-items: center;
	    gap: 12px;
	}
	
	.username {
	    font-size: 16px;
	}
	
	/* User dropdown */
	.user-dropdown {
	    position: relative;
	}
	
	.avatar {
	    background-color: white;
	    color: #2f6fb3;
	    border-radius: 50%;
	    padding: 6px 8px;
	    cursor: pointer;
	    font-size: 16px;
	}
	
	.user-menu {
	    display: none;
	    position: absolute;
	    right: 0;
	    top: 40px;
	    background-color: white;
	    color: #333;
	    min-width: 200px;
	    border-radius: 6px;
	    box-shadow: 0 6px 18px rgba(0,0,0,0.2);
	    z-index: 1000;
	}
	
	.user-menu a {
	    display: block;
	    padding: 10px 15px;
	    text-decoration: none;
	    color: #333;
	    font-size: 14px;
	}
	
	.user-menu a:hover {
	    background-color: #f2f2f2;
	}
	
	.user-menu hr {
	    margin: 5px 0;
	    border: none;
	    border-top: 1px solid #ddd;
	}
	
	/* Show user menu */
	.user-dropdown:hover .user-menu {
	    display: block;
	}
	
	/* ===== NAV BAR ===== */
	.nav-bar {
	    background: linear-gradient(to right, #245a8d, #2f6fb3);
	    padding: 10px 25px;
	    display: flex;
	    align-items: center;
	}
	.nav-left {
    display: flex;
    gap: 25px;
	}
	
	.nav-right {
	    display: flex;
	    gap: 25px;
	    margin-left: auto; /* PUSHES TO RIGHT */
	}
	.nav-item {
    color: white;
    font-size: 15px;
    cursor: pointer;
    text-decoration: none;
    position: relative;
    padding: 8px 10px;
	}
	
	/* Dropdown */
	.dropdown-menu {
	    display: none;
	    position: absolute;
	    top: 100%;          /* IMPORTANT */
	    left: 0;
	    background-color: white;
	    min-width: 160px;
	    border-radius: 6px;
	    box-shadow: 0 6px 15px rgba(0,0,0,0.2);
	    z-index: 1000;
	    padding: 8px 0;
	}

	
	.dropdown-menu a {
	    display: block;
	    padding: 10px 14px;
	    color: #333;
	    text-decoration: none;
	    font-size: 14px;
	}
	
	.dropdown-menu a:hover {
	    background-color: #f2f2f2;
	}
	
	.nav-item:hover .dropdown-menu,
	.dropdown-menu:hover {
	    display: block;
	}

    /* ===== CONTAINER ===== */
    .container {
        width: 90%;
        margin: 30px auto;
        background-color: #ffffff;
        padding: 20px;
        border-radius: 6px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    /* Top controls */
    .top-controls {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
    }

    .top-controls select,
    .top-controls input {
        padding: 6px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    /* Table */
    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 10px;
        text-align: center;
    }

    th {
        background-color: #34495e;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }
</style>

<script>
    function applyTableFilters() {
        var entryLimit = document.getElementById("entryLimit").value;
        var searchText = document.getElementById("shopSearch").value.toUpperCase();
        var table = document.getElementById("dashboardTable");
        var rows = table.getElementsByTagName("tr");

        var visibleCount = 0;

        for (var i = 1; i < rows.length; i++) {
            var shopCell = rows[i].getElementsByTagName("td")[1];
            var showRow = true;

            if (shopCell) {
                var shopText = shopCell.innerText.toUpperCase();
                if (!shopText.includes(searchText)) {
                    showRow = false;
                }
            }

            if (showRow && visibleCount < entryLimit) {
                rows[i].style.display = "";
                visibleCount++;
            } else {
                rows[i].style.display = "none";
            }
        }
    }
</script>
</head>

<body>
<%
    String user = (String) session.getAttribute("username");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/view/login.jsp");
        return;
    }
%>

<!-- ===== TOP HEADER ===== -->
<div class="top-header">
    <div class="header-left">
        Welcome to BRMS
    </div>

    <div class="header-right">
        <span class="username">Hi Admin</span>
        <div class="user-dropdown">
            <div class="avatar">👤</div>
            <div class="user-menu">
                <a href="#">My Profile</a>
                <a href="${pageContext.request.contextPath}/change-password"class="btn btn-warning">Change Password</a>
                <a href="#">Help</a>
                <hr>
               <a href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </div>
    </div>
</div>

<!-- ===== NAV BAR ===== -->
<!-- ===== NAV BAR ===== -->
<div class="nav-bar">

    <!-- Left -->
    <div class="nav-left">
        <a href="${pageContext.request.contextPath}/dashboard" class="nav-item">Home</a>
    </div>

    <!-- Right -->
    <div class="nav-right">
        <div class="nav-item dropdown">
            Master
            <div class="dropdown-menu">
               <a href="<%= request.getContextPath() %>/addlist" class="btn btn-success">Add</a>
                <a href="<%= request.getContextPath() %>/release" class="btn btn-success">Release</a>
            </div>
        </div>

        <div class="nav-item dropdown">
            Reports
            <div class="dropdown-menu">
                <a href="#">Daily</a>
                <a href="#">Monthly</a>
            </div>
        </div>
    </div>

</div>





<!-- ===== MAIN CONTAINER ===== -->
<div class="container">

    <div class="top-controls">
        <!-- Show Entries -->
        <div>
            Show
            <select id="entryLimit" onchange="applyTableFilters()">
                <option value="5" selected>5</option>
                <option value="10">10</option>
                <option value="100">100</option>
            </select>
            entries
        </div>

        <!-- Search -->
        <div>
            Search:
            <input type="text" id="shopSearch"
                   placeholder="Shop No"
                   onkeyup="applyTableFilters()">
        </div>
    </div>

    <!-- Table -->
    <table id="dashboardTable">
        <thead>
            <tr>
                <th>S.No</th>
                <th>Shop No</th>
                <th>Bank No</th>
                <th>Name</th>
                <th>Status</th>
            </tr>
        </thead>	
        <tbody>
            <tr><td>1</td><td>SHOP001</td><td>BANK101</td><td>ABC Stores</td><td>Active</td></tr>
            <tr><td>2</td><td>SHOP002</td><td>BANK102</td><td>XYZ Mart</td><td>Inactive</td></tr>
            <tr><td>3</td><td>SHOP003</td><td>BANK103</td><td>PQR Shop</td><td>Active</td></tr>
            <tr><td>4</td><td>SHOP004</td><td>BANK104</td><td>LMN Store</td><td>Active</td></tr>
            <tr><td>5</td><td>SHOP005</td><td>BANK105</td><td>DEF Mart</td><td>Inactive</td></tr>
            <tr><td>6</td><td>SHOP004</td><td>BANK104</td><td>LMN Store</td><td>Active</td></tr>
            <tr><td>7</td><td>SHOP005</td><td>BANK105</td><td>DEF Mart</td><td>Inactive</td></tr>
            <tr><td>8</td><td>SHOP004</td><td>BANK104</td><td>LMN Store</td><td>Active</td></tr>
            <tr><td>9</td><td>SHOP005</td><td>BANK105</td><td>DEF Mart</td><td>Inactive</td></tr>
        </tbody>
    </table>

</div>

</body>
</html>
