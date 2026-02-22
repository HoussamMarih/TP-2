<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Utilisation de JavaBean</title>
</head>
<body>

<h2>Formulaire Personne</h2>

<form method="post">
    Nom : <input type="text" name="nom" required><br><br>
    Prénom : <input type="text" name="prenom" required><br><br>
    Age : <input type="number" name="age" required><br><br>
    <input type="submit" value="Envoyer">
</form>

<hr>

<jsp:useBean id="personne" class="beans.Personne" scope="request" />

<jsp:setProperty name="personne" property="*" />

<c:if test="${not empty personne.nom}">
    <h3>Informations saisies :</h3>
    <p>Nom : <c:out value="${personne.nom}" /></p>
    <p>Prénom : <c:out value="${personne.prenom}" /></p>
    <p>Age : <c:out value="${personne.age}" /></p>
</c:if>

</body>
</html>