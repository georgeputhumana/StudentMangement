package com.studentManagement;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class SqlLogin {
	
	public void RegisterStudent(Student s) {
		try(Connection con = DBCon.getConnection();
				PreparedStatement ps= con.prepareStatement("INSERT INTO student (USERNAME , name , PASSWORD,usertype)  VALUES(?,?,?,?) ")){
					
					ps.setString(1, s.getUsername());
					ps.setString(2, s.getName());
					ps.setInt(3, s.getPassword());
					ps.setString(4, s.getUsertype());
					int a=ps.executeUpdate();
					if(a==1) {
						System.out.println("Added");
					}else if(a==0) {
						System.out.println("fail");
					}
				
			}catch (Exception e) {
				e.printStackTrace();
			}
			}
	
	
	
	public boolean ckLogin(String ckUn , int ckpass){
		
		System.out.println(ckUn+" "+"bbbb");
		System.out.println(ckpass+" "+"hhhhhhhhhhhhhhhhh");
		boolean status= false;
		try(Connection con = DBCon.getConnection();
				PreparedStatement ps= con.prepareStatement("SELECT * FROM student ")){
			ResultSet rs= ps.executeQuery();
			
			
			while(rs.next()) {
				
				System.out.println(rs.getString("USERNAME")+" "+"gggggg");
				System.out.println(rs.getInt("PASSWORD")+" "+"jjjjjjjjjjjjjjjjjjj");
				if(rs.getString("USERNAME").equalsIgnoreCase(ckUn)) {
					if(rs.getInt("PASSWORD") == ckpass) {
						status=true;
						break;
						
						
					}
				}
			}
			
		}catch (Exception e) {
			e.printStackTrace();
			System.out.println("failed");
			
		}
			return status;		
		
		
	}
	
	
	
	public void FeesStudent(Student s) {
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement("INSERT INTO fee (USERNAME, COURSE, SEMESTER, AMOUNT) VALUES (?, ?, ?, ?)")) {

            ps.setString(1, s.getUsername());
            ps.setString(2, s.getCourse());
            ps.setString(3, s.getSemester());
            ps.setInt(4, s.getAmount());

            int a = ps.executeUpdate();
            System.out.println(a == 1 ? "Added" : "Failed");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

	
	  public boolean ckLogin(String username, String password) {
	        boolean status = false;
	        try (Connection con = DBCon.getConnection();
	             PreparedStatement ps = con.prepareStatement("SELECT * FROM student WHERE USERNAME = ? AND PASSWORD = ?")) {

	            ps.setString(1, username);
	            ps.setString(2, password);
	            ResultSet rs = ps.executeQuery();

	            status = rs.next(); // If a row exists, login is successful
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return status;
	    }

	  public void setTimeTable(String username, String[] days, String[] p1, String[] p2, String[] p3, String[] p4, String[] p5, String[] p6) {
		    String updateSql = "UPDATE timetable SET period_1=?, period_2=?, period_3=?, period_4=?, period_5=?, period_6=? " +
		                       "WHERE USERNAME=? AND day_of_week=?";
		    String insertSql = "INSERT INTO timetable (USERNAME, day_of_week, period_1, period_2, period_3, period_4, period_5, period_6) " +
		                       "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

		    try (Connection con = DBCon.getConnection();
		         PreparedStatement updatePs = con.prepareStatement(updateSql);
		         PreparedStatement insertPs = con.prepareStatement(insertSql)) {

		        for (int i = 0; i < days.length; i++) {
		      
		            updatePs.setString(1, p1[i]);
		            updatePs.setString(2, p2[i]);
		            updatePs.setString(3, p3[i]);
		            updatePs.setString(4, p4[i]);
		            updatePs.setString(5, p5[i]);
		            updatePs.setString(6, p6[i]);
		            updatePs.setString(7, username);
		            updatePs.setString(8, days[i]);

		            int rowsAffected = updatePs.executeUpdate();

		        
		            if (rowsAffected == 0) {
		                insertPs.setString(1, username);
		                insertPs.setString(2, days[i]);
		                insertPs.setString(3, p1[i]);
		                insertPs.setString(4, p2[i]);
		                insertPs.setString(5, p3[i]);
		                insertPs.setString(6, p4[i]);
		                insertPs.setString(7, p5[i]);
		                insertPs.setString(8, p6[i]);
		                insertPs.executeUpdate();
		            }
		        }

		        System.out.println("Timetable updated/inserted successfully for teacher: " + username);

		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		}

	
	
	
	

	










}








	
	
	
	
	
	
	
	
	
	
	
	
	
	


