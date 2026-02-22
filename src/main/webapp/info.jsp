<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Informations Utilisateur</title>
</head>
<body>
	<h1>Informations Utilisateur</h1>
	<p>
		Date et Heure actuelles : <%= new Date() %>
	</p>
	
	<%
        String nom = "Houssam";
        int age = 20;
        String adresse = "Casablanca, Maroc";
    %>
    
    <p>Nom : <%= nom %></p>
    <p>Âge : <%= age %> ans</p>
    <p>Adresse : <%= adresse %></p>
    
</body>
</html>