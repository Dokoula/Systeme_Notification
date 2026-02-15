<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Messagerie Asynchrone</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/messaging.css">
</head>
<body>
<nav>
    <a href="${pageContext.request.contextPath}/index.jsp">Accueil</a>
    <a href="${pageContext.request.contextPath}/send.jsp">Envoyer</a>
    <a href="${pageContext.request.contextPath}/boite-reception">Boîte de réception</a>
    <a href="${pageContext.request.contextPath}/historique-messages">Historique global</a>
</nav>

<div class="container">
    <header>
        <h1>Bienvenue sur notre système de messagerie asynchrone via JMS</h1>
    </header>

    <div class="actions" style="text-align: center; padding: 40px 20px;">
        <a href="${pageContext.request.contextPath}/send.jsp" class="btn primary">
            Envoyer un message
        </a>
    </div>
</div>
</body>
</html>