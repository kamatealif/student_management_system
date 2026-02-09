package com.nt;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.nt.Dao.StudentDao;
import com.nt.entity.Student;

@Controller
public class AlertController {

    @Autowired
    private StudentDao dao;

    @GetMapping("/alerts")
    public String sendAlerts(Model model) {

        List<Student> riskStudents = dao.getAtRiskStudents();
        model.addAttribute("alertsList", riskStudents);

        return "alerts"; // alerts.jsp
    }
}

