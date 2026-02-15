<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Détail du message - Messagerie ESMT</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/messaging.css">
</head>
<body>
<nav>
    <a href="${pageContext.request.contextPath}/index.jsp">Accueil</a>
    <a href="${pageContext.request.contextPath}/send.jsp">Envoyer</a>
    <a href="${pageContext.request.contextPath}/boite-reception">Inbox</a>
</nav>

<div class="container">
    <h1>Détail du message</h1>

    <!-- Message de succès ou erreur (apparaît après envoi) -->
    <c:if test="${not empty success}">
        <div class="success-msg" style="margin: 1.5rem 0; padding: 1rem; background: #1e3a8a; color: white; border-radius: 6px; text-align: center;">
                ${success}
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="error-msg" style="margin: 1.5rem 0; padding: 1rem; background: #991b1b; color: white; border-radius: 6px; text-align: center;">
                ${error}
        </div>
    </c:if>

    <!-- Le message cliqué -->
    <c:if test="${not empty message}">
        <div style="margin: 2rem 0; padding: 1.5rem; background: #1f2937; border: 1px solid #374151; border-radius: 6px;">
            <div style="margin-bottom: 1rem;">
                <strong>De :</strong> ${message.expediteur}<br>
                <strong>À :</strong> ${message.destinataire}<br>
                <strong>Date :</strong> ${message.dateEnvoi}
            </div>
            <p style="white-space: pre-wrap; margin: 1rem 0;">${message.contenu}</p>

            <!-- Bouton qui ouvre la zone réponse -->
            <button onclick="document.getElementById('reply-section').classList.remove('hidden')"
                    style="padding: 0.6rem 1.2rem; background: #1d4ed8; color: white; border: none; border-radius: 4px; cursor: pointer;">
                Répondre à ce message
            </button>
        </div>

        <!-- Zone réponse (cachée au départ) -->
        <div id="reply-section" class="hidden" style="margin-top: 2rem; padding: 1.5rem; background: #1f2937; border: 1px solid #374151; border-radius: 6px;">
            <form action="${pageContext.request.contextPath}/envoyer" method="post">
                <input type="hidden" name="isReply" value="true">
                <input type="hidden" name="originalId" value="${message.id}">
                <input type="hidden" name="expediteur" value="${message.destinataire}">
                <input type="hidden" name="destinataire" value="${message.expediteur}">

                <div class="form-group">
                    <label>Votre réponse :</label>
                    <textarea name="contenu" rows="5" required placeholder="Tapez votre réponse ici..."
                              style="width: 100%; padding: 0.8rem; background: #111827; color: white; border: 1px solid #374151; border-radius: 4px;"></textarea>
                </div>

                <button type="submit" class="btn primary" style="padding: 0.8rem 1.5rem;">Envoyer</button>
                <button type="button" onclick="document.getElementById('reply-section').classList.add('hidden')"
                        class="btn secondary" style="padding: 0.8rem 1.5rem; margin-left: 1rem;">Annuler</button>
            </form>
        </div>
    </c:if>

    <div style="margin-top: 2rem; text-align: center;">
        <a href="${pageContext.request.contextPath}/boite-reception">← Retour à la boîte de réception</a>
    </div>
</div>
</body>
</html>