<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>JSTL Exemple</title>
</head>
<body>

    <%
        String nom = "Houssam";
        request.setAttribute("nom", nom);
    %>

    <p>Nom : <c:out value="${nom}" /></p>

</body>
</html>