<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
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
            max-width: 800px;
            margin: 40px auto;
            padding: 20px;
        }
        
        .profile-card {
            background-color: var(--white);
            border-radius: 12px;
            padding: 30px;
            box-shadow: var(--shadow);
            margin-bottom: 20px;
        }
        
        .profile-header {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 2px solid var(--light-blue);
            padding-bottom: 20px;
        }
        
        .profile-avatar {
            width: 80px;
            height: 80px;
            background-color: var(--primary-blue);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2rem;
            font-weight: bold;
            margin-right: 20px;
        }
        
        h1 {
            color: var(--primary-blue);
            font-size: 2rem;
            font-weight: 600;
        }
        
        .profile-info {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 15px;
        }
        
        .info-item {
            margin-bottom: 15px;
        }
        
        .info-label {
            font-weight: 600;
            color: var(--text-gray);
            margin-bottom: 5px;
            display: block;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .info-value {
            font-size: 1.1rem;
            color: var(--text-dark);
            background-color: var(--light-blue);
            padding: 12px 15px;
            border-radius: 8px;
            border-left: 4px solid var(--primary-blue);
        }
        
        .actions {
            display: flex;
            gap: 10px;
            margin-top: 30px;
        }
        
        button {
            cursor: pointer;
            padding: 12px 24px;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            font-size: 1rem;
        }
        
        .btn-primary {
            background-color: var(--primary-blue);
            color: white;
        }
        
        .btn-primary:hover {
            background-color: var(--dark-blue);
            box-shadow: 0 4px 12px rgba(26, 115, 232, 0.3);
        }
        
        .btn-secondary {
            background-color: white;
            color: var(--primary-blue);
            border: 2px solid var(--primary-blue);
        }
        
        .btn-secondary:hover {
            background-color: var(--light-blue);
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: var(--text-gray);
        }
        
        @media (max-width: 600px) {
            .container {
                padding: 15px;
                margin: 20px auto;
            }
            
            .profile-card {
                padding: 20px;
            }
            
            .profile-avatar {
                width: 60px;
                height: 60px;
                font-size: 1.5rem;
            }
            
            h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="profile-card">
            <div class="profile-header">
                <div class="profile-avatar">
                    <c:if test="${not empty user}">
                        ${user.name.charAt(0)}
                    </c:if>
                    <c:if test="${empty user}">
                        ?
                    </c:if>
                </div>
                <h1>Your Profile</h1>
            </div>
            
            <c:if test="${not empty user}">
                <div class="profile-info">
                    <div class="info-item">
                        <span class="info-label">ID</span>
                        <div class="info-value">${user.id}</div>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Name</span>
                        <div class="info-value">${user.name}</div>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Email</span>
                        <div class="info-value">${user.gmail}</div>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Username</span>
                        <div class="info-value">${user.userName}</div>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Password</span>
                        <div class="info-value">••••••••</div>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Phone</span>
                        <div class="info-value">${user.phone}</div>
                    </div>
                </div>
                
                <div class="actions">
                    <a href="UpdateProfile.jsp?id=${user.id}&name=${user.name}&gmail=${user.gmail}&userName=${user.userName}&password=${user.password}&phone=${user.phone}">
                        <button class="btn-primary" type="button">Edit Profile</button>
                    </a>
                    
                    <form action="LogoutServlet" method="get">
                        <button class="btn-secondary" type="submit">Logout</button>
                    </form>
                    <form action="CustomerDashboard.jsp" method="get">
                        <button class="btn-secondary" type="submit">GoBack</button>
                    </form>
                </div>
            </c:if>
            
            <c:if test="${empty user}">
                <div class="empty-state">
                    <p>No user profile information available.</p>
                </div>
                
                <div class="actions">
                    <form action="LogoutServlet" method="get">
                        <button class="btn-secondary" type="submit">Logout</button>
                    </form>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>