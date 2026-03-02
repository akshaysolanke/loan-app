package com.example.demo.DAO;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.Service.adminservice;
import com.example.demo.model.customer;
import com.example.demo.model.loan;
import com.example.demo.repository.customerRepo;
import com.example.demo.repository.loanrepo;


@Service
public class adminDao implements adminservice{
	
	@Autowired
	customerRepo cr;
	
	@Autowired
	loanrepo lr;
	
	//fetched All Customers
	@Override
	public List<customer> getallcutomers() {
		
		return cr.findAll(); //fetched all data 
	}

	//Edit Customer
	@Override
	public customer editcust(int id) {
		
		return cr.findById(id).orElse(null);
	}

	//Update customers
	@Override
	public void update(customer c1) {
		cr.save(c1);
	}

	//delete Customers
	@Override
	public void delete(int id) {
		cr.deleteById(id);
	}

	//fetched all loans
	@Override
	public List<loan> getallloan() {
		return lr.findAll();
	}

	//confirm loan logic, fetched data by lid then set status and then saved it again.
	@Override
	public loan fetchsingledata(int lid) {
		
		return lr.findByLid(lid);
	}

	@Override
	public void confirmloan(loan l1) {	
		lr.save(l1);
	}
	
	
	//reject loan logic
	@Override
	public void rejectloan(loan l1) {
		lr.save(l1);
	}

	
}
