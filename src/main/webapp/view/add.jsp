<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Record</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">

<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>


<style>
    body {
        background-color: #f4f6f9;
        font-family: Arial, Helvetica, sans-serif;
    }

    .form-box {
        max-width: 600px;
        margin: 40px auto;
        background: #fff;
        padding: 25px;
        border-radius: 6px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
</style>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const fp = flatpickr("#txnDate", {
        dateFormat: "d-m-Y",     // ✅ dd-mm-yyyy
        defaultDate: "today",   // ✅ today by default

        monthSelectorType: "dropdown",
        yearSelectorType: "dropdown",
        disableMobile: true,

        onMonthChange: function(selectedDates, dateStr, instance) {
            restrictMonth(instance);
        },
        onYearChange: function(selectedDates, dateStr, instance) {
            restrictMonth(instance);
        }
    });

    // Calendar icon click
    document.getElementById("calendarIcon")
        .addEventListener("click", function () {
            fp.open();
        });

    function restrictMonth(instance) {
        const year  = instance.currentYear;
        const month = instance.currentMonth; // 0-based

        instance.set("minDate", new Date(year, month, 1));
        instance.set("maxDate", new Date(year, month + 1, 0));
    }

	});
	function checkShopNo() {
	    const shopNo = document.getElementById("shopNo").value;
	    if (!shopNo) return;
	
	    fetch("<%= request.getContextPath() %>/validate/shopNo?shopNo=" + shopNo)
	        .then(res => res.json())
	        .then(data => {
	            if (data.exists) {
	                document.getElementById("shopNoError").innerText =
	                    "Shop No already exists";
	            } else {
	                document.getElementById("shopNoError").innerText = "";
	            }
	        });
	}
	
	function checkLockerNo() {
	    const lockerNo = document.getElementById("lockerNo").value;
	    if (!lockerNo) return;
	
	    fetch("<%= request.getContextPath() %>/validate/lockerNo?lockerNo=" + lockerNo)
	        .then(res => res.json())
	        .then(data => {
	            if (data.exists) {
	                document.getElementById("lockerNoError").innerText =
	                    "Locker No already exists";
	            } else {
	                document.getElementById("lockerNoError").innerText = "";
	            }
	        });
	}
</script>

</head>
<body>

<div class="form-box">
    <h4 class="mb-4 text-center"><b>Add Details</b></h4>


	    <form action="<%= request.getContextPath() %>/add"
	      method="post">
	
		<div class="mb-3">
		    <label class="form-label">Shop No</label>
		    <input type="text" name="shopNo" id="shopNo" class="form-control" onblur="checkShopNo()" required>
		    <small id="shopNoError" class="text-danger"></small>
		</div>

	
		<div class="mb-3">
		    <label class="form-label">Locker No</label>
		    <input type="text" name="lockerNo" id="lockerNo" class="form-control"  onblur="checkLockerNo()" required>
		    <small id="lockerNoError" class="text-danger"></small>
		</div>
	
	    <div class="mb-3">
	        <label class="form-label">Name</label>
	        <input type="text" name="name" class="form-control" required>
	    </div>
	    
			<div class="mb-3">
			    <label class="form-label">Bank</label>
			
			    <select name="bankId" class="form-select" required>
			        <option value="">-- Select Bank --</option>
			
			        <c:forEach var="bank" items="${bankList}">
			            <option value="${bank.id}">
			                ${bank.bankName}
			            </option>
			        </c:forEach>
			    </select>
			</div>

	    <div class="mb-3">
	        <label class="form-label">Amount</label>
	        <input type="number" name="amount"
	               class="form-control"
	               step="0.01" required>
	    </div>
	
		<div class="mb-3">
   		 <label class="form-label">Date</label>
			 <div class="input-group">
      		  <input type="text"  id="txnDate" name="txnDate"  class="form-control" placeholder="dd-mm-yyyy"  required>
			 <span class="input-group-text" id="calendarIcon"  style="cursor:pointer;">📅</span>
    		</div>
		</div>

	
	    <div class="text-center mt-4">
	        <button type="submit" class="btn btn-success">
	            Save
	        </button>
	
	        <a href="<%= request.getContextPath() %>/addlist"
	           class="btn btn-secondary ms-2">
	            Cancel
	        </a>
	    </div>
	
	</form>

</div>

</body>
</html>
