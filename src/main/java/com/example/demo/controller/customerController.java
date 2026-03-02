package com.example.demo.controller;

import java.util.List;
import org.springframework.ui.Model;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import com.example.demo.DAO.customerDao;
import com.example.demo.Service.customerservice;
import com.example.demo.Service.loanService;
import com.example.demo.model.customer;

import jakarta.servlet.http.HttpSession;


@Controller
public class customerController {


	@Autowired
	customerservice cs;

	
	@RequestMapping("/")
	public String index()
	{
		return"index";
	}
	
	@RequestMapping("/registration")
	public String register()
	{
		return "custregister";
	}
	
	@RequestMapping("/saveregistervalue")
	public String saveval(@ModelAttribute customer c1)
	{
		//System.out.println(c1);
		cs.register(c1);
		return "redirect:/login";
	}
	
	@RequestMapping("/login")
	public String log()
	{
		return "customerlogin";
	}
	
	@RequestMapping("/logindetails")
	public String logininfo(@ModelAttribute customer c1,HttpSession s)
	{	
		//System.out.println(c1);
		customer cp=cs.checkinfo(c1.getCemail(),c1.getCpass());
		
		if(cp!=null)
		{
			s.setAttribute("ce", cp.getCemail());
			s.setAttribute("cn", cp.getCname());
			return "redirect:/custdash";
		}
		return "redirect:/login";
	}
	
	@RequestMapping("/custdash")
	public String custdash()
	{
		return "customerdash";
	}
	
	@RequestMapping("/appyloan")
	public String applyloan()
	{
		return "appyloan";
	}

	@RequestMapping("/logout")
	public String logout(HttpSession Session)
	{
		Session.invalidate();
		return "redirect:/login?logout";
	}
}
