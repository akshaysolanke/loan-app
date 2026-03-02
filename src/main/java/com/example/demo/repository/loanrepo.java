package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.model.loan;

public interface loanrepo extends JpaRepository<loan, Integer> {
	
	public loan findByCemail(String x);
	
	public loan findByLid(int x);
}
