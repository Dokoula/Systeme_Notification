<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Boîte de réception - Messagerie ESMT</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/messaging.css">
</head>
<body>
<nav>
    <a href="${pageContext.request.contextPath}/index.jsp">Accueil</a>
    <a href="${pageContext.request.contextPath}/send.jsp">Envoyer</a>
    <a href="${pageContext.request.contextPath}/boite-reception">Inbox</a>
</nav>

<div class="container">
    <header>
        <h1>Ma boîte de réception</h1>
    </header>

    <c:if test="${empty messages}">
        <div class="empty-state">
            <p>Aucun message pour le moment.</p>
            <a href="${pageContext.request.contextPath}/send.jsp" class="btn primary">Envoyer un message</a>
        </div>
    </c:if>

    <c:if test="${not empty messages}">
        <table class="message-table">
            <thead>
            <tr>
                <th>DATE</th>
                <th>EXPÉDITEUR</th>
                <th>À</th>           <!-- ← Nouvelle colonne -->
                <th>ACTIONS</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="msg" items="${messages}">
                <tr class="message-row"
                    onclick="window.location='${pageContext.request.contextPath}/message-details?id=${msg.id}'">
                    <td class="date-col">${msg.dateEnvoi}</td>
                    <td class="sender-col"><strong>${msg.expediteur}</strong></td>
                    <td class="recipient-col"><strong>${msg.destinataire}</strong></td>  <!-- ← Affichage destinataire -->
                    <td class="actions-col">
                        <a href="${pageContext.request.contextPath}/message-details?id=${msg.id}"
                           class="read-link">Lire</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <p class="total-count">
                ${messages.size()} message(s) reçu(s)
        </p>
    </c:if>
</div>
</body>
</html>