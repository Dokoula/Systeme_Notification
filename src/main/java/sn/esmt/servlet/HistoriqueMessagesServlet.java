package sn.esmt.servlet;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.esmt.entity.MessageEntity;

import java.io.IOException;
import java.util.List;

@WebServlet("/historique-messages")
public class HistoriqueMessagesServlet extends HttpServlet {

    @PersistenceContext(unitName = "messageriePU")
    private EntityManager em;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        TypedQuery<MessageEntity> query = em.createQuery(
                "SELECT m FROM MessageEntity m " +
                        "ORDER BY m.dateEnvoi DESC", MessageEntity.class);

        List<MessageEntity> messages = query.getResultList();

        req.setAttribute("messages", messages);
        req.getRequestDispatcher("/historique-messages.jsp").forward(req, resp);
    }
}