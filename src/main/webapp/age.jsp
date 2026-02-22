<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Age avec JSTL</title>
</head>
<body>

<h2>Vérification de l'âge</h2>

<form method="post">
    <label>Entrez votre âge :</label>
    <input type="number" name="age" required>
    <input type="submit" value="Vérifier">
</form>

<br>
<c:if test="${not empty param.age}">
    
    <c:set var="age" value="${param.age}" />
    
    <c:choose>
        <c:when test="${age >= 18}">
            <p>Vous êtes Majeur</p>
        </c:when>
        <c:otherwise>
            <p>Vous êtes Mineur</p>
        </c:otherwise>
    </c:choose>

</c:if>

</body>
</html>