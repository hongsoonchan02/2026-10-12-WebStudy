package com.sist.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.sist.vo.EmpVO;
/*
 * DBCP MyBatis JPA
 *  |      |     |
 *  --------------
 *         |
 *        JDBC
 *         |
 *        오라클
 */
public class EmpDAO {

		private Connection conn;
		private PreparedStatement ps;
		private final String URL="jdbc:oracle:thin:@localhost:1521:XE";
		private static EmpDAO dao;
		
		public EmpDAO() {
			
			try {
				Class.forName("oracle.jdbc.driver.OracleDriver");
			} catch(Exception e) {
				e.printStackTrace();
			}
		}
		
		public static EmpDAO getInstance() {
			
			if(dao == null) {
				dao = new EmpDAO();
			}
			return dao;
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
				if(ps != null) {
					ps.close();
				}
				if(conn != null) {
					conn.close();
				}
			} catch(Exception e) {
				e.printStackTrace();
			}
		}
		
		public List<EmpVO> empListData() {
			
			List<EmpVO> list = new ArrayList<EmpVO>();
			
			try {
				getConnection();
				String sql = "SELECT empno, ename, job, hiredate, sal "
						+ "FROM emp "
						+ "ORDER BY empno ASC";
				ps = conn.prepareStatement(sql);
				ResultSet rs = ps.executeQuery();
				
				while(rs.next()) {
					
					EmpVO vo = new EmpVO();
					vo.setEmpno(rs.getInt(1));
					vo.setEname(rs.getString(2));
					vo.setJob(rs.getString(3));
					vo.setHiredate(rs.getDate(4));
					vo.setSal(rs.getInt(5));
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
}
