package com.example.demo.Service;

import java.util.List;

import com.example.demo.model.customer;
import com.example.demo.model.loan;

	public interface adminservice {
	
	public List<customer>getallcutomers();
	
	public customer editcust(int id);
	
	public void update(customer c1);
	
	public void delete(int id);
	
	public List<loan>getallloan();
	
	public loan fetchsingledata(int lid);
	
	public void confirmloan(loan l1);
	
	public void rejectloan(loan l1);
}
