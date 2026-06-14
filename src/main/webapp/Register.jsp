<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>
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
            align-items: center;
            justify-content: center;
            padding: 20px;
            background-image: url('imagess/pexels-photo-28984512.webp');
    background-size: cover;                         
    background-position: center;                     
    background-repeat: no-repeat;
        }
        
        .register-container {
            background-color: var(--white);
            border-radius: 12px;
            width: 100%;
            max-width: 450px;
            padding: 40px 30px;
            box-shadow: var(--shadow);
            margin-bottom: 20px;
        }
        
        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .logo {
            width: 70px;
            height: 70px;
            background-color: var(--primary-blue);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        
        .logo svg {
            width: 35px;
            height: 35px;
            fill: white;
        }
        
        h2 {
            color: var(--primary-blue);
            font-size: 1.8rem;
            font-weight: 600;
        }
        
        form {
            text-align: left;
        }
        
        fieldset {
            border: none;
            padding: 0;
            width: 100%;
        }
        
        legend {
            display: none;
        }
        
        label {
            display: block;
            font-weight: 600;
            color: var(--text-gray);
            margin-bottom: 8px;
            font-size: 0.9rem;
        }
        
        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"] {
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
        input[type="email"]:focus,
        input[type="password"]:focus,
        input[type="tel"]:focus {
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
            margin-top: 10px;
        }
        
        input[type="submit"]:hover {
            background-color: var(--dark-blue);
            box-shadow: 0 4px 12px rgba(26, 115, 232, 0.3);
        }
        
        .login-link {
            margin-top: 20px;
            text-align: center;
            color: var(--text-gray);
            font-size: 0.95rem;
        }
        
        .login-link a {
            color: var(--primary-blue);
            text-decoration: none;
            font-weight: 600;
        }
        
        .login-link a:hover {
            text-decoration: underline;
        }
        
        .form-note {
            font-size: 0.8rem;
            color: var(--text-gray);
            margin-top: -15px;
            margin-bottom: 20px;
        }
        
        @media (max-width: 480px) {
            .register-container {
                padding: 30px 20px;
            }
            
            h2 {
                font-size: 1.5rem;
                margin-bottom: 25px;
            }
            
            input[type="text"],
            input[type="email"],
            input[type="password"],
            input[type="tel"],
            input[type="submit"] {
                padding: 12px;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <div class="logo">
                <!-- User plus icon -->
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                    <path d="M15 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm-9-2V7H4v3H1v2h3v3h2v-3h3v-2H6zm9 4c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg>
            </div>
            <h2>Create Account</h2>
        </div>

        <form action="userInsertServlet" method="POST">
            <fieldset>
                <legend>Register</legend>
                
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" placeholder="Enter your full name" required>
                
                <label for="gmail">Email</label>
                <input type="email" id="gmail" name="gmail" placeholder="example@gmail.com" required>
                <p class="form-note">We'll never share your email with anyone else.</p>
                
                <label for="userName">Username</label>
                <input type="text" id="userName" name="userName" placeholder="Choose a username" required>
                
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Create a strong password" required>
                
                <label for="phone">Phone Number</label>
                <input type="tel" id="phone" name="phone" placeholder="Enter your phone number" required>
                
                <input type="submit" value="Register">
            </fieldset>
        </form>
        
        <div class="login-link">
            Already have an account? <a href="Login.jsp">Login</a>
        </div>
    </div>
</body>
</html>