<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Portal Dashboard</title>
  <link rel="stylesheet" href="style1.css">
</head>
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <h2>Student Portal</h2>
    <ul>
      <li class="active"> Dashboard</li>
      <li>Courses</li>
      <li><a href="#" class="active"> Dashboard</a></li>
            <li><a href="#"> Profile</a></li>
            <li><a href="#"> Results</a></li>
            <li><a href="#"> Attendance</a></li>
            <li><a href="Updatepass.jsp"> Upadate password</a></li>
            <li><a href="#"> Messages</a></li>
            <li><a href="#"> Assignments</a></li>
            <li><a href="#"> Grades</a></li>
            <li><a href="#"> Settings</a></li>
            <li><a href="logout.jsp">Logout</a></li>

    </ul>
  </div>

  <!-- Main content -->
  <div class="main-content">
    <header>
    <%
    String mob,pass;
    mob=(String) session.getAttribute("smob");
    pass=(String) session.getAttribute("pass");
    out.print("<h1>Welcome: "+mob+"</h1>");

    %>
    <%
     String url="jdbc:mysql://localhost:3306/aimlb";
            String user="root";
            String password="Divy@nshi2601";
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn= DriverManager.getConnection(url,user,password);
                Statement stmt= conn.createStatement();
                ResultSet rs= stmt.executeQuery("SELECT * FROM STUDENT");

                while(rs.next()){
                if(rs.getString(mobile).equals(mob))
                {
                 out.println(rs.getString("cgpa"));
                }
                }
            }catch(Exception e){
                out.println(e.getMessage());

            }
         }
     %>


      <input type="text" placeholder="Search...">
    </header>

    <section class="info-cards">
      <div class="card">
        <h3>Enrolled Courses</h3>
        <p>6 Active</p>
      </div>
      <div class="card">
        <h3>Assignments Due</h3>
        <p>3 Pending</p>
      </div>
      <div class="card">
        <h3>Overall GPA</h3>
        <p>9.2</p>
      </div>
    </section>

    <section class="details">
      <h2>Recent Activity</h2>
      <table>
        <thead>
          <tr>
            <th>Course</th>
            <th>Assignment</th>
            <th>Status</th>
            <th>Due Date</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td>Data Structures</td>
            <td>Tree Traversal Lab</td>
            <td><span class="status pending">Pending</span></td>
            <td>Nov 13, 2025</td>
          </tr>
          <tr>
            <td>Machine Learning</td>
            <td>Linear Regression Report</td>
            <td><span class="status completed">Completed</span></td>
            <td>Nov 8, 2025</td>
          </tr>
          <tr>
            <td>AI Ethics</td>
            <td>Research Summary</td>
            <td><span class="status pending">Pending</span></td>
            <td>Nov 15, 2025</td>
          </tr>
        </tbody>
      </table>
    </section>
    <section class="Updatepass">
    <h2>Update Password</h2>
    <form name="f1"method="post"action="Updatepass2.jsp">
    Enter New Password<input type="password"name="t1">
    <input type="submit"value="Update Password">
    </form>
    </section>

  </div>

</body>
</html>
