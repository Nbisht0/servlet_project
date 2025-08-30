<%@ page import="com.eventhub.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("register.jsp?error=Please register first");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome New User</title>
    <link rel="stylesheet" href="css/welcomereg.css">
</head>
<body>
    <div class="welcome-container">
        <div class="welcome-card">
            <h1> Welcome, <%= user.getName() %> </h1>
            <p class="success-text">Your registration was successful!  
               You can now enjoy <b>EventHub</b> services.</p>
            <a href="logout" class="logout-btn">Logout</a>
        </div>

        <!-- About Section -->
        <div class="about-section">
            <h2>About EventHub</h2>
            <p>EventHub is your one-stop solution for organizing, managing, and enjoying events.  
               Whether it’s a birthday, wedding, corporate meeting, or cultural festival,  
               we are here to make your special moments unforgettable.</p>
        </div>

        <!-- Gallery Section -->
        <div class="gallery-section">
            <h2>Event Gallery</h2>
            <div class="gallery">
                <img src="https://www.rockitfish.co.uk/images-casestudies/colconf/conference-organisers.jpg" alt="Event 1">
                <img src="https://cdn.eventplanner.net/img4/lp/wedding/lp-wedding-venue@2x.jpg" alt="Event 2">
                <img src="https://wallpapers.com/images/hd/tyler-childers-live-concert-performance-7pdd6gr97h4bioxi.jpg" alt="Event 3">
            </div>
        </div>

        <!-- Event Interest Form -->
        <div class="interest-form">
            <h2>Tell us about your event</h2>
            <form action="eventInterest" method="post">
                <label for="eventType">Which event do you need help with?</label>
                <select name="eventType" id="eventType" required>
                    <option value="">-- Select Event Type --</option>
                    <option value="Birthday">Birthday Party</option>
                    <option value="Wedding">Wedding</option>
                    <option value="Corporate">Corporate Event</option>
                    <option value="Festival">Festival / Cultural</option>
                    <option value="Other">Other</option>
                </select>
                <button type="submit">Submit</button>
            </form>
        </div>
    </div>
</body>
</html>
