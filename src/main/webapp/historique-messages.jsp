<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Historique des messages - Messagerie ESMT</title>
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
        <h1>Historique complet des messages</h1>
        <p style="color: #666; margin-top: 8px;">Tous les messages envoyés (les plus récents en haut)</p>
    </header>

    <c:if test="${empty messages}">
        <p style="text-align: center; color: #777; margin: 40px 0;">
            Aucun message n'a encore été envoyé.
        </p>
    </c:if>

    <c:if test="${not empty messages}">
        <table>
            <thead>
            <tr>
                <th>Date</th>
                <th>De</th>
                <th>À</th>
                <th>Message</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="msg" items="${messages}">
                <tr>
                    <td style="white-space: nowrap;">${msg.dateEnvoi}</td>
                    <td><strong>${msg.expediteur}</strong></td>
                    <td><strong>${msg.destinataire}</strong></td>
                    <td style="max-width: 400px;">
                        <c:choose>
                            <c:when test="${msg.contenu.length() > 120}">
                                ${msg.contenu.substring(0, 117)}...
                            </c:when>
                            <c:otherwise>
                                ${msg.contenu}
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <p style="text-align: center; color: #666; margin-top: 20px;">
            Total : ${messages.size()} message(s)
        </p>
    </c:if>
</div>
</body>
</html>