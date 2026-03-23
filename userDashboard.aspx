<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="userDashboard.aspx.vb" Inherits="SystematicProject.userDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Party Agent Dashboard | UAT Election Portal</title>
   <link rel="stylesheet" type="text/css" href="../styles/site.css" />

    <style>
       
       .navbar {
     display: flex;
     justify-content: center;
     gap: 25px;
     background-color: rgba(0, 0, 0, 0.6);
     padding: 12px 0;
     position: fixed;
     width: 100%;
     top: 0;
     z-index: 1000;
     border-bottom: 1px solid rgba(255,255,255,0.2);
 }

 .navbar a {
     color: #fff;
     text-decoration: none;
     font-weight: bold;
     font-size: 16px;
     transition: 0.3s;
     padding: 6px 12px;
     border-radius: 5px;
 }

 .navbar a:hover {
     background: rgba(255,255,255,0.2);
 }
.slideshow-container {
    width: 100%;
    max-width: 800px;
    margin: 20px auto 30px auto;
    position: relative;
}

.slide {
    display: none;
}

.slide img {
    width: 100%;
    max-height: 350px;
    object-fit: contain;
    background-color: #000; 
    border-radius: 12px;
}
.fade {
    animation: fadeEffect 1.5s;
}
  footer {
      position: absolute;
      bottom: 10px;
      width: 100%;
      text-align: center;
      color: #ccc;
      font-size: 14px;
  }


@keyframes fadeEffect {
    from { opacity: .4 }
    to { opacity: 1 }
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
       
         <div class="navbar">
     <a href="profile.aspx">Profile</a>
       <a href="addVotingStation.aspx">Add voting Station</a>
        <a href="logout.aspx">Logout</a>
 </div>

        
        <div class="container">
            <h1>Welcome, <asp:Label ID="lblAgentName" runat="server" Text="Agent"></asp:Label></h1>

        </div>
<div class="slideshow-container">

    <div class="slide fade">
        <img src="../images/event2.jpeg" alt="Slide 1" />
    </div>

    <div class="slide fade">
        <img src="../images/event1.jpeg" alt="Slide 2" />
    </div>

    <div class="slide fade">
        <img src="../images/event4.jpeg" alt="Slide 3" />
    </div>
    <div class="slide fade">
    <img src="../images/event3.jpeg" alt="Slide 4" />
</div>

        <div class="slide fade">
        <img src="../images/event5.jpeg" alt="Slide 1" />
    </div>

    <div class="slide fade">
        <img src="../images/event6.jpeg" alt="Slide 2" />
    </div>

    <div class="slide fade">
        <img src="../images/event7.jpeg" alt="Slide 3" />
    </div>
    <div class="slide fade">
    <img src="../images/event8.jpeg" alt="Slide 4" />
</div>

        <div class="slide fade">
        <img src="../images/e1.jpeg" alt="Slide 1" />
    </div>

    <div class="slide fade">
        <img src="../images/e2.jpeg" alt="Slide 2" />
    </div>

</div>
   <footer>
      &copy; <%: DateTime.Now.Year %> UAT Election Management System. All rights reserved.
  </footer>

    </form>
</body>
    <script>
    let slideIndex = 0;
    showSlides();

    function showSlides() {
        let i;
        let slides = document.getElementsByClassName("slide");

        for (i = 0; i < slides.length; i++) {
            slides[i].style.display = "none";
        }

        slideIndex++;
        if (slideIndex > slides.length) { slideIndex = 1 }

        slides[slideIndex - 1].style.display = "block";

        setTimeout(showSlides, 7000); 
    }
    </script>
</html>