<%--
	 1. JSP의 동작 과정
	    a.jsp
	      |
	 2. JSP 생명주기
	 
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%!
	public void jspInit() {
		System.out.println("JSP 초기화"); // init()
	}

	public void jspDestroy() {
		System.out.println("JSP 종료"); // destroy()
	}
%>
<%
	// service()
	System.out.println("JSP 서비스 실행");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>JSP 생명주기 확인</h1>
</body>
</html>