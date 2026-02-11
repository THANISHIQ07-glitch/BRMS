<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>BRMS Login</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
    body {
        height: 100vh;
        margin: 0;
        background: linear-gradient(120deg, #9fd3e6, #e55d87);
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Segoe UI', sans-serif;
    }

    .login-wrapper {
        width: 100%;
        position: absolute;
        top: 30px;
        text-align: center;
    }

    .page-title {
        color: #fff;
        letter-spacing: 4px;
        font-weight: 600;
        margin-bottom: 8px;
    }

    .title-hr {
        width: 120px;
        margin: 0 auto 40px auto;
        border: 1px solid rgba(255,255,255,0.6);
    }

    .login-card {
        background: rgba(0, 0, 0, 0.6);
        padding: 40px 35px;
        width: 380px;
        margin: auto;
        border-radius: 12px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.45);
    }

    .login-card h3 {
        color: #fff;
        margin-bottom: 30px;
        letter-spacing: 2px;
        font-weight: 500;
        text-align: center;
    }

    .input-group {
        display: flex;
        align-items: center;
        border-bottom: 1px solid rgba(255,255,255,0.6);
        margin-bottom: 28px;
        padding-bottom: 8px;
    }

    .input-group input {
    flex: 1;
    background-color: transparent !important;
    border: none;
    outline: none;
    box-shadow: none !important;

    color: #ffffff !important;
    font-size: 15px;
    padding: 4px 0;
	}

    .input-group input::placeholder {
        color: rgba(255,255,255,0.7);
    }

    .input-group i {
        color: #fff;
        font-size: 17px;
        margin-left: 10px;
    }

    /* Smaller button */
    .login-btn {
        margin-top: 25px;
        background: #ffffff;
        color: #333;
        border: none;
        padding: 8px 30px;
        font-weight: 600;
        letter-spacing: 1px;
        border-radius: 25px;
        display: block;
        margin-left: auto;
        margin-right: auto;
        transition: all 0.3s;
    }

    .login-btn:hover {
        background: #ff5e9c;
        color: #fff;
    }
   .form-label {
    color: #ffffff;
    font-size: 14px;
    margin-bottom: 6px;
    display: block;
	}

	.input-group:focus-within + .form-label {
    color: #ff5e9c;
	}
	.input-group input:focus {
    background-color: transparent !important;
    box-shadow: none !important;
    color: #ffffff !important;
	}
		:root {
	    --focus-pink: #ff5e9c;
	}
	
	/* Label color on focus */
	.mb-4:focus-within .form-label {
	    color: var(--focus-pink);
	}
	
	/* Underline color on focus */
	.input-group:focus-within {
	    box-shadow: 0 1px 0 0 var(--focus-pink);
	}
	
	/* Icon color on focus */
	.input-group input:focus + i {
	    color: var(--focus-pink);
	}
	/* 🔥 Fix browser autofill background (Chrome/Edge) */
	input:-webkit-autofill,
	input:-webkit-autofill:hover,
	input:-webkit-autofill:focus,
	input:-webkit-autofill:active {
	    -webkit-box-shadow: 0 0 0 1000px transparent inset !important;
	    -webkit-text-fill-color: #ffffff !important;
	    transition: background-color 5000s ease-in-out 0s;
	}
	
	/* 🔥 Fix text selection background */
	.input-group input::selection {
	    background: transparent;
	    color: #ffffff;
	}
	
	.input-group input::-moz-selection {
	    background: transparent;
	    color: #ffffff;
	}
	  
</style>
</head>

<body>

<<div class="login-wrapper">
    <h2 class="page-title">BRMS</h2>
    <hr class="title-hr">

    <div class="login-card">
        <h3>LOGIN</h3>

        <form action="${pageContext.request.contextPath}/login" method="post">

            <div class="mb-4 text-start">
                <label class="form-label">Username</label>
                <div class="input-group">
                    <input type="text" name="username" placeholder="Enter Username" required>
                    <i class="fa fa-user"></i>
                </div>
            </div>

            <div class="mb-4 text-start">
                <label class="form-label">Password</label>
                <div class="input-group">
                    <input type="password" name="password" placeholder="Enter Password" required>
                    <i class="fa fa-lock"></i>
                </div>
            </div>

            <button type="submit" class="login-btn w-100">LOGIN</button>

            <c:if test="${not empty error}">
                <div class="text-danger mt-2 text-center">${error}</div>
            </c:if>

        </form>
    </div>
</div>


</body>
</html>
