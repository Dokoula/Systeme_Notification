package sn.esmt.mdb;

import jakarta.ejb.ActivationConfigProperty;
import jakarta.ejb.MessageDriven;
import jakarta.jms.JMSException;
import jakarta.jms.Message;
import jakarta.jms.MessageListener;
import jakarta.jms.TextMessage;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import sn.esmt.entity.MessageEntity;

@MessageDriven(
        activationConfig = {
                @ActivationConfigProperty(propertyName = "destinationLookup", propertyValue = "java:/jms/topic/notifications"),
                @ActivationConfigProperty(propertyName = "destinationType", propertyValue = "jakarta.jms.Topic")
        }
)
public class MessageMDB implements MessageListener {

    @PersistenceContext(unitName = "messageriePU")
    private EntityManager em;

    @Override
    public void onMessage(Message message) {
        if (message instanceof TextMessage) {
            TextMessage tm = (TextMessage) message;
            try {
                String contenu = tm.getText();
                String expediteur = tm.getStringProperty("expediteur");
                String destinataire = tm.getStringProperty("destinataire");

                MessageEntity msg = new MessageEntity();
                msg.setExpediteur(expediteur);
                msg.setDestinataire(destinataire);
                msg.setContenu(contenu);

                em.persist(msg);
                System.out.println("[MDB] Message enregistré → " + expediteur + " → " + destinataire);
            } catch (JMSException e) {
                e.printStackTrace();
            }
        }
    }
}