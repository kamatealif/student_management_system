package com.nt;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class LoginController {

	@GetMapping("/login")
	public String loginPage() {
		return "login";
	}

	@PostMapping("/doLogin")
	public String doLogin(
			@RequestParam("username") String username,
			@RequestParam("password") String password,
			Model model) {

		
		if(username.equals("admin") && password.equals("admin123")) {
			return "redirect:/dashboard";
		}

		model.addAttribute("error","Invalid Username or Password");
		return "index";
	}
}
