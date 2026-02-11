<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Locker</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body>

<div class="container mt-4">

    <h4 class="mb-3">Edit Locker</h4>

    <!-- 🔴 Error message (if any) -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            ${error}
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/edit">

        <!-- Hidden ID -->
        <input type="hidden" name="id" value="${locker.id}"/>

        <!-- Shop No -->
        <div class="mb-3">
            <label class="form-label">Shop No</label>
            <input type="text"
                   name="shopNo"
                   class="form-control"
                   value="${locker.shopNo}"
                   required>
        </div>

        <!-- Locker No -->
        <div class="mb-3">
            <label class="form-label">Locker No</label>
            <input type="text"
                   name="lockerNo"
                   class="form-control"
                   value="${locker.lockerNo}"
                   required>
        </div>

        <!-- Name -->
        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text"
                   name="name"
                   class="form-control"
                   value="${locker.name}"
                   required>
        </div>

        <!-- Bank Dropdown -->
        <div class="mb-3">
            <label class="form-label">Bank</label>

            <select name="bankId" class="form-select" required>
                <option value="">-- Select Bank --</option>

                <c:forEach var="bank" items="${bankList}">
                    <option value="${bank.id}"
                        ${bank.id == locker.bankId ? 'selected="selected"' : ''}>
                        ${bank.bankName}
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Amount -->
        <div class="mb-3">
            <label class="form-label">Amount</label>
            <input type="number"
                   name="amount"
                   class="form-control"
                   step="0.01"
                   value="${locker.amount}"
                   required>
        </div>

        <!-- Transaction Date -->
        <div class="mb-3">
            <label class="form-label">Txn Date</label>

            <!-- assuming locker.txnDate is java.sql.Date -->
            <input type="date"
                   name="txnDate"
                   class="form-control"
                   value="<fmt:formatDate value='${locker.txnDate}' pattern='yyyy-MM-dd'/>"
                   required>
        </div>

        <!-- Buttons -->
        <div class="mt-4">
            <button type="submit" class="btn btn-primary">
                Update
            </button>

            <a href="${pageContext.request.contextPath}/addlist"
               class="btn btn-secondary ms-2">
                Cancel
            </a>
        </div>

    </form>

</div>

</body>
</html>
