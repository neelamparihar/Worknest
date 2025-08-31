<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Worknest - Task Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f7fc;
        }

        header {
            background-color: #1a237e;
            /* Deep blue background */
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header .logo {
            display: flex;
            align-items: center;
        }

        header .logo img {
            width: 40px;
            /* Logo size */
            height: auto;
            margin-right: 10px;
        }

        header h1 {
            font-size: 1.5rem;
            margin: 0;
        }

        .auth-buttons a {
            background-color: #5c6bc0;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 5px;
            margin-left: 15px;
        }

        .auth-buttons a:hover {
            background-color: #3f51b5;
        }

        footer {
            background-color: #1a237e;
            color: white;
            text-align: center;
            padding: 10px 0;
            position: fixed;
            width: 100%;
            bottom: 0;
        }

        .content {
            padding: 20px;
            text-align: center;
        }

        .project-info {
            margin-top: 20px;
        }

        .button {
            padding: 10px 20px;
            background-color: #5c6bc0;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 20px;
            display: inline-block;
        }

        .button:hover {
            background-color: #3f51b5;
        }
    </style>
</head>

<body>
    <header>
        <!-- Logo and Project Name -->
        <div class="logo">
            <img src="https://www.shutterstock.com/image-vector/bird-falcon-circle-frame-logo-600nw-2488485751.jpg"
                alt="Flying Wings Bird Logo" width="100" height="100">
            <h1>Worknest</h1>
        </div>
        <!-- Signup and Signin buttons -->
        <div class="auth-buttons">
            <a href="<c:url value='/register'/>">Sign Up</a>
            <a href="<c:url value='/login'/>">Sign In</a>
        </div>
    </header>

    <div class="content">
        <h2>About Worknest</h2>
        <div class="project-info">
            <p>Worknest is a task management application that helps teams organize projects, assign tasks to multiple users, and track progress efficiently.</p>
            <p>With Worknest, you can easily create, assign, update, and track tasks across various projects. Our platform is designed to improve collaboration, streamline workflows, and keep your team on track.</p>
        </div>
        <a href="<c:url value='/login'/>" class="button">Get Started</a>
    </div>

    <footer>
        <p>&copy; 2025 Worknest. All rights reserved.</p>
    </footer>
</body>

</html>
