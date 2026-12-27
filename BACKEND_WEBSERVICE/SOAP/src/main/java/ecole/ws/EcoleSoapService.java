package ecole.ws;

import ecole.dao.EcoleAuthDao;
import ecole.dao.EcoleException;
import ecole.dao.SessionEcoleDto;
import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import jakarta.jws.WebService;
import jakarta.xml.ws.WebServiceException;

/**
 * Service SOAP dédié à la « Gestion d'école » ESTEM (/ecoleWsSoap).
 * Entièrement séparé de demosoap.ws.ExempleJaxWs (/demoWsSoap) utilisé par le cours.
 */
@WebService(serviceName = "EcoleSoapService")
public class EcoleSoapService {

    private final EcoleAuthDao authDao = new EcoleAuthDao();

    @WebMethod
    public String ping() {
        return "ecole-soap-ok";
    }

    @WebMethod
    public boolean aUnAdministrateur() {
        try {
            return authDao.aUnAdministrateur();
        } catch (EcoleException e) {
            throw new WebServiceException(e.getMessage(), e);
        }
    }

    @WebMethod
    public String genererCodeDisponible() {
        try {
            return authDao.genererCodeDisponible();
        } catch (EcoleException e) {
            throw new WebServiceException(e.getMessage(), e);
        }
    }

    @WebMethod
    public int secondesBlocageRestantes(@WebParam(name = "role") String role) {
        try {
            return authDao.secondesBlocageRestantes(role);
        } catch (EcoleException e) {
            throw new WebServiceException(e.getMessage(), e);
        }
    }

    @WebMethod
    public SessionEcoleDto creerPremierAdministrateur(
            @WebParam(name = "prenom") String prenom,
            @WebParam(name = "nom") String nom,
            @WebParam(name = "email") String email,
            @WebParam(name = "chiffresPersonnalises") String chiffresPersonnalises) {
        try {
            return authDao.creerPremierAdministrateur(prenom, nom, email, chiffresPersonnalises);
        } catch (EcoleException e) {
            throw new WebServiceException(e.getMessage(), e);
        }
    }

    @WebMethod
    public SessionEcoleDto connecter(
            @WebParam(name = "role") String role,
            @WebParam(name = "chiffres") String chiffres) {
        try {
            return authDao.connecter(role, chiffres);
        } catch (EcoleException e) {
            throw new WebServiceException(e.getMessage(), e);
        }
    }
}
