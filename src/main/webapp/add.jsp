<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="in.kce.wad.model.Rental" %>
<%@ page import="in.kce.wad.dao.RentalDAO" %>
<%@ page import="java.util.Date" %>
<%
    String message;
    boolean error = false;
    try {
        Rental r = new Rental();
        r.setCarModel(request.getParameter("car"));
        r.setDays(Integer.parseInt(request.getParameter("days")));
        r.setRate(Double.parseDouble(request.getParameter("rate")));
        r.setDriver(request.getParameter("driver"));

        new RentalDAO().insert(r);
        message = "Record saved successfully!";
    } catch (NumberFormatException e) {
        message = "Days and rate must be numbers";
        error = true;
    } catch (Exception e) {
        message = "Database error: " + e.getMessage();
        error = true;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Car Rental - Save Result</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <div class="brand">
        <div class="logo">🚗</div>
        <div>
            <h1>Car Rental</h1>
            <small>Save result</small>
        </div>
    </div>

    <div class="card">
        <div class="alert <%= error ? "alert-error" : "alert-success" %>"><%= message %></div>

        <div class="actions">
            <% if (!error) { %>
                <a href="list.jsp" class="btn">View Rental Details</a>
            <% } else { %>
                <a href="add.html" class="btn">Try Again</a>
            <% } %>
            <a href="add.html" class="btn btn-ghost">Add Another</a>
        </div>

        <div class="footer">&nbsp;·&nbsp; Server Time: <%= new Date() %></div>
    </div>
</div>
</body>
</html>