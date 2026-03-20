package com.ec.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ec.dao.EcDao;
import com.ec.entity.Election_comission;

@Service
public class EcService {
	@Autowired
	private EcDao dao;

	public  Election_comission Login(String username) {
		Election_comission ec= dao.getByUsername(username);
		return ec;
		
	}

	public String register(Election_comission ec) {
		 dao.save(ec);
		 
		 return "Registration Sucessfully";
	}
	
	

}
