<%-- 
    Document   : login
    Created on : 14 Nov 2025, 21:01:24
    Author     : arvin
--%>
<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%Connection con=null;  %>
<%   
Class.forName("com.mysql.jdbc.Driver").newInstance();
con=DriverManager.getConnection("jdbc:mysql://localhost:3307/project","root","");


%>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login page</title>
    </head>
    <style>
       * {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
  font-family: 'Segoe UI', sans-serif;
}

body {
  background: linear-gradient(lightblue,lightyellow,pink);
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
}

.container {
  background:linear-gradient(lightcyan,lightpink);
  padding: 2rem;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
  width: 100%;
  max-width: 400px;
  transition: transform 0.3s ease;
}

.container:hover {
  transform: scale(1.02);
}

.login-form h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}

.input-group {
  margin-bottom: 1rem;
}

/*.input-group label {
  display: block;
  margin-bottom: 0.5rem;
  color: #555;
  font: 40pt;
}*/

.input-group input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ccc;
  border-radius: 8px;
  transition: border-color 0.3s ease;
  background: linear-gradient(lightskyblue,lightcoral);
}

.input-group input:focus {
  border-color: #667eea;
  outline: none;
}

button {
  width: 100%;
  padding: 0.75rem;
  background-color: #667eea;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

button:hover {
  background-color: #5a67d8;
}

.signup {
  text-align: center;
  margin-top: 1rem;
  color: #666;
}

.signup a {
  color: #667eea;
  text-decoration: none;
  font-weight: bold;
}

.signup a:hover {
  text-decoration: underline;
} 
        
    </style>
      
<body>
    <form method="" enctype="multipart/form-data">
  <div class="container">
      <h2 style="color: lightsalmon">Welcome Back</h2>
      <div class="input-group">
          <label style="font:70px" for="username" >Username</label>
        <input type="text"name="t1" placeholder="Enter your username" required />
      </div>
      <div class="input-group">
        <label for="password">Password</label>
        <input type="password"  name="t2" placeholder="Enter your password" required />
      </div>
      <div class="input-group">
        <label for="password">Confirm Password</label>
        <input type="password"name="t3" placeholder="Enter your password" required />
      </div>
      <button type="submit"name="s">Login</button>
      <p class="signup">Don't have an account? <a href="registration.jsp" name="reg">Sign up</a></p>
   
    </form>
  </div>
     <%
         boolean isValid=false;
            if(request.getParameter("s")!=null)
            {
                String name=request.getParameter("t1");
        String pass=request.getParameter("t2");
         String cnf_pass=request.getParameter("t3");
         if(pass.equals(cnf_pass))
         {
             try{
                 String query="select * from signup where name=? AND pass=?";
                 PreparedStatement ps=con.prepareStatement(query);
                 ps.setString(1, name);
                 ps.setString(2, pass);
                 ResultSet rs=ps.executeQuery();
                 if(rs.next())
                 {
                     isValid=true;
                 }
                 rs.close();
                 ps.close();
                 con.close();
                 
             }
             catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
         }
         if(isValid){
             out.println("<h1 style=\"color:green; margin-top:36%; margin-left:-20%;\">login Successfully</h1>");
             response.sendRedirect("account.jsp");
         }
         else
         {
             out.println("<h1  style=\"color:red; margin-top:36%; margin-left:-28%;\">Invalid username or password</h1>");
         }
    
            }
        %>   
    </body>
</html>
