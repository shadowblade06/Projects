<%-- 
    Document   : truck
    Created on : Aug 2, 2026, 4:11:16 PM
    Author     : Shado
--%>
<style>
    body {
        background-color: black;
    }
</style>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="styles/main.css"/>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Truck Rental</title>
    </head>
    <body>
        <h1>Truck Rent</h1>
        <img src="images/truck.jpg" alt="truck" width="500">
        <p>Cost to rent per day: $200</p>
        
        <form action="end.jsp" method="get">
            <h1>Check Availability</h1>
            <h1>Call us at 577-037-6299</h1>
            
            <label for="firstName">Enter First Name:</label>
            <input type="text" id="firstName" name="firstName">
            
            <label for="lastName">Enter Last Name:</label>
            <input type="text" id="lastName" name="lastName">
            
            <label for="email">Enter Email Address:</label>
            <input type="text" id="email" name="email">
            
            <input type="submit"></input>
        </form>
    </body>
</html>
