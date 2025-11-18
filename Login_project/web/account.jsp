<%@ page import="java.sql.*, javax.servlet.*, javax.servlet.http.*" %>
<%@ page session="true" %>
<%
    String name = (String) session.getAttribute("name");
    String email = (String) session.getAttribute("email");
    String bio = (String) session.getAttribute("bio");
    String imagePath = "images/default.jpg";

    
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Account</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background:linear-gradient(lightseagreen,linen);
        }
        .container {
            max-width: 600px;
            margin: 40px auto;
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .profile-pic {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 20px;
        }
        .info {
            text-align: center;
            background-color: lightcyan;
        }
        .info h2 {
            margin: 10px 0;
            color: #333;
        }
        .info p {
            color: #666;
        }
        .stats {
            display: flex;
            justify-content: space-around;
            margin-top: 20px;
        }
        .stat {
            text-align: center;
        }
        .stat h3 {
            margin: 0;
            color: #0078D7;
        }
        .stat p {
            margin: 5px 0 0;
            font-size: 14px;
            color: #555;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="info">
            <img src="Arvind 1Pass.Size.png" alt="Profile Picture" class="profile-pic">
            <h2><%= name %></h2>
            <p><%= email %></p>
            <p><%= bio %></p>
        </div>
        <div class="stats">
            <div class="stat">
                <h3>120</h3>
                <p>Followers</p>
            </div>
            <div class="stat">
                <h3>75</h3>
                <p>Posts</p>
            </div>
            <div class="stat">
                <h3>30</h3>
                <p>Likes</p>
            </div>
        </div>
    </div>
</body>
</html>