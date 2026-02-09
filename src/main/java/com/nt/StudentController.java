package com.nt;

import java.util.List;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.nt.Dao.StudentDao;
import com.nt.entity.Student;

@Controller
public class StudentController {

	@Autowired
	private StudentDao dao;
	
	@GetMapping("/")
	public String loginForm() {
		return "index"; // addStudent.jsp
	}

	@GetMapping("/dashboard")
	public String dashboard(Model model) {

		int totalStudents = dao.getTotalStudents();
		int atRiskStudents = dao.getAtRiskCount();
		int lowAttendanceStudents = dao.getLowAttendanceCount();

		model.addAttribute("totalStudents", totalStudents);
		model.addAttribute("atRiskStudents", atRiskStudents);
		model.addAttribute("lowAttendanceStudents", lowAttendanceStudents);

		return "dashboard";
	}

	// 👉 Add Student form open
	@GetMapping("/addStudent")
	public String addStudentForm() {
		return "addStudent"; // addStudent.jsp
	}

	// 👉 Form submit
	@PostMapping("/saveStudent")
	public String saveStudent(Student s) {
		dao.save(s); // DB insert
		return "redirect:/dashboard";
	}

	// ==================view student ================================
	@GetMapping("/viewStudents")
	public String viewStudents(Model model) {
		model.addAttribute("students", dao.getAllStudents());
		return "students";
	}

	// =================================search============================
	@GetMapping("/searchStudent")
	public String searchStudent(@RequestParam("keyword") String keyword, Model model) {

		List<Student> list = dao.searchStudents(keyword);
		model.addAttribute("students", list);

		return "students";
	}

	// ======================update===========================
	@GetMapping("/editStudent")
	public String editStudent(@RequestParam("rollNo") int rollNo, Model model) {

		Student student = dao.getStudentByRollNo(rollNo);
		model.addAttribute("student", student);

		return "editStudent"; // editStudent.jsp
	}

	@PostMapping("/updateStudent")
	public String updateStudent(Student student) {

		dao.updateStudent(student);
		return "redirect:/viewStudents";
	}
	
	//=======================delete===========================
	@GetMapping("/deleteStudent")
	public String deleteStudent(@RequestParam("rollNo") int rollNo) {
	    dao.deleteStudent(rollNo);
	    return "redirect:/viewStudents";
	}


	// ===================== EXPORT CSV =========================
	@GetMapping("/exportStudents")
	public void exportStudents(HttpServletResponse response) throws Exception {

		response.setContentType("text/csv");
		response.setHeader("Content-Disposition", "attachment; filename=students.csv");

		List<Student> list = dao.getAllStudents();

		java.io.PrintWriter writer = response.getWriter();

		// CSV Header
		writer.println("RollNo,Name,Department,Year,Attendance,Marks,Status");

		// CSV Data
		for (Student s : list) {
			writer.println(
				s.getRollNo() + "," +
				s.getName() + "," +
				s.getDepartment() + "," +
				s.getYear() + "," +
				s.getAttendance() + "," +
				s.getMarks() + "," +
				s.getStatus()
			);
		}

		writer.flush();
		writer.close();
	}


}
