<%--
		웹 동작
		-----
		Client(브라우저)   Server(톰캣)
		  | 파일 요청        | 파일을 찾아서 실행된 결과를 보내준다
		  *** 모든 요청은 주소창을 이용한다
		               ---- 유일하게 서버와 연결된다
		  *** 반드시 맨뒤에 파일명을 요청 
		  
		  파일명을 생략 (첫페이지) => welcome files 등록
		  	index.html / index.jsp => 자동 실행
		  -------------------------------
		  파일 확장자 생략 / 새로운 파일명
		  /main, /main.naver / .do
		  PathVariable
		  /admin/1234
		  ------------------------------- MVC 구조
		  
		  사용 도구
		  	브라우저 / 웹 서버 / 웹 애프리케이션 (톰캣) / 데이터베이스
		  	                 | 내장 웹 서버가 있다 (50명)
		  정적 페이지 : HTML / CSS => 소스자체 변경
		  동적 페이지 : JavaScript / JSP / Servlet
		             => 사용자의 값을 입력받아서 새로운 데이터를 출력
		             
		  서블릿
		  Servlet => Server + let => 서버에서 실행되는 가벼운 프로그램
		  	=> 확장자 => .Java (Java기반의 웹 프로그램)
		  	단점 : 소스 변경시마다 컴파일 후 실행 => 바로 실행이 가능하게 만든 파일 : JSP
		  	장점 : 보안이 뛰어나다 (.class 배포)
		  	-------------------------------------------------------
		  	보안이 필요한 소스 : Servlet
		  	화면에 출력시에는 JSP
		  	스프링 라이브러리 => 서블릿
		  JSP
		  	Java + HTML => 동시에 사용 : 복잡하다 (구분을 잘해야 된다)
		  	----------- 분리 / MVC
		  	=> HTML으로만 만든 파일 : ThymeLeaf (최신 기술)
		  	=> ASP(c#), Django(파이썬)
		  	=> JSP(웹) / FastAPI(AI)
		  	
		  변환
		  ---
		    => _jspService() 안에 첨부
		       ------------- 메소드 정의하는 => JSP
		  자바 / HTML 분리
		    자바 코딩
		      <% %> 스크립트릿 => 일반 자바 코딩
		      <%= %> 표현식 => 변수 / 결과값 출력
		      <%! %> 메소드 / 멤버변수 정의 => 사용 빈도가 거의 없다
		      
		  class basic_total_jsp extends HttpJspBase {
		  
		  } 
		  
		  <%
		  	주석 => 자바 동일
		  	//
		  	/* */
		  	명령문이 종료;
		  %>
		  
		  out.println( );
		              |
		           <%= %>
		           
		  JSP
		   1. 지시자
		      page / include / taglib
		   2. 자바와 HTML분리
		   3. 내장객체
		   4. 액션 태그 / 자바 빈즈
		   5. 상태 유지 : 변수값 유지
		      session / cookie
		   6. database 연동
		      JDBC / DBCP / ORM (MyBatis)
		   7. 사이트 제작 방법 => 실제 이력서에 첨부

 --%>
 <%--
 	public void _jspService() {
  --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>
<%--
	}
 --%>