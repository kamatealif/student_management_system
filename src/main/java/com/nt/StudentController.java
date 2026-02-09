package com.nt;

import java.util.List;
import java.io.PrintWriter;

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
		return "index";
	}

	@GetMapping("/dashboard")
	public String dashboard(Model model) {
		model.addAttribute("totalStudents", dao.getTotalStudents());
		model.addAttribute("atRiskStudents", dao.getAtRiskCount());
		model.addAttribute("lowAttendanceStudents", dao.getLowAttendanceCount());
		return "dashboard";
	}

	@GetMapping("/addStudent")
	public String addStudentForm() {
		return "addStudent";
	}

	@PostMapping("/saveStudent")
	public String saveStudent(Student s) {
		dao.save(s);
		return "redirect:/dashboard";
	}

	@GetMapping("/viewStudents")
	public String viewStudents(Model model) {
		model.addAttribute("students", dao.getAllStudents());
		return "students";
	}

	@GetMapping("/searchStudent")
	public String searchStudent(@RequestParam String keyword, Model model) {
		model.addAttribute("students", dao.searchStudents(keyword));
		return "students";
	}

	@GetMapping("/editStudent")
	public String editStudent(@RequestParam int rollNo, Model model) {
		model.addAttribute("student", dao.getStudentByRollNo(rollNo));
		return "editStudent";
	}

	@PostMapping("/updateStudent")
	public String updateStudent(Student student) {
		dao.updateStudent(student);
		return "redirect:/viewStudents";
	}

	@GetMapping("/deleteStudent")
	public String deleteStudent(@RequestParam int rollNo) {
		dao.deleteStudent(rollNo);
		return "redirect:/viewStudents";
	}

	@GetMapping("/exportStudents")
	public void exportStudents(HttpServletResponse response) throws Exception {

		response.setContentType("text/csv");
		response.setHeader("Content-Disposition", "attachment; filename=students.csv");

		List<Student> list = dao.getAllStudents();
		PrintWriter writer = response.getWriter();

		writer.println("RollNo,Name,Department,Year,Attendance,Marks,Status");

		for (Student s : list) {
			writer.println(
					s.getRollNo() + "," +
							s.getName() + "," +
							s.getDepartment() + "," +
							s.getYear() + "," +
							s.getAttendance() + "," +
							s.getMarks() + "," +
							s.getStatus());
		}
		writer.flush();
	}
}
