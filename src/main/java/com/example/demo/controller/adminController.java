package com.example.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.example.demo.Service.adminservice;

import com.example.demo.model.admin;
import com.example.demo.model.customer;
import com.example.demo.model.loan;

import jakarta.servlet.http.HttpSession;


@Controller
public class adminController {
	
		@Autowired
		adminservice cs;
		
		@RequestMapping("/adminlg")
		public String adminlogin()
		{
			return "adminlogin";
		}
		
		@RequestMapping("/adminchekcred")
		public String chekcred(@ModelAttribute admin a1, Model m)
		{
			
//			System.out.println(a1);
			if(a1.getAemail().equals("akshay@gmail.com") && a1.getApass().equals("akshay123"))
			{
				return "admindash";
				
			}else {
				return "redirect:/adminlg";
			}
			
		}
		
		@RequestMapping("/customers")
		public String allcustomers(Model m)
		{
			List<customer> l1=cs.getallcutomers();
			 m.addAttribute("ak",l1);
			return "Allcusto";
		}
		
		@RequestMapping("/editcustomer/{id}")
		public String editcus(@PathVariable int id, Model m)
		{
			//System.out.println(id);
			customer cust=(customer)cs.editcust(id);
			//System.out.println(cust);
			m.addAttribute("kk", cust);
			return "editcust";	
		}
		
		@RequestMapping("/updatecutomer")
		public String updatecust(@ModelAttribute customer c1)
		{
			cs.update(c1);
			return "redirect:/customers";
		}
		
		@RequestMapping("/deletecustomer/{id}")
		public String delcust(@PathVariable int id)
		{
			//System.out.println(id);
			cs.delete(id);
			return "redirect:/customers";
		}
		
		@RequestMapping("/adminloanaprovel")
		public String loanapro(Model m)
		{
			List<loan>l1=cs.getallloan();
			m.addAttribute("kk", l1);
			System.out.println(l1);
			return "adminloanaprov";
		}
		
		@RequestMapping("/confirmloan/{lid}")
		public String confirmloan(@PathVariable int lid)
		{
			//System.out.println(lid);
			loan l1=cs.fetchsingledata(lid);
			l1.setStatus("Confirmed");
			
			cs.confirmloan(l1); //new updated status data
			return "redirect:/adminloanaprovel";
		}
		
		@RequestMapping("/rejectloan/{lid}")
		public String rejectloan(@PathVariable int lid)
		{
			loan l1=cs.fetchsingledata(lid);
			l1.setStatus("Rejected");
			cs.rejectloan(l1);
			return "redirect:/adminloanaprovel";
		}
}
