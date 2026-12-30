package com.sist.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class FoodDAO {
	
	private Connection conn;
	private PreparedStatement ps;
	private final String URL="jdbc:oracle:thin:@localhost:1521:XE";
	private static FoodDAO dao;
	
	// 드라이버 등록
	public FoodDAO() {
		
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	// 연결 => 이미 연결된 주소 얻기
	public void getConnection() {
		
		try {
			conn = DriverManager.getConnection(URL, "hr", "happy");
		} catch(Exception e) {
			
		}
	}
	// 해제 => 반환 (재사용)
	public void disConnection() {
		
		try {
			if(ps != null) {
				ps.close();
			}
			if(conn != null) {
				conn.close();
			}
		} catch(Exception e) {
			
		}
	}
	// 싱글톤
	public static FoodDAO getInstance() {
		
		if(dao == null) {
			dao = new FoodDAO();
		}
		return dao;
	}
	// 기능 => 목록 / 총페이지
	public List<FoodBean> foodListData(int page) {
		
		List<FoodBean> list = new ArrayList<FoodBean>();
		
		try {
			getConnection();
			String sql = "SELECT no, poster, name, time, type "
					+ "FROM food "
					+ "ORDER BY no ASC "
					+ "OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, (page-1)*12);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				
				FoodBean vo = new FoodBean();
				vo.setNo(rs.getInt(1));
				vo.setPoster("http://menupan.com" + rs.getString(2));
				vo.setName(rs.getString(3));
				vo.setTime(rs.getString(4));
				vo.setType(rs.getString(5));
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
	
	public int foodTotalPage() {
		
		int total = 0;
		
		try {
			
			getConnection();
			String sql = "SELECT CEIL(COUNT(*)/12) FROM food";
			ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			rs.next();
			total = rs.getInt(1);
			rs.close();
			
		} catch(Exception e) {
			
			e.printStackTrace();
			
		} finally {
			disConnection();
		}
		return total;
	}
}
