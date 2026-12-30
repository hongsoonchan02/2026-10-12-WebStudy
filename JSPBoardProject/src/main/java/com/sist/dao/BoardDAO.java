package com.sist.dao;
/*
 *     DBCP => DataBase Connection Pool 
 *                                ------ Connection객체 저장 장소 
 *     => 장점 
 *        1) 미리 Connection 연결된 상태 => 연결에 소모되는 시간을 줄일 수 있다 
 *           => 속도가 빠르다 
 *        2) Connection을 제한할 수 있다 => Connection 관리가 쉽다
 *        3) 웹프로그램에 쉽게 무너지지 않는다 
 *        4) 모든 웹 프로그램의 기본이 된다 
 *        5) 사용후에 재사용이 가능하다 
 *        6) 데이터베이스 정보를 서버안에 저장 => 보안 뛰어나다 
 *     => 동작 
 *        1) 사용자가 Connection 요청 
 *           => POOL에 저장된 Connection을 빌려준다 
 *        2) 사용자가 사용한다 
 *           => SQL 
 *        3) 사용후에 Connection을 POOL로 반환 
 *        
 *        
 *        매번 Connection의 새로운 객체 생성  
 *        저장된 Connection 객체의 주소 이용 
 *      
 */
import java.util.*;
import java.sql.*;
import javax.naming.*;
import javax.sql.*;
public class BoardDAO {
   private Connection conn;// POOL안에 있는 Connection객체의 주소값 받기 
   private PreparedStatement ps;
   private static BoardDAO dao;
   
   // POOL안에 Connection 객체 가지고 오기 
   public void getConnection()
   {
	   try
	   {
		   // JNDI => 탐색기와 동일하게 이름으로 제공
		   Context init=new InitialContext();
		   Context c=(Context)init.lookup("java://comp/env");
		   DataSource ds=(DataSource)c.lookup("jdbc/oracle");
		   // 저장 
		   conn=ds.getConnection();
	   }catch(Exception ex)
	   {
		   ex.printStackTrace();
	   }
   }
   // POOL안으로 반환 => 재사용 
   public void disConnection()
   {
	   try
	   {
		   if(ps!=null) ps.close();
		   if(conn!=null) conn.close();
	   }catch(Exception ex) {}
   }
   // 싱글턴 
   public static BoardDAO getInstance()
   {
	   if(dao==null)
		   dao=new BoardDAO();
	   return dao;
   }
   
   // 기능 
   // 1. 목록 SELECT 
   //     결과값 => 브라우저에 출력 대상    사용자가 요청값 
   /*
    *   게시물 한개 => BoardVO 
    *   게시물 여러개 => List<BoardVO>
    */
   public List<BoardVO> boardListData(int page)
   {
	   List<BoardVO> list=
			   new ArrayList<BoardVO>();
	   try
	   {
		   // 1. Connection 빌리기 
		   getConnection();
		   // 2. SQL 제작 => INDEX 자동으로 생성 => PK, Unique
		   String sql="SELECT /*+ INDEX_DESC(jspBoard jb_no_pk)*/no,subject,name,regdate,hit "
		   		+ "FROM jspBoard "
		   		+ "OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY";
		   // MySQL, PostgreSQL => LIMIT
				     
		   // 3. 오라클 전송
		   ps = conn.prepareStatement(sql);
		   // 3-1 ? => 값을 채운다
		   ps.setInt(1, (page-1) * 10);
		   // 4. 실행 결과를 가지고 온다
		   ResultSet rs = ps.executeQuery();
		   // 5. List에 담기 ==> selectList(SQL, VO)
		   while(rs.next()) {
			   
			   BoardVO vo = new BoardVO();
			   vo.setNo(rs.getInt(1));
			   vo.setSubject(rs.getString(2));
			   vo.setName(rs.getString(3));
			   vo.setRegdate(rs.getDate(4));
			   vo.setHit(rs.getInt(5));
			   
			   list.add(vo);
		   }
		   rs.close();
	   }catch(Exception ex)
	   {
		   // 오류 체크 
		   ex.printStackTrace();
	   }
	   finally
	   {
		   // 반환 => 재사용 목적 
		   disConnection();
	   }
	   return list;
   }
   // 1-1. 총페이지 SELECT
   public int boardTotalPage() {
	   
	   int total = 0;
	   
	   try {
		   // Connection 주소 얻기
		   getConnection();
		   // SQL
		   String sql = "SELECT CEIL(COUNT(*) / 10) FROM jspBoard";
		   // 오라클 전송
		   ps = conn.prepareStatement(sql);
		   // 실행 요청 => 결과값 받기
		   ResultSet rs = ps.executeQuery();
		   // 첫번째 데이터 출력위치에 커서 이동
		   rs.next();
		   total = rs.getInt(1);
		   rs.close();
	   } catch(Exception e) {
		   e.printStackTrace();
	   } finally {
		   // 반환 => Connection (재사용)
		   disConnection();
	   }
	   
	   return total;
   }
   // 2. 글쓰기  INSERT
   public void boardInsert(BoardVO vo) {
	   
	   try {
		   getConnection();
		   String sql = "INSERT INTO jspBoard(no, name, subject, content, pwd) "
		   		+ "VALUES(jb_no_seq.nextval,?,?,?,?)";
		   ps = conn.prepareStatement(sql);
		   // ?에 값 채우기
		   ps.setString(1, vo.getName());
		   ps.setString(2, vo.getSubject());
		   ps.setString(3, vo.getContent());
		   ps.setString(4, vo.getPwd());
		   
		   // 실행 요청
		   ps.executeUpdate(); // commit이 추가
	   } catch(Exception e) {
		   e.printStackTrace();
	   } finally {
		   
	   }
   }
   // 3. 상세보기 SELECT
   public BoardVO boardDetailData(int no) {
	   
	   BoardVO vo = new BoardVO();
	   
	   try {
		   getConnection();
		   String sql = "UPDATE jspBoard SET "
		   		+ "hit=hit+1 "
		   		+ "WHERE no=?";
		   ps = conn.prepareStatement(sql);
		   ps.setInt(1, no);
		   ps.executeQuery();
		   
		   sql = "SELECT no, name, subject, content, regdate, hit "
		   		+ "FROM jspBoard "
		   		+ "WHERE no=?";
		   
		   ps = conn.prepareStatement(sql);
		   ps.setInt(1, no);
		   
		   ResultSet rs = ps.executeQuery();
		   rs.next();
		   vo.setNo(rs.getInt(1));
		   vo.setName(rs.getString(2));
		   vo.setSubject(rs.getString(3));
		   vo.setContent(rs.getString(4));
		   vo.setRegdate(rs.getDate(5));
		   vo.setHit(rs.getInt(6));
		   rs.close();
		   
	   } catch(Exception e) {
		   e.printStackTrace();
	   } finally {
		   disConnection();
	   }
	   return vo;
   }
   // 4. 수정  UPDATE
   // 5. 삭제  DELETE 
   /////////////////////////// C(INSERT)R(SELECT)U(UPDATE)D(DELETE)
   
}






