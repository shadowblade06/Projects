<%-- 
    Document   : end
    Created on : Aug 4, 2026, 11:22:47 AM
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
        <title>End Page</title>
    </head>
    <body>
        <h1>Thanks for your business!</h1>
        <h1>Your info is:</h1>
        
        <p>First Name: ${param.firstName}</p>
        <p>Last Name: ${param.lastName}</p>
        <p>Email Address: ${param.email}</p>
    </body>
</html>
