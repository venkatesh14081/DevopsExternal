<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Signup Form</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- ===== CSS STYLING ===== -->
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(135deg, #FF0000, #0000FF);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            background: #ffffff;
            width: 100%;
            max-width: 400px;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .title {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #333333;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            font-size: 13px;
            color: #777777;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-size: 14px;
            color: #555555;
            margin-bottom: 5px;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            border-radius: 6px;
            border: 1px solid #cccccc;
            font-size: 14px;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #4e54c8;
            outline: none;
            box-shadow: 0 0 0 2px rgba(78, 84, 200, 0.2);
        }

        .btn-submit {
            width: 100%;
            margin-top: 10px;
            padding: 10px 0;
            border: none;
            border-radius: 6px;
            background: #4e54c8;
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s, transform 0.1s;
        }

        .btn-submit:hover {
            background: #3c41a8;
        }

        .btn-submit:active {
            transform: scale(0.98);
        }

        .footer-text {
            margin-top: 15px;
            text-align: center;
            font-size: 12px;
            color: #999999;
        }

        @media (max-width: 480px) {
            .container {
                margin: 0 15px;
                padding: 20px;
            }
        }
    </style>

    <!-- ===== JavaScript Validation ===== -->
    <script>
        function validateForm() {
            var form = document.forms["signupForm"];
            var name = form["name"].value.trim();
            var email = form["email"].value.trim();
            var password = form["password"].value;
            var confirmPassword = form["confirmPassword"].value;

            if (name === "") {
                alert("Name is required");
                return false;
            }

            if (email === "") {
                alert("Email is required");
                return false;
            }

            if (email.indexOf("@") === -1 || email.indexOf(".") === -1) {
                alert("Enter a valid email");
                return false;
            }

            if (password.length < 6) {
                alert("Password must be at least 6 characters");
                return false;
            }

            if (password !== confirmPassword) {
                alert("Passwords do not match");
                return false;
            }

            return true; // allow submit
        }
    </script>
</head>
<body>

<div class="container">
    <div class="title">Create Account</div>
    <div class="subtitle">Sign up to continue</div>

    <form name="signupForm" action="signup" method="post" onsubmit="return validateForm()">

        <div class="form-group">
            <label for="name">Full Name</label>
            <input id="name" type="text" name="name" placeholder="Enter your name">
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input id="email" type="text" name="email" placeholder="you@example.com">
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input id="password" type="password" name="password" placeholder="At least 6 characters">
        </div>

        <div class="form-group">
            <label for="confirmPassword">Confirm Password</label>
            <input id="confirmPassword" type="password" name="confirmPassword" placeholder="Re-enter password">
        </div>

        <button type="submit" class="btn-submit">Sign Up</button>
    </form>

    <div class="footer-text">
        Already have an account? (You can mention login here in your report)
    </div>
</div>

</body>
</html>