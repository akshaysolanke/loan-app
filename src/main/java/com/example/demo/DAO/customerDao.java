package com.example.demo.DAO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import com.example.demo.Service.customerservice;
import com.example.demo.model.customer;
import com.example.demo.repository.customerRepo;

@Service
public class customerDao implements customerservice {

	@Autowired
	customerRepo cr;
	
	@Override
	public void register(customer c1) {
		
		cr.save(c1); //data stored in database
		
	}

	@Override
	public customer checkinfo(String x, String y) {
		customer cm=cr.findByCemailAndCpass(x, y);
		return cm;
	}
	

}
