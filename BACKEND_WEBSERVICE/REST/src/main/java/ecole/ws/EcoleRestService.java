package ecole.ws;

import java.util.HashMap;
import java.util.Map;

import ecole.dao.EcoleAuthDao;
import ecole.dao.EcoleException;
import ecole.dao.RequeteConnexionDto;
import ecole.dao.RequetePremierAdminDto;
import ecole.dao.SessionEcoleDto;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

/**
 * Service REST dédié à la « Gestion d'école » ESTEM.
 * Entièrement séparé de ws.StudentServices (/stdsoir) utilisé par le cours.
 */
@Path("/ecole")
public class EcoleRestService {

    private final EcoleAuthDao authDao = new EcoleAuthDao();

    private Response reponseErreur(EcoleException e) {
        Map<String, Object> body = new HashMap<>();
        body.put("erreur", e.getMessage());
        if (e.getSecondesBlocage() != null) {
            body.put("secondesBlocage", e.getSecondesBlocage());
        }
        return Response.status(e.getStatutHttp()).entity(body).build();
    }

    @GET
    @Path("/ping")
    @Produces(MediaType.APPLICATION_JSON)
    public Response ping() {
        Map<String, Object> body = new HashMap<>();
        body.put("service", "ecole-rest");
        body.put("statut", "ok");
        return Response.ok(body).build();
    }

    @GET
    @Path("/auth/a-un-admin")
    @Produces(MediaType.APPLICATION_JSON)
    public Response aUnAdministrateur() {
        try {
            Map<String, Object> body = new HashMap<>();
            body.put("aUnAdministrateur", authDao.aUnAdministrateur());
            return Response.ok(body).build();
        } catch (EcoleException e) {
            return reponseErreur(e);
        }
    }

    @GET
    @Path("/auth/generer-code")
    @Produces(MediaType.APPLICATION_JSON)
    public Response genererCode() {
        try {
            Map<String, Object> body = new HashMap<>();
            body.put("codeAcces", authDao.genererCodeDisponible());
            return Response.ok(body).build();
        } catch (EcoleException e) {
            return reponseErreur(e);
        }
    }

    @GET
    @Path("/auth/blocage/{role}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response blocage(@PathParam("role") String role) {
        try {
            Map<String, Object> body = new HashMap<>();
            body.put("secondesBlocage", authDao.secondesBlocageRestantes(role));
            return Response.ok(body).build();
        } catch (EcoleException e) {
            return reponseErreur(e);
        }
    }

    @POST
    @Path("/auth/premier-admin")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response creerPremierAdmin(RequetePremierAdminDto requete) {
        try {
            SessionEcoleDto session = authDao.creerPremierAdministrateur(requete);
            return Response.status(Response.Status.CREATED).entity(session).build();
        } catch (EcoleException e) {
            return reponseErreur(e);
        }
    }

    @POST
    @Path("/auth/connexion")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response connecter(RequeteConnexionDto requete) {
        try {
            if (requete == null) {
                throw new EcoleException(400, "Corps de requête manquant.");
            }
            SessionEcoleDto session = authDao.connecter(requete.getRole(), requete.getChiffres());
            return Response.ok(session).build();
        } catch (EcoleException e) {
            return reponseErreur(e);
        }
    }
}
