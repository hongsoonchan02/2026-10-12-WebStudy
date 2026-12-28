<%--
	JSP (Java Server Page)
		서버에서 실행되는 자바 파일 (파일 => 페이지)
	1) 동작 과정
		1. 사용자 웹 브라우저
		   JSP 페이지 요청 => 주소창
		2. 웹 서버
		   파일 요청을 받는다
		   => HTML / XML 처리
		   => JSP / Servlet 요청
		   	  -----------------
		3. WAS (Web Application Server) => 톰캣
		   => 자바 번역
		   => a.jsp => 자바로 변경 a_jsp.java
		   => 컴파일 => a_jsp.class 생성
		   => a_jsp.class를 한줄씩 번역
		   => HTML만 메모리에 저장
		4. 웹 브라우저에서 IO (스트림을 이용해서 브라우저에 실행)
		*** 브라우저에서 서버와 연결 => 주소창만 가능하다
		*** 자바코딩은 번역 => HTML만 남는다
	2) 지시자
	3) 스크립트릿 : 자바가 코딩되는 부분
	4) 내장 객체 : 미리 선언해서 필요시에 사용
	5) session VS cookie
	6) 데이터베이스 연동 : JDBC / DBCP
	7) MVC 구조
	8) 1차 프로젝트
	-----------------------------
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