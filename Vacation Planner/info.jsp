<%-- 
    Document   : info
    Created on : Jul 26, 2026, 3:29:14 PM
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
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="styles/main.css"/>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Hotel/Activity Selector</title>
    </head>
    <body>
        <h1>Your destination is: ${param.destination}</h1>
        <section id="container">
            <c:if test="${param.destination == 'Hawaii'}">
                <form action="car.jsp" method="get">
                    <h2>Hotels:</h2>
                    <input type="radio" id="hotel" name="hotel" value="Grand Hyatt" checked>
                    <label for="hotel">Grand Hyatt Kauai Resort & Spa - $950 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Courtyard">
                    <label for="hotel">Courtyard - $320 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Four Seasons">
                    <label for="hotel">Four Seasons Resort - $1,500 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Pele Paradise">
                    <label for="hotel">Pele's Paradise - $570 a day</label>

                    <h2>Activities:</h2>
                    <input type="checkbox" id="activity" name="activity" value="swimming">
                    <label for="activity">Swimming</label>

                    <input type="checkbox" id="activity" name="activity" value="surfing">
                    <label for="activity">Surfing</label>

                    <input type="checkbox" id="activity" name="activity" value="beach">
                    <label for="activity">Visit The Beach</label><br>
                    
                    <input type="submit"></input>
                </form>
            </c:if>

            <c:if test="${param.destination == 'Paris'}">
                <form action="car.jsp" method="get">
                    <h2>Hotels:</h2>
                    <input type="radio" id="hotel" name="hotel" value="Lafayette" checked>
                    <label for="hotel">Grand Hotel Lafayette - $150 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Voltaire">
                    <label for="hotel">Château Voltaire - $450 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Bourgogne">
                    <label for="hotel">Hôtel Bourgogne & Montana - $220 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Ritz">
                    <label for="hotel">Ritz Paris - $2,400 a day</label>

                    <h2>Activities:</h2>
                    <input type="checkbox" id="activity" name="activity" value="Eiffel Tower">
                    <label for="activity">Visit the Eiffel Tower</label>

                    <input type="checkbox" id="activity" name="activity" value="Museum">
                    <label for="activity">Louvre Museum</label>

                    <input type="checkbox" id="activity" name="activity" value="Cruise River">
                    <label for="activity">Cruise the Seine River</label><br>

                    <input type="submit"></input>
                </form>
            </c:if>

            <c:if test="${param.destination == 'Rome'}">
                <form action="car.jsp" method="get">
                    <h2>Hotels:</h2>
                    <input type="radio" id="hotel" name="hotel" value="River Palace" checked>
                    <label for="hotel">River Palace Hotel - $120 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Villafranca">
                    <label for="hotel">Hotel Villafranca Rome - $70 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Regis">
                    <label for="hotel">The St. Regis Rome - $1,100 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Palazzo">
                    <label for="hotel">Palazzo Navona Hotel - $400 a day</label>

                    <h2>Activities:</h2>
                    <input type="checkbox" id="activity" name="activity" value="Colosseum">
                    <label for="activity">Visit The Colosseum</label>

                    <input type="checkbox" id="activity" name="activity" value="Vatican City">
                    <label for="activity">Visit Vatican City</label>

                    <input type="checkbox" id="activity" name="activity" value="Trevi Fountain">
                    <label for="activity">Visit The Trevi Fountain</label><br>

                    <input type="submit"></input>
                </form>
            </c:if>

            <c:if test="${param.destination == 'Tokyo'}">
                <form action="car.jsp" method="get">
                    <h2>Hotels:</h2>
                    <input type="radio" id="hotel" name="hotel" value="Koko" checked>
                    <label for="hotel">Koko Hotel Tsukiji Ginza - $120 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Shinjuku">
                    <label for="hotel">Shinjuku Granbell Hotel - $100 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Mitsui">
                    <label for="hotel">Mitsui Garden Hotel - $130 a day</label>

                    <input type="radio" id="hotel" name="hotel" value="Aman">
                    <label for="hotel">Aman Tokyo - $2,500 a day</label>

                    <h2>Activities:</h2>
                    <input type="checkbox" id="activity" name="activity" value="Walk Shibuya Crossing">
                    <label for="activity">Walk the Shibuya Crossing</label>

                    <input type="checkbox" id="activity" name="activity" value="Visit Temple">
                    <label for="activity">visit the Sensō-ji Temple</label>

                    <input type="checkbox" id="activity" name="activity" value="teamLab">
                    <label for="activity">Explore art at teamLab</label><br>

                    <input type="submit"></input>
                </form>
            </c:if>
        </section>
    </body>
</html>
