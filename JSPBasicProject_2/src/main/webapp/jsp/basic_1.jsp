<%--
	Chapter 01 => 웹  프로그램의 이해
	개념 / 동작 원리 / 간단 예제 / 핵심 정리
	
	웹 동적 콘텐츠
	----------
	1. 웹의 동작
	   클라이언트 / 서버 구성
	   | 브라우저   | 웹 서버 / 톰캣
	   			
	   			1) 웹 페이지 요청 : URL의 마지막은 반드시 파일명이 존재해야된다
	   브라우저 ------------------> 웹 서버
	   `			인터넷		 요청 파일 목록 => 없는 경우 404
	          <-----------------
	             2) 서버 응답
	          | 전송시에 <html>을 전송한다 : JSP / Servlet HTML로 변환
	                   -----------
	                   브라우저에서 바로 실행
	   클라이언트    서버로 서비스 요청 = 브라우저
	   서버        요청 처리 후 응답 = 웹 서버 (아파치, IIS ...)
	                              톰캣 / 레진 ...
	   요청 (request) : 클라이언트가 보내는 데이터
	   응답 (response) : 서버에서 클라이언트로 결과물
	   HTTP   클라이언트 / 서버가 통신하는 규칙 (프로토콜)
	 
	2) 동작 과정
				1. 클라이언트 (브라우저)
				      사용자가 index.jsp 요청 => 주소창
				2. 웹 서버(톰캣) => 50명 정도 수용헐 수 있는 웹 서버를 가지고 있다
				   => 스프링 부트에서는 내장 톰캣을 사용한다
				3. index.jsp 찾는다
				   | java파일로 변환 => index_jsp.java
				   | index_jsp.java => 컴파일 => index_jsp.class
				   | 인터프리터 => .class 한줄씩 읽어서 출력
				   | 메모리에 out.write() 출력 => html
				4. 저장된 메모리에 HTML을 읽어서 브라우저에 출력한다
				   ** 브라우저는 HTML/XML/JSON만 실행이 가능
			요청 : http://localhost:8080/index.jsp
			                            ---------
			*** 브라우저는 JSP코드를 직접 실행할 수 없다.
			            ------ 컴파일 => 메모리 HTML만 저장 => 톰캣
			            톰캣 : WAS (Web Application Server)
	 19page
	 3) 정적페이지 / 동적페이지
	   HTML/CSS   JavaScript/JSP/Servlet
	   
	   정적페이지
	       미리 작성된 HTML파일을 그대로 클라이언트에 전달
	       특징)
	       		HTML 파일을 그대로 출력
	       		사용자에 따라 내용이 자동으로 변경되지 않는다 (한번 => 소스 변경)
	       		서버 실행이 없어도 실행된다
	       		HTML / CSS
	   동적페이지
	       사용자의 요청에 따라 데이터를 변경해서 실행이 가능
	       특징)
	           사용자에 따라 결과값이 달라진다 : 검색
	           데이터베이스 연동이 가능
	           Java 프로그램을 실행할 수 있다.
	           JSP / Servlet / JavaScript
	           
	 4) JSP란 무엇인가
	    1. 개념
	       JSP (Java Server Page)
	       = Java기반으로 서버에서 동적 페이지를 생성하는 기술
	       = HTML안에서 Java 코드 작성해서 사용자에게 보여줄 웹 페이지를 만드는 기술

		2. JSP 시작
		   page : 지시자 => 파일에 대한 정보
		   		  contentType="text/html; charset=UTF-8
		   		  => 브라우저에 HTML을 전송한다
		   		  => JSP => HTML
		   		  => text / xml XML , text/plain : JSON
		   		  => 문자셋 => charset=UTF-8 : 한글 깨짐 방지
		   		          => EUC-KR (OLD)
		   JSP의 기본 문법
		   => 자바 코딩
		   <@%  %> : 지시자 => JSP 페이지 설정
		   			 ***page : 파일 정보
		   			 include : 특정 영역에 다른 JSP를 첨부
		   			 ***taglib : 자바무넙ㅂ => 태그로 설정
		   <%   %> : 기본 문법 적용 => 일반 자바 코드 = 스크립트릿
		   <%!  %> : 메소드 정의 / 멤버 변수 설정 = 선언문
		   <%=  %> : 결과값을 화면 출력 = 표현식
		   ----------------------- 자바와 HTML을 구분시 사용
		   
		5) JSP 실행 원리
		   => JSP는 내부적으로 Servlet으로 변환되서 실행
		        hello.jsp
		           |
		        hello_jsp.java : 
		           | 컴파일 =========== javac
		        hello_jsp.class
		           | 인터프리트 ======== java
		          실행결과를 메모리에 저장
		           |
		         브라우저 읽어서 출력 --------------- 톰캣
		    실행 => hello.jsp
		           |
		         hello_jsp.java 존재여부
		           |
		     --------------------
		     |                  |
		    존재                미존재
		     |                  |
		   컴파일              파일 생성후 컴파일
		  6) JSP의 특징
	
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
	<%-- <h1>JSP 시작</h1>
	<%
		// 변수 / 메소드 호출 / 연산 / 제어문 = 무조건 자바 문법
		String msg = "Hello JSP!!";
	%>
	<p>
	<%= msg %> --%>
	<h1>Korea Fighting</h1>
</body>
</html>