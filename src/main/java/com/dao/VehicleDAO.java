
	package com.dao;

	import java.sql.*;
	import java.util.ArrayList;
	import java.util.List;

	import com.model.Vehicle;

	public class VehicleDAO {

	    private static final String URL = "jdbc:mysql://localhost:3306/vi?useSSL=false&serverTimezone=UTC";
	    private static final String USER = "root";
	    private static final String PASSWORD = "Root";

	   
	    static {
	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	        } catch (ClassNotFoundException e) {
	            e.printStackTrace();
	        }
	    }

	    
	    public boolean addVehicle(Vehicle v) {
	        String sql = "INSERT INTO vehicleinvestigation(owner_name, model_name, colour, registration_no, reason, status) VALUES(?,?,?,?,?,?)";
	        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setString(1, v.getOwnerName());
	            ps.setString(2, v.getModelName());
	            ps.setString(3, v.getColour());
	            ps.setString(4, v.getRegistrationNo());
	            ps.setString(5, v.getReason());
	            ps.setString(6, v.getStatus());

	            int rows = ps.executeUpdate();
	            return rows > 0;

	        } catch (SQLIntegrityConstraintViolationException e) {
	            System.out.println("Duplicate registration number!");
	            return false;
	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        }
	    }


	    public boolean updateVehicle(Vehicle v) {
	        String sql = "UPDATE vehicleinvestigation SET owner_name=?, model_name=?, colour=?, registration_no=?, reason=?, status=? WHERE id=?";
	        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setString(1, v.getOwnerName());
	            ps.setString(2, v.getModelName());
	            ps.setString(3, v.getColour());
	            ps.setString(4, v.getRegistrationNo());
	            ps.setString(5, v.getReason());
	            ps.setString(6, v.getStatus());
	            ps.setInt(7, v.getId());

	            int rows = ps.executeUpdate();
	            return rows > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        }
	    }

	
	    public boolean deleteVehicle(int id) {
	        String sql = "DELETE FROM vehicleinvestigation WHERE id=?";
	        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setInt(1, id);
	            int rows = ps.executeUpdate();
	            return rows > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        }
	    }

	
	    public boolean updateStatus(int id, String status) {
	        String sql = "UPDATE vehicleinvestigation SET status=? WHERE id=?";
	        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setString(1, status);
	            ps.setInt(2, id);
	            int rows = ps.executeUpdate();
	            return rows > 0;

	        } catch (SQLException e) {
	            e.printStackTrace();
	            return false;
	        }
	    }

	
	    public Vehicle getVehicleById(int id) {
	        String sql = "SELECT * FROM vehicleinvestigation WHERE id=?";
	        Vehicle v = null;
	        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
	             PreparedStatement ps = conn.prepareStatement(sql)) {

	            ps.setInt(1, id);
	            ResultSet rs = ps.executeQuery();
	            if (rs.next()) {
	                v = new Vehicle();
	                v.setId(rs.getInt("id"));
	                v.setOwnerName(rs.getString("owner_name"));
	                v.setModelName(rs.getString("model_name"));
	                v.setColour(rs.getString("colour"));
	                v.setRegistrationNo(rs.getString("registration_no"));
	                v.setReason(rs.getString("reason"));
	                v.setStatus(rs.getString("status"));
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return v;
	    }

	
	    public List<Vehicle> getAllVehicles() {
	        List<Vehicle> list = new ArrayList<>();
	        String sql = "SELECT * FROM vehicleinvestigation ORDER BY id DESC";
	        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
	             Statement stmt = conn.createStatement();
	             ResultSet rs = stmt.executeQuery(sql)) {

	            while (rs.next()) {
	                Vehicle v = new Vehicle();
	                v.setId(rs.getInt("id"));
	                v.setOwnerName(rs.getString("owner_name"));
	                v.setModelName(rs.getString("model_name"));
	                v.setColour(rs.getString("colour"));
	                v.setRegistrationNo(rs.getString("registration_no"));
	                v.setReason(rs.getString("reason"));
	                v.setStatus(rs.getString("status"));
	                list.add(v);
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return list;
	    }
	}


