<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notes Sharing Platform</title>
    
    <style>
        /* Custom Theme Styling */
     body {
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
        }
        .container-body {
            max-width: 95%;
            background: #ffffff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);
            margin-top: 30px;
        }
        .pdf-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 15px;
            padding-top: 15px;
        }
        .pdf-box {
            background: #f8f9fa;
            padding: 12px;
            text-align: center;
            border: 1px solid #ced4da;
            border-radius: 10px;
            transition: transform 0.3s;
            box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.1);
        }
        .pdf-box:hover {
            transform: translateY(-5px);
            box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);
        }
        .pdf-box p {
            font-size: 16px;
            font-weight: bold;
            color: #212529;
            margin-bottom: 5px;
        }
        .pdf-time {
            font-size: 14px;
            color: #6c757d;
            margin-bottom: 10px;
        }
        .download-btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
        }
        .download-btn:hover {
            background-color: #0056b3;
        }
        
      

        .links {
            text-align: center;
            margin-top: 20px;
        }

        .links a {
            text-decoration: none;
            padding: 10px 18px;
            margin: 5px;
            color: white;
            background: #28a745;
            border-radius: 6px;
            font-weight: bold;
            display: inline-block;
            transition: background 0.3s;
        }

        .links a:hover {
            background: #218838;
        }
        */
        */
    </style>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- <link rel="stylesheet" type="text/css" href="stylesheet.css"> -->
    <link rel="stylesheet" type="text/css" href="stylesheet.css">
   
    <script src="https://cdn.tailwindcss.com"></script>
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

    <div class="container-body">
        <div class="profile-card">
            
            <div class="profile-info">
                <p><strong>Name:</strong> <%= request.getAttribute("username") %></p>
                <p><strong>College:</strong> <%= request.getAttribute("collegeName") %></p>
            </div>
        </div>

        <h3>Uploaded PDFs</h3>
        <% List<String> pdfList = (List<String>) request.getAttribute("pdfList");
        if (pdfList != null && !pdfList.isEmpty()) { %>
            <div class="pdf-container">
                <% for (String pdf : pdfList) { %>
                    <div class="pdf-box">
                        <p><%= pdf %></p>
                        <a href="uploads/<%= pdf %>" download><button class="download-btn">📥 Download</button></a>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <p style="text-align: center; font-size: 18px; color: #555;">No uploaded files found.</p>
        <% } %>

        <div class="links">
            <a href="index.html">🏠 Home</a>
            <a href="LogoutServlet">🚪 Logout</a>
        </div>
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
