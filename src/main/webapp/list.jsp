<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="in.kce.wad.model.Rental" %>
<%@ page import="in.kce.wad.dao.RentalDAO" %>
<%
    List<Rental> list = null;
    String errorMsg = null;
    try {
        list = new RentalDAO().getAll();
    } catch (Exception e) {
        errorMsg = e.getMessage();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Car Rental - Details</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <div class="brand">
        <div class="logo">🚗</div>
        <div>
            <h1>Car Rental</h1>
            <small>All rental details</small>
        </div>
    </div>

    <div class="card">
        <h2>Car Rental Details</h2>

        <% if (errorMsg != null) { %>
            <div class="alert alert-error">Could not load rentals: <%= errorMsg %></div>
        <% } else { %>
            <div class="table-wrap">
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Car Model</th>
                        <th>Days</th>
                        <th>Rate (Rs.)</th>
                        <th>Driver</th>
                    </tr>
                    <% for (Rental r : list) { %>
                        <tr>
                            <td><%= r.getId() %></td>
                            <td><%= r.getCarModel() %></td>
                            <td><%= r.getDays() %></td>
                            <td><%= r.getRate() %></td>
                            <td><%= r.getDriver() %></td>
                        </tr>
                    <% } %>
                </table>
            </div>
        <% } %>

        <div class="actions" style="margin-top:26px;">
            <a href="add.html" class="btn">+ Add Rental</a>
        </div>

        <div class="footer">&nbsp;·&nbsp; Server Time: <%= new Date() %></div>
    </div>
</div>
</body>
</html>