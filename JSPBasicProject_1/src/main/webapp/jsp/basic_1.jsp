<%--
	서블릿 : Servlet
		   Server + let
		   			--- 가벼운 프로그램
		   단점 보완 => JSP
	-------------------------------
	Servlet : 순수 자바 => .class
	JSP : HTML + Java => 파일 => 보안의 문제
	------------------------------------
	보안 / HTML없이 연결 => 서블릿 => Controller => Spring도 서블릿으로 제작
	DB / Manager => model ==> MVC
	화면 UI => JSP => View
	
	PageContext pageContext;
    HttpSession session = null;
    ServletContext application;
    ServletConfig config;
    JspWriter out = null;
    Object page = this;
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="com.sist.vo.*" %>
<%@ page import="com.sist.dao.*" %>
<%@ page import="java.util.*" %>
<%
	EmpDAO dao = EmpDAO.getInstance();
	List<EmpVO> list = dao.empListData();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/table.css">
<style type="text/css">

.table {
	width: 800px;
	margin: 10px auto;
}

</style>
</head>
<body>
<%-- 자바의 변수는 자바 영역이 아닌 부분에서 코딩시 일반 텍스트로 인식한다 --%>
	<h1>사원 정보</h1>
	<table class="table">
		<thead>
			<tr>
				<th>사번</th>
				<th>이름</th>
				<th>직위</th>
				<th>입사일</th>
				<th>급여</th>
			</tr>
		</thead>
		<tbody>
			<%
				for(EmpVO vo : list) {
			%>
				<tr>
					<td><% out.println(vo.getEmpno()); %></td>
					<td><%= vo.getEname() %></td>
					<td><%= vo.getJob() %></td>
					<td><%= vo.getHiredate().toString() %></td>
					<td><%= vo.getSal() %></td>
				</tr>
			<%
				}
			%>
		</tbody>
	</table>
</body>
</html>