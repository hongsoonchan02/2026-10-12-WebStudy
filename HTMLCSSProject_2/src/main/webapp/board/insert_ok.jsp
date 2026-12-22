<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.sist.dao.* , com.sist.vo.*"%>
<%
	String name = request.getParameter("name");
	String pwd = request.getParameter("pwd");
	String subject = request.getParameter("subject");
	String content = request.getParameter("content");
	
	BoardVO vo = new BoardVO();
	vo.setName(name);
	vo.setSubject(subject);
	vo.setContent(content);
	vo.setPwd(pwd);
	
	BoardDAO dao = new BoardDAO();
	dao.boardInsert(vo);
	
	response.sendRedirect("list.jsp");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>