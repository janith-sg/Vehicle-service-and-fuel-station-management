<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- If you want to use an external file, save the CSS below as profile.css and link here -->
    <!-- <link rel="stylesheet" href="profile.css"> -->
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
        }
        .container {
            max-width: 480px;
            margin: 40px auto;
            padding: 20px;
        }
        .profile-card {
            background-color: var(--white);
            border-radius: 12px;
            padding: 30px 30px 22px 30px;
            box-shadow: var(--shadow);
        }
        .profile-card h1, .profile-card legend {
            color: var(--primary-blue);
            font-size: 1.6rem;
            font-weight: 600;
            margin-bottom: 18px;
            text-align: center;
        }
        form {
            width: 100%;
        }
        fieldset {
            border: none;
            padding: 0;
            margin: 0;
        }
        .form-group {
            margin-bottom: 18px;
        }
        label {
            font-weight: 600;
            color: var(--text-gray);
            font-size: 0.97rem;
            margin-bottom: 5px;
            display: block;
            letter-spacing: 0.5px;
        }
        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 12px 14px;
            border: 1.5px solid var(--light-blue);
            border-radius: 8px;
            background: var(--white);
            font-size: 1.04rem;
            color: var(--text-dark);
            transition: border 0.2s;
        }
        input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus {
            border-color: var(--primary-blue);
            outline: none;
        }
        input[readonly] {
            background: #f1f3f4;
            color: #888;
            border-left: 4px solid var(--primary-blue);
        }
        input[type="submit"] {
            background-color: var(--primary-blue);
            color: var(--white);
            border: none;
            border-radius: 7px;
            padding: 14px 0;
            width: 100%;
            font-size: 1.07em;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 8px;
            letter-spacing: 0.5px;
        }
        input[type="submit"]:hover {
            background-color: var(--dark-blue);
            box-shadow: 0 4px 12px rgba(26, 115, 232, 0.18);
        }
        @media (max-width: 600px) {
            .container, .profile-card {
                padding: 12px;
            }
            .profile-card h1, .profile-card legend {
                font-size: 1.2rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="profile-card">
            
            <%
                String id=request.getParameter("id");
                String name=request.getParameter("name");
                String gmail=request.getParameter("gmail");
                String userName=request.getParameter("userName");
                String password=request.getParameter("password");
                String phone=request.getParameter("phone");
            %>
            <form action="UpdateProfileServlet" method="POST">
                <fieldset>
                    <legend>Update Profile</legend>
                    <div class="form-group">
                        <label for="id">User ID:</label>
                        <input type="text" id="id" name="id" value="<%=id %>" readonly>
                    </div>
                    <div class="form-group">
                        <label for="name">Name:</label>
                        <input type="text" id="name" name="name" value="<%=name %>" required>
                    </div>
                    <div class="form-group">
                        <label for="gmail">Gmail:</label>
                        <input type="text" id="gmail" name="gmail" value="<%=gmail %>" required>
                    </div>
                    <div class="form-group">
                        <label for="userName">UserName:</label>
                        <input type="text" id="userName" name="userName" value="<%=userName %>" required>
                    </div>
                    <div class="form-group">
                        <label for="password">Password:</label>
                        <input type="text" id="password" name="password" value="<%=password %>" required>
                    </div>
                    <div class="form-group">
                        <label for="phone">Phone:</label>
                        <input type="text" id="phone" name="phone" value="<%=phone %>" required>
                    </div>
                    <input type="submit" name="submit" value="Update">
                </fieldset>
            </form>
        </div>
    </div>
</body>
</html>
