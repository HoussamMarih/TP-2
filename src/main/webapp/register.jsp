<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Formulaire de contact</title>
</head>
<body>

<h2>Formulaire de contact</h2>

<form action="ContactServlet" method="post">
    <label>Nom :</label><br>
    <input type="text" name="nom" required><br><br>

    <label>Email :</label><br>
    <input type="email" name="email" required><br><br>

    <label>Message :</label><br>
    <textarea name="message" rows="5" cols="30" required></textarea><br><br>

    <input type="submit" value="Envoyer">
</form>

</body>
</html>