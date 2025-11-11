package com.studentManagement;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Usertype {
	
	public String userTypeString(String resUser) {
	    String userType = null;
	    String sql = "SELECT usertype FROM student WHERE username = ?";

	    try (Connection con = DBCon.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, resUser);
	        try (ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) {
	                userType = rs.getString("usertype");
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return userType;
	}
}
