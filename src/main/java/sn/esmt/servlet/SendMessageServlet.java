package sn.esmt.servlet;

import jakarta.ejb.EJB;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.esmt.ejb.MessageService;
import sn.esmt.entity.UserEntity;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/envoyer")
public class SendMessageServlet extends HttpServlet {

    @EJB
    private MessageService messageService;

    @PersistenceContext(unitName = "messageriePU")
    private EntityManager em;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String expediteur = req.getParameter("expediteur");
        String destinataire = req.getParameter("destinataire");
        String contenu = req.getParameter("contenu");

        if (expediteur == null || expediteur.trim().isEmpty() ||
                destinataire == null || destinataire.trim().isEmpty() ||
                contenu == null || contenu.trim().isEmpty()) {
            req.setAttribute("error", "Tous les champs sont obligatoires !");
            req.getRequestDispatcher("/send.jsp").forward(req, resp);
            return;
        }

        try {
            messageService.getOrCreateUser(expediteur);   // création auto
            messageService.envoyerMessage(expediteur, destinataire, contenu);

            // Message de succès de base
            String successMessage = "Message envoyé avec succès !";

            // Pour la fonctionnalité "même destinataire" (quand on envoie depuis send.jsp)
            req.setAttribute("lastExpediteur", expediteur);
            req.setAttribute("lastDestinataire", destinataire);

            // Gestion spécifique des réponses (depuis message-details.jsp)
            String isReply = req.getParameter("isReply");
            if ("true".equals(isReply)) {
                String originalId = req.getParameter("originalId");
                if (originalId != null && !originalId.trim().isEmpty()) {
                    // On encode le message pour l'URL (au cas où il y aurait des caractères spéciaux plus tard)
                    String encodedSuccess = URLEncoder.encode(successMessage, StandardCharsets.UTF_8);
                    resp.sendRedirect(req.getContextPath() + "/message-details?id=" + originalId
                            + "&success=" + encodedSuccess);
                    return;
                }
            }

            // Cas normal : envoi depuis send.jsp
            req.setAttribute("success", successMessage);
            req.getRequestDispatcher("/send.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Erreur lors de l'envoi : " + e.getMessage());
            req.getRequestDispatcher("/send.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("send.jsp");
    }
}