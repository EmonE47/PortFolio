<%@Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PortFolio.Default" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="PortFolio" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Professional Portfolio | ASP.NET Web Forms</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Content/Style1.css">
</head>
<body>
    <!-- Add this right after <body> -->
  <div class="menu-backdrop"></div>
    <form id="mainForm" runat="server">
        <!-- Header -->
        <header class="header">
            <div class="container">
                <nav class="nav">
                    <div class="logo">Emoner<span>Portfolio</span></div>
                    <ul class="menu">
                        <li><a href="#home">Home</a></li>
                        <li><a href="#about">About</a></li>
                        <li><a href="#timeline">Timeline</a></li>
                        <li><a href="#projects">Projects</a></li>
                        <li><a href="#contact">Contact</a></li>
                    </ul>
                    <button class="menu-btn">
                        <i class="fas fa-bars"></i>
                    </button>
                </nav>
            </div>
        </header>


        <!-- top_sec Section -->
        <section id="home" class="top_sec">
            <div class="container">
              <div class="about-content grid">
                 <div class="top_sec-image">
                    <img src="https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/0884de1a-806b-4111-a505-e199dba60ba4/de4b2cb-bf8201cf-a7ed-4b06-b6db-34fd65249c6e.png?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiJcL2ZcLzA4ODRkZTFhLTgwNmItNDExMS1hNTA1LWUxOTlkYmE2MGJhNFwvZGU0YjJjYi1iZjgyMDFjZi1hN2VkLTRiMDYtYjZkYi0zNGZkNjUyNDljNmUucG5nIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.0eJPYZInXq9TfWQE-bPC_IUOY3DOOp20Pew4iv2aoAY" alt="Batman">
                </div>
                <div class="top_sec-content">
                    <h1 class="top_sec-title">Ahsanul Islam Emon</h1>
                    <p class="top_sec-desc">Full Stack Developer specializing in ASP.NET Web Forms and modern web technologies.</p>
                    <a href="#contact" class="btn">Get In Touch</a>
                    <a href="https://drive.google.com/file/d/1lCb8muZ9K5S18u0Rlnq0wS0DtH3gFUs-/view?usp=sharing" class="btn_cv">Download My CV</a>
                    
                </div>
              </div>
            </div>
        </section>

        <!-- About Section -->
        <section id="about" class="section about">
            <div class="container">
                <h2 class="section-title">About Me</h2>
                <div class="about-content grid">
                    <div class="about-img">
                            <!-- <i class="fas fa-user-tie fa-5x"></i> -->
                             <img src="https://wallpapers.com/images/hd/robert-pattinson-batman-fanart-nzcd4zdvvdn51qm1.jpg" alt="The Vengence">
                       
                    </div>
                    <div class="about-text">
                        <h3>Creating Solutions That Matter</h3>
                        <p>I am a Computer Science & Engineering undergraduate at KUET (Khulna University of Engineering & Technology), passionate about building thoughtful and well-designed software. From web pages to mobile apps and desktop tools, I enjoy sketching solutions that are both functional and user-friendly. I continuously refine my problem-solving and algorithmic thinking skills on platforms like Codeforces and LeetCode, translating those insights into cleaner code and smarter designs. My projects tell stories—not only of functionality, but of process, learning, and technical growth—as I document challenges, technology choices, and lessons learned along the way. I’m eager to apply my developing expertise toward meaningful collaborations and real-world impact.</p>
                        <p>My expertise includes database design, API development, and creating responsive user interfaces that provide exceptional user experiences.</p>
                        <div class="skills">
                            <span class="skill">ASP.NET</span>
                            <span class="skill">C#</span>
                            <span class="skill">SQL Server</span>
                            <span class="skill">JavaScript</span>
                            <span class="skill">HTML/CSS</span>
                            <span class="skill">Web API</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>
             <!-- Skils and Point of Interests -->
        <section id="about" class="section about">
            <div class="container">
                <h2 class="section-title">Skils And Interests</h2>
                <div class="R1 grid">
                          <div class="blnk-1"></div>
                          <div class="lg">
                            <img src="https://w7.pngwing.com/pngs/724/306/png-transparent-c-logo-c-programming-language-icon-letter-c-blue-logo-computer-program-thumbnail.png" alt="C">
                             </div>
                            <div class="lg">
                              <img src="https://e7.pngegg.com/pngimages/46/626/png-clipart-c-logo-the-c-programming-language-computer-icons-computer-programming-source-code-programming-miscellaneous-template.png" alt="C++">
                            </div>
                            <div class="lg">
                              <img src="https://w7.pngwing.com/pngs/390/229/png-transparent-logo-html5-brand-design-text-logo-number.png" alt="html">
                            </div>
                 </div>
                        
                <div class="skil-content grid">
                <!-- <div class="ski"> -->
                 <div class="Skil-img">
            <div class="skl">
                <i class="fas fa-laptop-code"></i>
                <h2>Web Development</h2>
                <p>Full stack development with HTML, CSS, JavaScript, PHP, C#, .NET, and Laravel frameworks.</p>
            </div>
            
            <div class="skl">
                <i class="fas fa-mobile-alt"></i>
                <h2>Android Development</h2>
                <p>Native Android app development using Java with modern Material Design principles.</p>
            </div>
            
            <div class="skl">
                <i class="fas fa-desktop"></i>
                <h2>Desktop Applications</h2>
                <p>Java-based desktop application development using IntelliJ IDEA with rich GUI experiences.</p>
            </div>
            
            <div class="skl">
                <i class="fas fa-microchip"></i>
                <h2>IoT & Embedded Systems</h2>
                <p>IoT projects with Arduino and Raspberry Pi, including sensor networks and automation systems.</p>
            </div>
                 <!-- </div> -->

                </div>
                  
                    <div class="mid-3 grid">
                       <div class="R1 grid">
                          <div class="blnk-2"></div>
                            <div class="lg" class="lgs">
                              <img src="https://upload.wikimedia.org/wikipedia/commons/6/62/CSS3_logo.svg" alt="CSS">
                            </div>
                        </div>
                        <div class="R1 grid">
                          <div class="blnk-3"></div>
                            <div class="lg" class="lgs">
                              <img src="https://img.favpng.com/10/14/1/javascript-logo-html-comment-blog-png-favpng-ASBKnF5SBrAtVPTJjbg22zz1W.jpg" alt="JavaScript">
                            </div>
                        </div>
                        <div class="R1 grid">
                          <div class="blnk-4"></div>
                            <div class="lg" >
                              <img src="https://e7.pngegg.com/pngimages/210/105/png-clipart-c-c-computer-programming-javascript-others-miscellaneous-purple.png" alt="C#">
                            </div>
                        </div>
             
                    </div>
                </div>
                <div class="R1 grid">
                          <div class="blnk-5"></div>
                            <div class="lg">
                              <img src="https://t3.ftcdn.net/jpg/05/83/61/64/360_F_583616421_I2gICTJCaqquYwXvNJPWIvcxyJcIqT3J.jpg" alt="Laravel">
                            </div>
                            <div class="lg">
                              <img src="https://images.seeklogo.com/logo-png/19/2/microsoft-net-logo-png_seeklogo-194605.png" alt=".NET">
                            </div>
                            <div class="lg">
                              <img src="https://toppng.com/uploads/preview/php-logo-png-download-11660946462mbogsbfs7r.png" alt="PHP">
                            </div>
                        </div>
            </div>
        </section>
         <!-- timeline section -->
        <section id="timeline" class="timeline">
            <h2 class="section-title">Education Timeline</h2>
            
            <div class="timeline-item">
                <div class="timeline-content">
                    <h3><i class="fas fa-graduation-cap"></i> BSc in Computer Science and Engineering</h3>
                    <p>Khulna University of Engineering & Technology, Khulna, Bangladesh</p>
                    <span class="timeline-date"><i class="far fa-calendar-alt"></i> August, 2022 – Present</span>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-content">
                    <h3><i class="fas fa-book-open"></i> HSC</h3>
                    <p>Charmichael College, Rangpur</p>
                    <span class="timeline-date"><i class="far fa-calendar-alt"></i> April, 2019 – December, 2021</span>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-content">
                    <h3><i class="fas fa-pencil-alt"></i> SSC</h3>
                    <p>Mongalbari High School</p>
                    <span class="timeline-date"><i class="far fa-calendar-alt"></i> January, 2014 – February, 2019</span>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-content">
                    <h3><i class="fas fa-school"></i> Junior School</h3>
                    <p>Rangpur Cadet College</p>
                    <span class="timeline-date"><i class="far fa-calendar-alt"></i> January, 2010 – December, 2013</span>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-content">
                    <h3><i class="fas fa-pencil"></i> Primary School</h3>
                    <p>Imperial College London</p>
                    <span class="timeline-date"><i class="far fa-calendar-alt"></i> January, 2009 – December, 2013</span>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-content">
                    <h3><i class="fas fa-child"></i> Kindergarten</h3>
                    <p>Sunshine Kindergarten, Rangpur</p>
                    <span class="timeline-date"><i class="far fa-calendar-alt"></i> January, 2005 – December, 2008</span>
                </div>
            </div>
        </section>

        <!-- Projects Section -->
 <section id="projects" class="section projects">
        <div class="container">
            <h2 class="section-title">My Projects</h2>
            
            <!-- Filter buttons (optional) -->
            
            <div class="projects-grid grid" runat="server" id="projectsContainer">
            <%
             // Retrieve projects from session
             List<Project> projects = Session["Projects"] as List<Project>;
             if (projects != null && projects.Count > 0)
             {
            foreach (Project project in projects)
             {
             %>
            <div class="project">
            <div class="project-img">
            <% if (!string.IsNullOrEmpty(project.Image)) { %>
                <img src="<%= project.Image %>" alt="<%= project.Name %>" style="width: 100%; height: 100%; object-fit: cover;">
            <% } else { %>
                <i class="fas fa-code fa-3x"></i>
            <% } %>
            </div>
           <div class="project-content">
            <h3 class="project-title"><%= project.Name %></h3>
            <p class="project-desc"><%= project.Description %></p>
            <% if (!string.IsNullOrEmpty(project.GithubLink)) { %>
                <a href="<%= project.GithubLink %>" target="_blank" class="project-link">View Project <i class="fas fa-arrow-right"></i></a>
            <% } else { %>
                <span class="project-link">Project Link Not Available</span>
            <% } %>
        </div>
         </div>
        <%
            }
        }
  
        %>
       </div>
        </div>
    </section>

        <!-- Contact Section -->
        <section id="contact" class="section contact">
            <div class="container">
                <h2 class="section-title">Get In Touch</h2>
                <div class="contact-container grid">
                    <div class="contact-info">
                        <h3 class="contact-title">Contact Information</h3>
                        <div class="contact-detail">
                            <div class="contact-icon">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div class="contact-text">
                                <h4>Location</h4>
                                <p>Kuet,Khulna</p>
                            </div>
                        </div>
                        <div class="contact-detail">
                            <div class="contact-icon">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <div class="contact-text">
                                <h4>Email</h4>
                                <p>mdahsanulislamemon@gmail.com</p>
                            </div>
                        </div>
                        <div class="contact-detail">
                            <div class="contact-icon">
                                <i class="fas fa-phone"></i>
                            </div>
                            <div class="contact-text">
                                <h4>Phone</h4>
                                <p>01700000000</p>
                            </div>
                        </div>
                        <div class="social">
                            <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            <a href="#"><i class="fab fa-github"></i></a>
                            <a href="#"><i class="fab fa-twitter"></i></a>
                            <a href="#"><i class="fab fa-dev"></i></a>
                        </div>
                    </div>
                    <div class="contact-form">
                        <h3 class="form-title">Send a Message</h3>
                        <div class="form-group">
                            <label for="txtName" class="form-label">Your Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-input" placeholder="Enter your name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
                                ErrorMessage="Name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label for="txtEmail" class="form-label">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" placeholder="Enter your email" TextMode="Email"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                                ErrorMessage="Email is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                                ErrorMessage="Invalid email format" CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                        <div class="form-group">
                            <label for="txtSubject" class="form-label">Subject</label>
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-input" placeholder="Enter subject"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtSubject" 
                                ErrorMessage="Subject is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label for="txtMessage" class="form-label">Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-input form-textarea" 
                                placeholder="Enter your message" TextMode="MultiLine" Rows="5"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" 
                                ErrorMessage="Message is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="form-btn" OnClick="btnSubmit_Click" />
                        <asp:Label ID="lblMessage" runat="server" CssClass="form-message" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <ul class="footer-menu">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#timeline">Timeline</a></li>
                    <li><a href="#projects">Projects</a></li>
                    <li><a href="#contact">Contact</a></li>
                    <li><a href="Login_page.aspx">Admin Panel</a></li>
                </ul>
                <div class="footer-social">
                    <a href="#"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#"><i class="fab fa-github"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-dev"></i></a>

                </div>
            </div>
        </footer>
    </form>
    <script src="Script/js.js"></script>
</body>
</html>