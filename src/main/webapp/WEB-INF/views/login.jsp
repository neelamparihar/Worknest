<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  /* General body styling */
  body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f4f7fc; /* Light background */
      margin: 0;
      padding: 0;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
  }

  /* Header styling */
  header {
      background-color: #1a237e; /* Deep blue color */
      color: white;
      padding: 15px 30px;
      display: flex;
      justify-content: space-between;
      align-items: center;
  }

  header h1 {
      font-size: 1.5rem;
      margin: 0;
  }

  header .auth-buttons a {
      background-color: #5c6bc0;
      color: white;
      text-decoration: none;
      padding: 10px 20px;
      border-radius: 5px;
      margin-left: 15px;
  }

  header .auth-buttons a:hover {
      background-color: #3f51b5;
  }

  /* Main content styling */
  main {
      flex: 1;
      padding: 20px;
  }

  h2 {
      text-align: center;
      color: #1a237e; /* Deep blue */
      margin-bottom: 25px;
  }

  form {
      max-width: 400px;
      margin: 0 auto;
      background-color: #ffffff; /* White background for form */
      padding: 30px 25px;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      display: flex;
      flex-direction: column;
      gap: 15px;
  }

  label {
      font-weight: bold;
      margin-bottom: 6px;
      color: #1a237e;
  }

  input[type="email"],
  input[type="password"] {
      width: 100%;
      padding: 10px 12px;
      border: 1px solid #8f9779;
      border-radius: 5px;
      font-size: 14px;
      box-sizing: border-box;
      transition: border 0.3s, box-shadow 0.3s;
      background-color: #fafaf0;
  }

  input[type="email"]:focus,
  input[type="password"]:focus {
      border-color: #5c6bc0; /* Blue focus border */
      box-shadow: 0 0 5px rgba(92,107,192,0.3);
      outline: none;
  }

  button.btn {
      background-color: #5c6bc0;
      color: white;
      border: none;
      padding: 12px;
      border-radius: 5px;
      cursor: pointer;
      font-size: 16px;
      transition: background-color 0.3s, transform 0.2s;
      align-self: center;
      width: 50%;
  }

  button.btn:hover {
      background-color: #3f51b5; /* Darker blue on hover */
      transform: translateY(-2px);
  }

  .error {
      color: #b22222;
      font-size: 13px;
      margin-top: -10px;
      margin-bottom: 10px;
      text-align: center;
  }

  p {
      text-align: center;
      margin-top: 15px;
      font-size: 14px;
  }

  p a {
      color: #5c6bc0;
      text-decoration: none;
  }

  p a:hover {
      text-decoration: underline;
  }

  /* Footer styling */
  footer {
      background-color: #1a237e;
      color: white;
      text-align: center;
      padding: 10px 0;
      margin-top: auto;
  }
</style>

<!-- Header -->
<header>
    <h1>Worknest</h1>
    <div class="auth-buttons">
        <a href="<c:url value='/login'/>">Login</a>
        <a href="<c:url value='/register'/>">Register</a>
    </div>
</header>

<!-- Main Content -->
<main>
    <h2>Login</h2>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form method="post" action="login">
        <label for="email">Email</label>
        <input type="email" name="email" id="email" required/>

        <label for="password">Password</label>
        <input type="password" name="password" id="password" required/>

        <button class="btn" type="submit">Login</button>
    </form>

    <p>Don't have an account? <a href="<c:url value='/register'/>">Register</a></p>
</main>

<!-- Footer -->
<footer>
    <p>&copy; 2025 Worknest. All rights reserved.</p>
</footer>
