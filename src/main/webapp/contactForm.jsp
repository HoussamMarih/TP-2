<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="beans.ContactBean" %>

<!DOCTYPE html>
<html>
<head>
    <title>Confirmation</title>
</head>
<body>

<h2>Confirmation de soumission</h2>

<%
    ContactBean contact = (ContactBean) request.getAttribute("contact");
%>

<p><strong>Nom :</strong> <%= contact.getNom() %></p>
<p><strong>Email :</strong> <%= contact.getEmail() %></p>
<p><strong>Message :</strong></p>
<p><%= contact.getMessage() %></p>

<p>Message reçu avec succès</p>

</body>
</html>