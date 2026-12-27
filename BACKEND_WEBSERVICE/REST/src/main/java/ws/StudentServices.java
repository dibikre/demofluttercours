package ws;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.List;

import dao.DaoImp;
import dao.Student;

import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.DELETE;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.HttpMethod;
import jakarta.ws.rs.NotFoundException;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.PUT;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

@Path("/stdsoir")
public class StudentServices {

    DaoImp d = new DaoImp();

    // @PATCH (si Jakarta REST 4.0+, supprimer et importer jakarta.ws.rs.PATCH)
    @Target(ElementType.METHOD)
    @Retention(RetentionPolicy.RUNTIME)
    @HttpMethod("PATCH")
    public @interface PATCH {
    }

    // Hello
    @GET
    @Produces(MediaType.TEXT_PLAIN)
    public String hello() {
        return "Hello All!!";
    }

    // Rechercher un étudiant par ID
    @GET
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Student getStudentById(@PathParam("id") int id) {
        return d.getStudentById(id);
    }

    // Récupérer tous les étudiants
    @GET
    @Path("/all")
    @Produces(MediaType.APPLICATION_JSON)
    public List<Student> getAllStudent() {
        return d.getAllStudent();
    }

    // Ajouter un étudiant
    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.TEXT_PLAIN)
    public String addStudent(Student s) {
        s.mettreAJourStatut();
        d.addStudent(s);
        return "Etudiant ajouté";
    }

    // Supprimer un étudiant
    @DELETE
    @Path("/{id}")
    @Produces(MediaType.TEXT_PLAIN)
    public String deleteStudentById(@PathParam("id") int id) {
        d.deleteStudent(id);
        return "Etudiant " + id + " supprimé";
    }

    // PUT : remplacer tout l'étudiant
    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.TEXT_PLAIN)
    public String updateStudent(@PathParam("id") int id, Student s) {
        s.mettreAJourStatut();
        d.updateStudent(id, s);
        return "Etudiant " + id + " modifié";
    }

    // PATCH : modifier seulement les champs envoyés
    @PATCH
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.TEXT_PLAIN)
    public String patchStudent(@PathParam("id") int id, Student s) {
        Student o = d.getStudentById(id);
        if (o == null) throw new NotFoundException("Etudiant " + id + " introuvable");
        if (s.getFirstNameStudent() != null) o.setFirstNameStudent(s.getFirstNameStudent());
        if (s.getLastNameStudent() != null) o.setLastNameStudent(s.getLastNameStudent());
        if (s.getDateBirthStudent() != null) o.setDateBirthStudent(s.getDateBirthStudent());
        if (s.getEnseignant() != null) o.setEnseignant(s.getEnseignant());
        if (s.getMatiere() != null) o.setMatiere(s.getMatiere());
        if (s.getNote() != null) o.setNote(s.getNote());
        if (s.getStatut() != null && s.getNote() == null) o.setStatut(s.getStatut());
        o.mettreAJourStatut();
        d.updateStudent(id, o);
        return "Etudiant " + id + " modifié partiellement";
    }

}