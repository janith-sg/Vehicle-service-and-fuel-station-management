<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    
    <title>Login</title>
    <style>
        :root {
            --primary-blue: #1a73e8;
            --secondary-blue: #4285f4;
            --light-blue: #e8f0fe;
            --dark-blue: #0d47a1;
            --white: #ffffff;
            --light-gray: #f8f9fa;
            --text-dark: #202124;
            --text-gray: #5f6368;
            --shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
        }
        
        body {
            background-color: var(--light-gray);
            color: var(--text-dark);
            line-height: 1.6;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        header {
            background-color: var(--primary-blue);
            color: white;
            padding: 15px 0;
            text-align: center;
            box-shadow: var(--shadow);
        }
        
        main {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background-image: url('imagess/pexels-photo-28984512.webp');
    background-size: cover;                         
    background-position: center;                     
    background-repeat: no-repeat;
        }
        
        .login-container {
            background-color: var(--white);
            border-radius: 12px;
            width: 100%;
            max-width: 400px;
            padding: 40px 30px;
            box-shadow: var(--shadow);
            margin-bottom: 20px;
            text-align: center;
                                
        }
        
        .logo {
            width: 80px;
            height: 80px;
            background-color: var(--primary-blue);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        
        .logo svg {
            width: 40px;
            height: 40px;
            fill: white;
        }
        
        h2 {
            color: var(--primary-blue);
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 30px;
        }
        
        form {
            text-align: left;
        }
        
        label {
            display: block;
            font-weight: 600;
            color: var(--text-gray);
            margin-bottom: 8px;
            font-size: 0.9rem;
        }
        
        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 14px;
            margin-bottom: 20px;
            border: 2px solid #dfe1e5;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
            outline: none;
        }
        
        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.2);
        }
        
        input[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: var(--primary-blue);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        input[type="submit"]:hover {
            background-color: var(--dark-blue);
            box-shadow: 0 4px 12px rgba(26, 115, 232, 0.3);
        }
        
        .forgot-password {
            margin-top: 15px;
            text-align: center;
        }
        
        .forgot-password a {
            color: var(--primary-blue);
            text-decoration: none;
            font-size: 0.9rem;
        }
        
        .forgot-password a:hover {
            text-decoration: underline;
        }
        
        .register-link {
            margin-top: 30px;
            text-align: center;
            color: var(--text-gray);
            font-size: 0.95rem;
        }
        
        .register-link a {
            color: var(--primary-blue);
            text-decoration: none;
            font-weight: 600;
        }
        
        .register-link a:hover {
            text-decoration: underline;
        }
        
        footer {
            padding: 15px;
            text-align: center;
            color: var(--text-gray);
            font-size: 0.8rem;
            background-color: var(--primary-blue);
            border-top: 1px solid #e5e5e5;
        }
        
        @media (max-width: 480px) {
            .login-container {
                padding: 30px 20px;
            }
            
            h2 {
                font-size: 1.5rem;
                margin-bottom: 25px;
            }
            
            input[type="text"],
            input[type="password"],
            input[type="submit"] {
                padding: 12px;
            }
        }
    </style>
</head>
<body>
    <header>
        <!-- Can be populated based on your header.css content -->
    </header>

    <main>
    <div class="back">
        <div class="login-container">
            <div class="logo">
                <!-- User icon -->
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                    <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg>
            </div>
            <h2>Welcome Back</h2>
            <form action="LoginServlet" method="POST">
                <label for="userName">Username</label>
                <input type="text" id="userName" name="userName" placeholder="Enter your username" required>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>

                <input type="submit" value="Login">
            </form>
           
            <div class="register-link">
                Don't have an account? <a href="Register.jsp">Sign up</a>
            </div>
        </div>
        </div>
    </main>

    <footer>
        <!-- Can be populated based on your footer.css content -->
        <p>&copy; 2025 AutoHub. All rights reserved.</p>
    </footer>
</body>
</html>