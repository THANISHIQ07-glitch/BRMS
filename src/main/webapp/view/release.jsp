<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, java.text.SimpleDateFormat, com.my.master.model.LockerModel" %>

<!DOCTYPE html>
<html>
<head>
<title>Release Page</title>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
	.top-bar {
	    display: flex;
	    justify-content: space-between;
	    align-items: center;
	    margin: 15px 30px 0 30px;
	}
	.top-right input {
	    margin-right: 6px;
	}
	.bottom-buttons {
    margin-top: 25px;
    display: flex;
    justify-content: center;   
    gap: 12px;                 
	}
	.bottom-buttons button {
    min-width: 120px;
	}
</style>
</head>
<body class="bg-light">


<div class="top-bar">

    <!-- RIGHT : FROM / TO -->
    <form method="get"
          action="<%= request.getContextPath() %>/release"
          class="top-right ms-auto d-flex align-items-center">

        <input type="hidden" name="id" value="${id}">

        <label class="date-label">From</label>
        <input type="date"
               name="fromDate"
               value="${fromDate}"
               class="date-input"
               onchange="this.form.submit()">

        <label class="date-label">To</label>
        <input type="date"
               name="toDate"
               value="${toDate}"
               class="date-input"
               onchange="this.form.submit()">
    </form>

</div>



<div class="container mt-4">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            Release Details
        </div>

        <div class="card-body">
        
        
      <form id="releaseForm"  method="post" action="<%= request.getContextPath() %>/confirmRelease">
		<table class="table table-bordered table-striped">
		    <thead class="table-dark">
		        <tr>
		            <th>Select</th>
		            <th>Shop No</th>
		            <th>Locker No</th>
		            <th>Name</th>
		            <th>Amount</th>
		            <th>Date</th>
		            <th>Release Date</th>
		            <th>Interest</th>
		            <th>No of days</th>
		            <th>Total Amount</th>
		            <th>Status</th>
		        </tr>
		    </thead>
		    <tbody>

    <%
        List<LockerModel> lockerList =  (List<LockerModel>) request.getAttribute("lockerList");

        if (lockerList != null && !lockerList.isEmpty()) {
            for (LockerModel l : lockerList) {
    %>
        <tr>
            <td class="text-center">
                <input type="radio" name="selectedLocker" value="<%= l.getId() %>">
            </td>
            <td><%= l.getShopNo() %></td>
            <td><%= l.getLockerNo() %></td>
            <td><%= l.getName() %></td>
            <td><%= l.getAmount() %></td>
            <td><%= l.getTxnDate() %></td>
            <td>-</td>
            <td>-</td>
            <td>-</td>
            <td>-</td>
            <td></td>
	        </tr>
			    <%
			            }
			        } else {
			    %>
			        <tr>
			            <td colspan="9" class="text-center text-danger">
			                No records found
			            </td>
			        </tr>
			    <%
			        }
			    %>
			
			    </tbody>
			</table>
			
<div class="modal fade" id="releaseModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">


            <div class="modal-body">

                <div class="mb-3">
                    <label class="form-label">Release Date</label>
                    <input type="date"
                           name="releaseDate"
                           class="form-control"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Interest</label>
                    <input type="number"
                           name="interest"
                           class="form-control"
                           step="0.01"
                           required>
                </div>

            </div>

            <div class="modal-footer">
            
                <button type="submit" class="btn btn-success">
                    Submit
                </button>
                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Cancel
                </button>
            </div>

        </div>
    </div>
</div>
			

				<div class="bottom-buttons">
				<button type="button"
				        class="btn btn-success"
				        onclick="openReleaseModal()">
				    Release
				</button>

			    <button type="button"
			            class="btn btn-secondary"
			            onclick="location.href='<%= request.getContextPath() %>/dashboard'">
			        Back
			    </button>
				</div>
				
            </form>
<script>
function openReleaseModal() {
    const selected =
        document.querySelector('input[name="selectedLocker"]:checked');

    if (!selected) {
        alert("Please select a locker before releasing.");
        return;
    }

    const modal = new bootstrap.Modal(
        document.getElementById('releaseModal')
    );
    modal.show();
}
</script>

</body>
</html>
