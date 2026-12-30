package com.sist.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class RecipeDAO {
	
	private Connection conn;
	private PreparedStatement ps;
	private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";
	private static RecipeDAO dao;
	
	public RecipeDAO() {
		
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public void getConnection() {
		
		try {
			conn = DriverManager.getConnection(URL, "hr", "happy");
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public void disConnection() {
		
		try {
			
			if(conn != null) {
				conn.close();
			}
			if(ps != null) {
				ps.close();
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public static RecipeDAO getInstance() {
		
		if(dao == null) {
			dao = new RecipeDAO();
		}
		
		return dao;
	}
	
	public List<RecipeBean> recipeListData(int page) {
		
		List<RecipeBean> list = new ArrayList<RecipeBean>();
		
		try {
			
			getConnection();
			String sql = "SELECT title, poster, chef, link, hit "
					+ "FROM recipe "
					+ "OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, (page-1) * 12);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				
				RecipeBean vo = new RecipeBean();
				
				vo.setTitle(rs.getString(1));
				vo.setPoster(rs.getString(2));
				vo.setChef(rs.getString(3));
				vo.setLink(rs.getString(4));
				vo.setHit(rs.getInt(5));
				list.add(vo);
			}
			
			rs.close();
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			disConnection();
		}
		
		return list;
	}
	
	public int recipeTotalPage() {
		
		int totalPage = 0;
		
		try {
			getConnection();
			String sql = "SELECT CEIL(COUNT(*) / 12) FROM recipe";
			ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			rs.next();
			totalPage = rs.getInt(1);
			rs.close();
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			disConnection();
		}
		
		return totalPage;
	}
}
