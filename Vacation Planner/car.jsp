<%-- 
    Document   : car
    Created on : Aug 2, 2026, 3:36:55 PM
    Author     : Shado
--%>
<style>
body {
  background-image: url('images/vacation.jpg');
  background-repeat: no-repeat;
  background-attachment: fixed;
  background-size: cover;
}
</style>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="styles/main.css"/>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Rental Cars</title>
    </head>
    <body>
        <h1>Vehicles to rent:</h1>

        <a href="corolla.jsp"><img src="images/corolla.jpg" alt="corolla" width="500"></a>
        <p>Rental cost per day - $100</p><br>
        
        <a href="mustang.jsp"><img src="images/mustang.jpg" alt="mustang" width="500"></a>
        <p>Rental cost per day - $500</p><br>
        
        <a href="truck.jsp"><img src="images/truck.jpg" alt="truck" width="500"></a>
        <p>Rental cost per day - $200</p><br>
        
        <a href="van.jsp"><img src="images/van.jpg" alt="van" width="500"></a>
        <p>Rental cost per day - $250</p><br>
    </body>
</html>
