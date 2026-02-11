<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Change Password</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
            font-family: "Segoe UI", sans-serif;
        }

        /* Header */
        .top-bar {
            background: linear-gradient(90deg, #2c6fb2, #3f8ccf);
            color: #fff;
            padding: 14px 24px;
            font-size: 20px;
            font-weight: 600;
        }

        .user-info {
            float: right;
            font-size: 16px;
        }

        /* Nav bar */
        .nav-bar {
            background: linear-gradient(90deg, #1f4e79, #2c6fb2);
            padding: 10px 24px;
        }

        .nav-bar a {
            color: #fff;
            margin-right: 25px;
            text-decoration: none;
            font-weight: 500;
        }

        /* Card */
        .card-box {
            max-width: 420px;
            margin: 80px auto;
            background: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        .rule {
            font-size: 14px;
            margin: 4px 0;
            color: red;
        }

        .rule.valid {
            color: green;
        }
    </style>
</head>

<body>

<!-- Change Password Card -->
<div class="card-box">
    <h4 class="mb-4 text-center">Change Password</h4>

    <form action="${pageContext.request.contextPath}/change-password" method="post">

        <div class="mb-3">
            <label class="form-label">Current Password *</label>
            <input type="password" class="form-control" name="oldPassword" required>
        </div>

        <div class="mb-2">
            <label class="form-label">New Password *</label>
            <input type="password" class="form-control" id="newPassword"
                   name="newPassword" required onkeyup="checkPasswordRules()">
        </div>

        <!-- Rules -->
        <div class="mb-3">
            <div id="rule-upper" class="rule">Must contain at least one uppercase letter</div>
            <div id="rule-number" class="rule">Must contain at least one number</div>
            <div id="rule-special" class="rule">Must contain at least one special character</div>
            <div id="rule-length" class="rule">Minimum 8 characters</div>
        </div>

        <div class="mb-3">
            <label class="form-label">Confirm Password *</label>
            <input type="password" class="form-control" name="confirmPassword" required>
        </div>


        <div class="d-flex gap-2">
          	<button class="btn btn-primary w-50">SUBMIT</button>
		    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary w-50"> Back</a>
		</div>
        

        <!-- Messages -->
        <c:if test="${not empty error}">
            <div class="text-danger mt-3 text-center">${error}</div>
        </c:if>

        <c:if test="${not empty success}">
            <div class="text-success mt-3 text-center">${success}</div>
        </c:if>

    </form>
</div>

<script>
function checkPasswordRules() {
    let pwd = document.getElementById("newPassword").value;

    toggle("rule-upper", /[A-Z]/.test(pwd));
    toggle("rule-number", /\d/.test(pwd));
    toggle("rule-special", /[!@#$%^&*(),.?":{}|<>]/.test(pwd));
    toggle("rule-length", pwd.length >= 8);
}

function toggle(id, condition) {
    document.getElementById(id).classList.toggle("valid", condition);
}
</script>

</body>
</html>
