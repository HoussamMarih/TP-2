<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Liste des Noms</title>
</head>
<body>

<h2>Ajouter un nom</h2>

<form method="post">
    <input type="text" name="nom" required>
    <input type="submit" value="Ajouter">
</form>

<%
    ArrayList<String> liste = (ArrayList<String>) session.getAttribute("listeNoms");

    if (liste == null) {
        liste = new ArrayList<>();
    }
    String nouveauNom = request.getParameter("nom");
    if (nouveauNom != null && !nouveauNom.trim().isEmpty()) {
        liste.add(nouveauNom);
    }
    session.setAttribute("listeNoms", liste);
%>

<hr>

<h3>Liste des noms :</h3>

<c:if test="${not empty sessionScope.listeNoms}">
    <ul>
        <c:forEach var="nom" items="${sessionScope.listeNoms}">
            <li><c:out value="${nom}" /></li>
        </c:forEach>
    </ul>
</c:if>

</body>
</html>