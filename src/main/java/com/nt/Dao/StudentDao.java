package com.nt.Dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.nt.entity.Student;

@Repository
public class StudentDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	// =======================Add Student=============================

	public int save(Student s) {
		String sql = "insert into student(name,roll_no,department,year,attendance,marks) values(?,?,?,?,?,?)";
		return jdbcTemplate.update(sql, s.getName(), s.getRollNo(), s.getDepartment(), s.getYear(), s.getAttendance(),
				s.getMarks());
	}

	// =======================view Student=============================
	public List<Student> getAllStudents() {

		String sql = "SELECT roll_no, name, department, year, attendance, marks, " + "CASE "
				+ " WHEN marks >= 60 AND attendance >= 75 THEN 'SAFE' "
				+ " WHEN (marks BETWEEN 40 AND 59) OR (attendance BETWEEN 60 AND 74) THEN 'AT RISK' " + " ELSE 'FAIL' "
				+ "END AS status " + "FROM student";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {
			Student s = new Student();
			s.setRollNo(rs.getInt("roll_no"));
			s.setName(rs.getString("name"));
			s.setDepartment(rs.getString("department"));
			s.setYear(rs.getInt("year"));
			s.setAttendance(rs.getInt("attendance"));
			s.setMarks(rs.getInt("marks"));
			s.setStatus(rs.getString("status")); // ✅ now correct
			return s;
		});
	}

	// ==================prediction ========================
	public List<Student> getAtRiskStudents() {

		String sql = "SELECT * FROM student WHERE attendance < 75 OR marks < 40";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {

			Student s = new Student();
			s.setRollNo(rs.getInt("roll_no"));
			s.setName(rs.getString("name"));
			s.setDepartment(rs.getString("department"));
			s.setYear(rs.getInt("year"));
			s.setAttendance(rs.getInt("attendance"));
			s.setMarks(rs.getInt("marks"));

			return s;
		});
	}

	// ======================total Student======================

	public int getTotalStudents() {

		String sql = "SELECT COUNT(*) FROM student";
		return jdbcTemplate.queryForObject(sql, Integer.class);
	}

	// ======================risk Student======================

	public int getAtRiskCount() {
		String sql = "select count(*) from student where marks < 60 OR attendance < 60";
		return jdbcTemplate.queryForObject(sql, Integer.class);
	}

	// ======================low Student======================

	public int getLowAttendanceCount() {
		String sql = "select count(*) from student where attendance < 75";
		return jdbcTemplate.queryForObject(sql, Integer.class);
	}

	// ====================== SEARCH STUDENT ======================
	public List<Student> searchStudents(String keyword) {

		String sql =
			    "SELECT roll_no, name, department, year, attendance, marks, " +
			    "CASE " +
			    " WHEN marks < 35 THEN 'FAIL' " +
			    " WHEN marks >= 35 AND attendance >= 75 THEN 'SAFE' " +
			    " ELSE 'AT RISK' " +
			    "END AS status " +
			    "FROM student " +
			    "WHERE roll_no LIKE ? OR name LIKE ?";


		return jdbcTemplate.query(sql, (rs, rowNum) -> {
			Student s = new Student();
			s.setRollNo(rs.getInt("roll_no"));
			s.setName(rs.getString("name"));
			s.setDepartment(rs.getString("department"));
			s.setYear(rs.getInt("year"));
			s.setAttendance(rs.getInt("attendance"));
			s.setMarks(rs.getInt("marks"));
			s.setStatus(rs.getString("status"));
			return s;
		}, "%" + keyword + "%", "%" + keyword + "%");

	}
	
	// ====================== get student by roll no ======================
	public Student getStudentByRollNo(int rollNo) {

	    String sql = "SELECT roll_no, name, department, year, attendance, marks " +
	                 "FROM student WHERE roll_no = ?";

	    return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
	        Student s = new Student();
	        s.setRollNo(rs.getInt("roll_no"));
	        s.setName(rs.getString("name"));
	        s.setDepartment(rs.getString("department"));
	        s.setYear(rs.getInt("year"));
	        s.setAttendance(rs.getInt("attendance"));
	        s.setMarks(rs.getInt("marks"));
	        return s;
	    }, rollNo);
	}


	// ====================== update student ======================
	public int updateStudent(Student s) {

	    String sql = "UPDATE student SET name=?, department=?, year=?, attendance=?, marks=? " +
	                 "WHERE roll_no=?";

	    return jdbcTemplate.update(sql,
	            s.getName(),
	            s.getDepartment(),
	            s.getYear(),
	            s.getAttendance(),
	            s.getMarks(),
	            s.getRollNo()
	    );
	}
	
	// ====================== delete student ======================
	public int deleteStudent(int rollNo) {

	    String sql = "DELETE FROM student WHERE roll_no = ?";
	    return jdbcTemplate.update(sql, rollNo);
	}

	
	


}
