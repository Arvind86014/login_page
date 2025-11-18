<%-- 
    Document   : registration
    Created on : 14 Nov 2025, 21:04:32
    Author     : arvin
--%>
<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%Connection con=null;%>
<%
Class.forName("com.mysql.jdbc.Driver");
con=DriverManager.getConnection("jdbc:mysql://localhost:3307/project","root","");

%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>SignUp Page</title>
    </head>
    <style>
    
    body {
      margin: 0;
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(lightseagreen,lightpink);
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .signup-box {
      background:linear-gradient(lightsalmon,lightgoldenrodyellow);
      padding: 2rem;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      width: 90%;
      max-width: 400px;
      transition: transform 0.3s ease;
    }

    .signup-box:hover {
      transform: scale(1.02);
    }

    h2 {
      text-align: center;
      margin-bottom: 1.5rem;
      color: #333;
    }

    input[type="text"],
    input[type="email"],
    input[type="password"] {
      width: 100%;
      padding: 0.75rem;
      margin-bottom: 1rem;
      border: 2px solid #ccc;
      border-radius: 8px;
      transition: border-color 0.3s ease, box-shadow 0.3s ease;
      background: linear-gradient(lightpink,lavender);
    }

    input:hover {
      border-color: #2575fc;
      box-shadow: 0 0 5px rgba(37, 117, 252, 0.5);
    }

    input:focus {
      outline: none;
      border-color: #6a11cb;
      box-shadow: 0 0 8px rgba(106, 17, 203, 0.6);
    }

    button {
      width: 100%;
      padding: 0.75rem;
      background: #2575fc;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 1rem;
      cursor: pointer;
      transition: background 0.3s ease, transform 0.2s ease;
    }

    button:hover {
      background: #6a11cb;
      transform: translateY(-2px);
    }

    .footer {
      text-align: center;
      margin-top: 1rem;
      font-size: 0.9rem;
      color: #555;
    }

    @media (max-width: 480px) {
      .signup-box {
        padding: 1.5rem;
      }
    }
  
    </style>
    <body>
        <form method="" enctype="multipart/form-data">
      <div class="signup-box">
    <h2>Create Account</h2>
    <form action="register.jsp" method="post">
      <input type="text" name="t1" placeholder="Full Name" required>
      <input type="email" name="t2" placeholder="Email Address" required>
      <input type="password" name="t3" placeholder="Password" required>
      <input type="password" name="t4" placeholder="Confirm Password" required>
      <button type="submit"name="s">Sign Up</button>
    </form>
    <div class="footer">
      Already registered? <a href="login.jsp" style="color:#2575fc;">Log in</a>
    </div>
  </div>
         <%
             if(request.getParameter("s")!=null)
            {
                String password=request.getParameter("t3");
             String confirm=request.getParameter("t4");
                String name=request.getParameter("t1");
                String email=request.getParameter("t2");
             if(password.equals(confirm))
             {
        Statement st=con.createStatement();
        Statement st1=con.createStatement();
        ResultSet rs1=st1.executeQuery("select * from signup where Name='"+request.getParameter("t1")+"'");
        while(rs1.next())
        {
         out.println("<h1 style=\"color:red; font:x-larger;\">name already Exists</h1>");
        }
        try{
        st.executeUpdate("insert into signup values('"+request.getParameter("t1")+"','"+request.getParameter("t2")+"','"+Integer.parseInt(request.getParameter("t3"))+"','"+Integer.parseInt(request.getParameter("t4"))+"')");
        out.println("<h1>Login Successful</h1>");
        response.sendRedirect("account.jsp");
        HttpSession se=request.getSession(false);
        se.setAttribute("name", name);
        se.setAttribute("email",email);
    
        response.sendRedirect("account.jsp");
        }
        catch(Exception e)
                {
                  out.println("");  
                }
    
            }
            
             else{
                 out.println("<h1 style=\"color:red; margin-top:40%; margin-left:-25%\">Password Mismatched</h1>");
             } 
            }
        %>   
    </from>
    </body>
</html>
