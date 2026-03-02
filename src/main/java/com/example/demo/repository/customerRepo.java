package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.model.customer;

public interface customerRepo extends JpaRepository<customer, Integer>{
	
	//Custom methods created 
	public customer findByCemail(String x);
	
	public customer findByCemailAndCpass(String x,String y);
}
