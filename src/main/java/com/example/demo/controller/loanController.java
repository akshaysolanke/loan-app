package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.Service.loanService;
import com.example.demo.model.loan;
import jakarta.servlet.http.HttpSession;

@Controller
public class loanController {

	@Autowired
	loanService ls;
	
	@RequestMapping("/saveloandetails")
	public String loandetail(@RequestParam("x") String x, @ModelAttribute loan l1,HttpSession h1)
	{
		ls.saveloandetails(l1);
		h1.setAttribute("ald", l1);
		return "redirect:/custdash";
	}
	
	@RequestMapping("/myloans")
	public String myloan(HttpSession s1,Model m)
	{
		String x = (String)s1.getAttribute("ce");
		loan lp=ls.getloandetails(x);
		m.addAttribute("ld", lp);
		return "myloans";
	}
}
