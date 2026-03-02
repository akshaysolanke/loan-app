package com.example.demo.DAO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Service.loanService;
import com.example.demo.model.loan;
import com.example.demo.repository.customerRepo;
import com.example.demo.repository.loanrepo;

@Service
public class loanDao implements loanService{

	@Autowired
	loanrepo lr;
	
	@Override
	public void saveloandetails(loan l1) {
		lr.save(l1);
	}

	@Override
	public loan getloandetails(String x) {
		
		return lr.findByCemail(x);
	}

}
