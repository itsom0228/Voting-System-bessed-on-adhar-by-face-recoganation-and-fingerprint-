package com.ec.dao;

import org.springframework.data.repository.CrudRepository;

import com.ec.entity.Election_comission;

public interface EcDao extends CrudRepository<Election_comission, String>{

	Election_comission getByUsername(String username);
	

}
