package demosoap.ws;

import java.util.List;

import demosoap.dao.DaoImpl;
import demosoap.dao.Student;
import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import jakarta.jws.WebService;

@WebService
public class ExempleJaxWs {
	
	DaoImpl d= new DaoImpl();
	

	
	@WebMethod
	public String seeHello() {
		return "Hi All!!";
	}
	
	@WebMethod
	public double changeEuroToDh(@WebParam(name = "Montant")  double mt) {
		return mt*11.05;
	}
	
	@WebMethod
	public void addStudent(@WebParam Student st) {
		d.addStudent(st);
	}
	
	@WebMethod
	public List<Student> getAllStudent(){
		return d.getAllStudent();
	}
	
	@WebMethod
	public Student getStudentById(@WebParam int id) {
		return d.getStudentById(id);
	}
	@WebMethod
	public List<Student> deleteStudentById(@WebParam int id){
		d.deleteStudent(id);
		return d.getAllStudent();
	}
	@WebMethod
	public List<Student> updateStudent(@WebParam int id, @WebParam Student s){
		d.updateStudent(id, s);
		return d.getAllStudent();
	}



	
	


}
