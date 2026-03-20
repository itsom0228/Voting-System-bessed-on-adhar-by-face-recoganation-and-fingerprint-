package com.ec.service;

import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.ec.entity.Election_comission;

@Service
public class Ecservice {

    public boolean login(String username, String password) {

        RestTemplate tm = new RestTemplate();

        String url = "http://localhost:9090/electioncommission/login/" + username;

        ResponseEntity<Election_comission> response =
                tm.getForEntity(url, Election_comission.class);

        Election_comission ec = response.getBody();

        
        if (ec != null && 
            username.equals(ec.getUsername()) && 
            password.equals(ec.getPassword())) {

            return true;
        }

        return false;
    }

	public boolean register(Election_comission ec) {
		  String url = "http://localhost:9090/electioncommission/register";
		 RestTemplate template =new RestTemplate();
		 ResponseEntity<String> response=template.postForEntity(url, ec, String.class);
		 String rs= response.getBody();
		 
		 if(rs=="Registration Sucessfully") {
			 return true;
		 }else {
			 return false;
		 }
		
	}
 
}