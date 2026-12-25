<%-- 
    Document   : index
    Created on : Jul 20, 2026, 10:13:39 AM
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
        <title>Destination Selector</title>
    </head>
    <body>
        <h1>Choose a Destination</h1>
        <section id="container">
            <form action="info.jsp" method="get">
                <label for="destination">Destination</label>
                <select name="destination" id="destination">
                    <option value="Hawaii">Hawaii</option>
                    <option value="Paris">Paris</option>
                    <option value="Rome">Rome</option>
                    <option value="Tokyo">Tokyo</option>
                  </select>
                
                <input type="submit"></input>
            </form>
        </section>
    </body>
</html>
