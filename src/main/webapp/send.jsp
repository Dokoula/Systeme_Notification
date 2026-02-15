<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Envoyer un message - Messagerie ESMT</title>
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
        <h1>Envoyer un message</h1>
    </header>

    <% if (request.getAttribute("success") != null) { %>
    <div class="success-msg">
        <%= request.getAttribute("success") %>
    </div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error-msg">
        <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <!-- Bloc proposition qui apparaît après un envoi réussi -->
    <div id="after-send-proposal" class="after-send-proposal hidden"
         style="margin: 2rem 0; padding: 1.8rem; background: #1a2332; border-radius: 12px; border-left: 5px solid #58a6ff;">
        <p style="font-size: 1.15rem; margin-bottom: 1.4rem; color: #e6edf3; text-align: center;">
            Message envoyé avec succès !<br>
            <span style="font-size: 1.05rem; opacity: 0.9;">voulez vous envoyer un autre message ?</span>
        </p>

        <div style="display: flex; gap: 1.2rem; flex-wrap: wrap; justify-content: center;">
            <button type="button" onclick="reuseSameRecipient()"
                    class="btn primary"
                    style="padding: 1rem 2.2rem; min-width: 240px; font-weight: 600;">
                Oui, même destinataire
            </button>

            <button type="button" onclick="reuseSameSender()"
                    class="btn primary"
                    style="padding: 1rem 2.2rem; min-width: 240px; font-weight: 600;
                           background: linear-gradient(90deg, #7c3aed, #a78bfa);">
                Oui, destinataire différent
            </button>

            <button type="button" onclick="clearForm()"
                    class="btn secondary"
                    style="padding: 1rem 2.2rem; min-width: 240px; font-weight: 600;">
                Non, nouveau message
            </button>
        </div>
    </div>

    <form id="sendForm" action="${pageContext.request.contextPath}/envoyer" method="post">
        <div class="form-group">
            <label for="expediteur">Expéditeur :</label>
            <input type="text" id="expediteur" name="expediteur" required placeholder="Votre nom"
                   value="<%= request.getAttribute("lastExpediteur") != null ? request.getAttribute("lastExpediteur") : "" %>">
        </div>

        <div class="form-group">
            <label for="destinataire">Destinataire :</label>
            <input type="text" id="destinataire" name="destinataire" required placeholder="Destinataire"
                   value="<%= request.getAttribute("lastDestinataire") != null ? request.getAttribute("lastDestinataire") : "" %>">
        </div>

        <div class="form-group">
            <label for="contenu">Message :</label>
            <textarea id="contenu" name="contenu" rows="6" required placeholder="Votre message..."></textarea>
        </div>

        <button type="submit">Envoyer</button>
    </form>
</div>

<script>
    // Afficher le bloc proposition si on vient d'envoyer un message avec succès
    <% if (request.getAttribute("success") != null) { %>
    document.getElementById("after-send-proposal").classList.remove("hidden");
    <% } %>

    function reuseSameRecipient() {
        // On garde expéditeur + destinataire (déjà dans les champs grâce au servlet)
        document.getElementById("contenu").value = "";           // on vide seulement le message
        document.getElementById("after-send-proposal").classList.add("hidden");
        document.getElementById("contenu").focus();
    }

    function reuseSameSender() {
        // On garde l'expéditeur, on vide destinataire + contenu
        document.getElementById("destinataire").value = "";
        document.getElementById("contenu").value = "";
        document.getElementById("after-send-proposal").classList.add("hidden");
        document.getElementById("destinataire").focus();
    }

    function clearForm() {
        document.getElementById("expediteur").value = "";
        document.getElementById("destinataire").value = "";
        document.getElementById("contenu").value = "";
        document.getElementById("after-send-proposal").classList.add("hidden");
        document.getElementById("expediteur").focus();
    }
</script>
</body>
</html>