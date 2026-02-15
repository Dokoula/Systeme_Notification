package sn.esmt.ejb;

import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import jakarta.jms.JMSContext;
import jakarta.jms.JMSException;
import jakarta.jms.TextMessage;
import jakarta.jms.Topic;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import sn.esmt.entity.UserEntity;

@Stateless
public class MessageService {

    @PersistenceContext(unitName = "messageriePU")
    private EntityManager em;

    @Inject
    private JMSContext context;

    @Resource(lookup = "java:/jms/topic/notifications")
    private Topic topic;

    public void envoyerMessage(String expediteur, String destinataire, String contenu) {
        getOrCreateUser(expediteur);
        getOrCreateUser(destinataire);

        try {
            TextMessage msg = context.createTextMessage(contenu);
            msg.setStringProperty("expediteur", expediteur);
            msg.setStringProperty("destinataire", destinataire);
            context.createProducer().send(topic, msg);
            System.out.println("[EJB] Message envoyé → " + expediteur + " → " + destinataire);
        } catch (JMSException e) {
            throw new RuntimeException("Erreur JMS", e);
        }
    }

    public UserEntity getOrCreateUser(String username) {
        try {
            return em.createQuery("SELECT u FROM UserEntity u WHERE u.username = :name", UserEntity.class)
                    .setParameter("name", username)
                    .getSingleResult();
        } catch (NoResultException e) {
            UserEntity user = new UserEntity();
            user.setUsername(username);
            em.persist(user);
            return user;
        }
    }
}