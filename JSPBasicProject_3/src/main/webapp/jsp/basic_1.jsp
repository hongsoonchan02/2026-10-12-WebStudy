<%--
	1. 지시자
	   JSP의 기본 정보를 저장하고 있다
	   지시자 : <%@ 지시자명 속성=값 ... %>
	   <%@ page %> ===
	   	   ***info : 파일 정보 저장, 작성자, 작성일, 수정일, 무슨 프로그램
	   	   language : java => default
	   	   ***contentType : 브라우저에 어떤 형식의 파일인지 알려준다
	   	   	  text/html;charset=UTF-8 : 메모리에 저장 => 읽을때 HTML번역
	   	   	  text/xml;charset=UTF-8 : XML형식으로 출력
	   	   	  text/plain;charset=UTF-8 : JSON
	   	   extends : 확장 / 상속 => 사용빈도가 거의 없다
	   	   ***import : 라이브러리 읽을 경우
	   	   	  <%@ page import="java.util.*,java.io.*"%>
	   	   	  <%@ page import="java.util.*"%>
	   	   	  <%@ page import="java.io.*"%>
	   	   session : session 사용 여부 => default : true
	   	   		서버에 사용자의 일부 저장
	   	   		클라이언트에 저장 => cookie : 보안에 취약
	   	   		---------------------------------
	   	   		Spring
	   	   			Spring Security : session
	   	   			JWT : cookie ==> 선호 => 소셜로그인
					-----------------> 람다
	   	   ***buffer : 메모리에 HTML 저장하는 공간
	   	   			   기본 : 8kb => 화면이 전체 출력을 못하는 경우
	   	   			        16kb
	   	   autoFlush : buffer에 저장된 HTML을 화면에 출력하면 자동으로
	   	   			   이전의 HTML을 지운다 : true
	   	   			   ** 접속자마다 buffer(출력버퍼)가 한개만 생긴다
	   	   isThreadSafe : 쓰레드 사용여부 확인 : default : true
	   	   ***errorPage : 에러발생시 보여주는 파일을 지정
	   	   	  --------- 단점 : 1개만 제작
	   	   	  			종류별 에러 / 404, 403, 500 => web.xml 
	   	   ***isErrorPage : 에러페이지 여부 확인 : false
	   	   					=> 어떤 에러가 발생했는지 확인이 가능
	   	   ***pageEncoding : 파일에 대한 한글 설정
	   	   *** import외에는 반드시 한번만 사용이 가능
	   	   	   속성값 입력시는 반드시 ""
	   <%@ include %>
	   <%@ taglib %>
	2. 자바 코딩 위치 : 스크립트릿
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" info="JSP 기본문법 홍길동 26/12/29" 
	import="java.util.*, java.text.*" 
	buffer="16kb" errorPage="error.jsp"
%>
<%
	Date date = new Date();
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	String today = sdf.format(date);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	오늘은 <%= today %>입니다.<br>
	현재 버퍼의 크기 : <%= out.getBufferSize()-out.getRemaining() %><br>
	<%
		int a=10/0;
	%>
</body>
</html>