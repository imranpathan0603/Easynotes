<%@ page import="java.sql.*, java.text.SimpleDateFormat, java.util.concurrent.TimeUnit" %>
<html>   
<head>       
    <title>Available PDFs</title>       
    <style>           
        h2 { color: #0066cc; text-align: center; padding-top: 20px; }           
        .content-box { background-color: white; padding: 20px; margin: 20px auto; width: 80%; border-radius: 10px; box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1); text-align: center; }           
        .product-container { display: flex; flex-wrap: wrap; gap: 20px; padding: 20px; justify-content: center; }           
        .product-box { background-color: white; border: 1px solid #ddd; box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1); padding: 15px; text-align: center; border-radius: 10px; width: 250px; }           
        .product-box h3 { color: #0066cc; font-size: 18px; margin-bottom: 10px; }           
        .product-box a { background-color: #0066cc; color: white; padding: 10px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; margin-top: 10px; display: inline-block; }           
        .product-box a:hover { background-color: #0044cc; }           
        .sort-box { text-align: center; margin: 20px; }           
        .sort-box select { padding: 8px; font-size: 16px; }       
    </style> 
   <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
   <link rel="stylesheet" type="text/css" href="stylesheet.css">      
    <script>           
        function sortProducts() {               
            var sortBy = document.getElementById("sortOption").value;               
            window.location.href = "display.jsp?sort=" + sortBy;           
        }       
    </script>   
</head>   
<body>   
  <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="index.html">EasyNotes</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="uploadpage.html">Upload Notes</a></li>
                    <li class="nav-item"><a class="nav-link" href="display.jsp">Notes</a></li>
					<li class="nav-item"><a class="nav-link" href="ProfileServlet">Profile</a> </li>
                    <li class="nav-item"><a class="nav-link btn btn-danger text-white px-3" href="LogoutServlet">Logout</a> </li>
                </ul>
            </div>
        </div>
    </nav>    
    <h2>Available PDFs</h2>       

    <% 
        String selectedSort = request.getParameter("sort"); 
        if (selectedSort == null) { selectedSort = "recent"; }  // Default to "recent" 
    %>

    <div class="sort-box">           
        <label for="sortOption"><strong>Sort By:</strong></label>           
        <select id="sortOption" onchange="sortProducts()">               
            <option value="recent" <%= selectedSort.equals("recent") ? "selected" : "" %>>Recently Added</option>               
            <option value="topic_asc" <%= selectedSort.equals("topic_asc") ? "selected" : "" %>>Topic Name (A-Z)</option>               
            <option value="topic_desc" <%= selectedSort.equals("topic_desc") ? "selected" : "" %>>Topic Name (Z-A)</option>               
            <option value="department" <%= selectedSort.equals("department") ? "selected" : "" %>>Department Name</option>           
        </select>       
    </div> 
          

    <div class="product-container" id="productContainer">           
        <%               
            try {                   
                Class.forName("oracle.jdbc.driver.OracleDriver");                   
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "elearn", "123");                    

                // Sorting Logic                 
               // String sql = "SELECT id, department, topic, uploader, filename, upload_date FROM uploadfiles";                    
String sql = "SELECT u.id, u.department, u.topic, user_table.name AS uploader, u.filename, u.upload_date " +
             "FROM uploadfiles u " +
             "JOIN usersregister user_table ON u.uploader = user_table.id"; 
                if (selectedSort != null) {                       
                    switch (selectedSort) {                           
                        case "topic_asc":                               
                            sql += " ORDER BY topic ASC";                               
                            break;   
                        case "topic_desc":                               
                            sql += " ORDER BY topic DESC";                               
                            break;                           
                        case "department":                               
                            sql += " ORDER BY department ASC";                               
                            break;                           
                        case "recent":                           
                        default:                               
                            sql += " ORDER BY upload_date DESC";                               
                            break;                       
                    }                   
                } else {                       
                    sql += " ORDER BY upload_date DESC";                   
                }                    

                PreparedStatement ps = con.prepareStatement(sql);                   
                ResultSet rs = ps.executeQuery();                    

                while (rs.next()) {                       
                    int id = rs.getInt("id");                       
                    String department = rs.getString("department");                       
                    String topic = rs.getString("topic");                       
                    String uploader = rs.getString("uploader");                       
                    String filename = rs.getString("filename");                       
                    Timestamp uploadDate = rs.getTimestamp("upload_date");                        

                    // Calculate time ago
                    String timeAgo = "N/A";
                    if (uploadDate != null) {
                        Timestamp currentTimestamp = new Timestamp(System.currentTimeMillis());
                        long diffMillis = currentTimestamp.getTime() - uploadDate.getTime();
                        long seconds = TimeUnit.MILLISECONDS.toSeconds(diffMillis);
                        long minutes = TimeUnit.MILLISECONDS.toMinutes(diffMillis);
                        long hours = TimeUnit.MILLISECONDS.toHours(diffMillis);
                        long days = TimeUnit.MILLISECONDS.toDays(diffMillis);

                        if (seconds < 60) {
                            timeAgo = seconds + " seconds ago";
                        } else if (minutes < 60) {
                            timeAgo = minutes + " minutes ago";
                        } else if (hours < 24) {
                            timeAgo = hours + " hours ago";
                        } else {
                            timeAgo = days + " days ago";
                        }
                    }
        %>           
        <div class="product-box">               
            <h3><%= topic %></h3>               
            <p><strong>Department:</strong> <%= department %></p>               
            <p><strong>Uploader:</strong> <%= uploader %></p>               
            <p><strong>Uploaded:</strong> <%= timeAgo %></p>               
            <%-- <a href="DownloadServlet?id=<%= id %>">Download PDF</a>   --%>     
            <a href="<%= request.getContextPath() %>/DownloadServlet?id=<%= id %>">Download PDF</a>
                
        </div>           
        <%                   
                }                   
                con.close();               
            } catch (Exception e) {                   
                e.printStackTrace();               
            }           
        %>       
    </div> 
    
   
      <!-- foooter -->
        <footer class="bg-dark text-white mt-5 p-4 text-center footer-div">
    <div class="container">
        <div class="row">
            <!-- Quick Links -->
             <div class="col-md-4">
                <h5>Quick Links</h5>
                <ul class="list-unstyled footer-link">
                    <li><a href="index.html" class="text-white text-decoration-none">Upload Page</a></li>
                    <li><a href="display.jsp" class="text-white text-decoration-none">Display</a></li>
                    <li><a href="upload.html" class="text-white text-decoration-none">Uplaode </a></li>
                    <li><a href="registration.html" class="text-white text-decoration-none">Registration</a></li>
                    <li><a href="login.html" class="text-white text-decoration-none">Login</a></li>
                <li class="nav-item">
    <a class="nav-link btn btn-danger text-white px-3" href="LogoutServlet">Logout</a>
</li>
                
                </ul>
            </div>
            <!-- Contact Info -->
            <div class="col-md-4">
                <h5>Contact Us</h5>
                <p>Email: studyhum.imran@gmail.com</p>
                <p>Phone: +91 9763353712</p>
                <p>Address: Pune, India</p>
            </div>


            <!-- Social Media Links -->
            <div class="col-md-4 social-link">
                <h5>Follow Us</h5>
                <a href="https://www.linkedin.com/in/imran-pathan-8a5678249/" class="text-white me-3"><i class="fab fa-linkedin fa-2x"></i>Linkedin</a>
                <a href="https://www.facebook.com/profile.php?id=100033023866119" class="text-white me-3"><i class="fab fa-facebook fa-2x"></i>Facbook</a>
                <a href="https://www.instagram.com/its_immmu/" class="text-white me-3"><i class="fab fa-twitter fa-2x"></i>Instagram</a>
            </div>
        </div>
        <hr class="bg-light">
        <p class="mb-0">© 2025 Notes Sharing Platform | All Rights Reserved</p>
    </div>
</footer>  

      
</body>   
</html>
