<%@ page import="com.eventhub.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome | EventHub</title>
    <link rel="stylesheet" href="css/welcomestyle.css">
</head>
<body>
    <div class="hero">
        <h1>Welcome, <%= user.getName() %> </h1>
        <p>You are successfully logged in to <b>EventHub</b>.  
        Let’s create unforgettable memories together!</p>
        <a href="logout" class="logout-btn">Logout</a>
    </div>

    <section class="events">
        <h2>Explore Our Events</h2>
        <div class="gallery">
            <div class="card">
                <img src="https://cdn.eventplanner.net/img4/lp/wedding/lp-wedding-venue@2x.jpg" alt="Wedding Event">
                <h3>Weddings</h3>
                <p>Plan your dream wedding with us.</p>
            </div>
            <div class="card">
                <img src="https://www.rockitfish.co.uk/images-casestudies/colconf/conference-organisers.jpg" alt="Conference">
                <h3>Conferences</h3>
                <p>Professional event management for conferences.</p>
            </div>
            <div class="card">
                <img src="https://www.yakubevents.com/assets/images/college_events/ce1.jpg " alt="College Fest">
                <h3>College Fests</h3>
                <p>Make your college fest grand and memorable.</p>
            </div>
            <div class="card">
                <img src=" https://wallpapers.com/images/hd/tyler-childers-live-concert-performance-7pdd6gr97h4bioxi.jpg" alt="Concert">
                <h3>Concerts</h3>
                <p>Organize music concerts with world-class arrangements.</p>
            </div>
        </div>
    </section>

    <section class="event-form">
        <h2>Tell us what event you need help with </h2>
        <form action="EventRequestServlet" method="post">
            <label>Event Type:</label>
            <select name="eventType" required>
                <option value="">-- Select Event --</option>
                <option>Wedding</option>
                <option>Conference</option>
                <option>College Fest</option>
                <option>Concert</option>
                <option>Other</option>
            </select>

            <label>Event Details:</label>
            <textarea name="details" rows="4" placeholder="Tell us about your event..." required></textarea>

            <button type="submit">Submit Request</button>
        </form>
    </section>
</body>
</html>
