package sn.esmt.servlet;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.esmt.entity.MessageEntity;

import java.io.IOException;

@WebServlet("/message-details")
public class MessageDetailServlet extends HttpServlet {

    @PersistenceContext(unitName = "messageriePU")
    private EntityManager em;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idStr = req.getParameter("id");

        if (idStr == null || idStr.trim().isEmpty()) {
            req.setAttribute("error", "ID du message manquant");
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
            return;
        }

        try {
            Long id = Long.parseLong(idStr);
            MessageEntity message = em.find(MessageEntity.class, id);

            if (message == null) {
                req.setAttribute("error", "Message non trouvé");
                req.getRequestDispatcher("/error.jsp").forward(req, resp);
                return;
            }

            if (req.getAttribute("success") == null) {
                req.setAttribute("success", req.getParameter("success"));
            }

            req.setAttribute("message", message);
            req.getRequestDispatcher("/message-details.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            req.setAttribute("error", "ID invalide");
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }
}