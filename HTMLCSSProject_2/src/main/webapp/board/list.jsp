<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*, com.sist.vo.*, com.sist.dao.*"%>
<%
	// 1. 사용자로부터 페이지를 받는다
	String strPage = request.getParameter("page");
	// 2. 처음 => 값이 없다
	if(strPage == null) {
		strPage="1"; // default page
	}
	int curPage=Integer.parseInt(strPage);
	BoardDAO dao = new BoardDAO();
	List<BoardVO> list = dao.boardListData(1);
	int count = dao.boardRowCount();
	int totalPage=(int)(Math.ceil(count/10.0)); // 총페이지
	int rowCount = count;
	count = count-((curPage-1)*10);
	
	final int BLOCK = 5;
	int startPage = ((curPage-1)/BLOCK*BLOCK) + 1;
	int endPage = ((curPage-1)/BLOCK*BLOCK) + BLOCK;
	if(endPage > totalPage) {
		endPage = totalPage;
	}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>자유게시판</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "맑은 고딕", sans-serif;
    background: #f5f7fb;
    color: #263445;
    padding: 70px 20px;
}

/* 전체 게시판 */
.board {
    width: 850px;
    max-width: 100%;
    margin: 0 auto;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.05);
}

/* 게시판 제목 */
.board-header {
    margin-bottom: 30px;
    border-bottom: 1px solid #e9edf2;
    padding-bottom: 22px;
}

.board-header h1 {
    font-size: 27px;
    font-weight: 700;
    color: #26354a;
    margin-bottom: 8px;
}

.board-header p {
    font-size: 13px;
    color: #929cac;
}

/* 게시판 상단 */
.board-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
    font-size: 13px;
}

.board-top b {
    color: #3478e5;
    font-size: 15px;
}

/* 새글 버튼 */
.board-new a {
    display: inline-block;
    background: #3478e5;
    color: white;
    padding: 9px 18px;
    text-decoration: none;
    border-radius: 5px;
    font-size: 13px;
    font-weight: bold;
    transition: 0.2s;
}

.board-new a:hover {
    background: #245fc0;
}

/* 테이블 */
table {
    width: 100%;
    border-collapse: collapse;
    border-top: 2px solid #26354a;
    background: white;
}

thead {
    background: #f7f8fa;
}

th, td {
    padding: 15px 10px;
    border-bottom: 1px solid #e9edf2;
    text-align: center;
    font-size: 13px;
}

th {
    font-weight: 600;
    color: #49566a;
}

td.title {
    text-align: left;
    padding-left: 20px;
}

td.title a {
    color: #263445;
    text-decoration: none;
}

td.title a:hover {
    color: #3478e5;
    text-decoration: underline;
}

tbody tr {
    transition: 0.2s;
}

tbody tr:hover {
    background: #f5f8ff;
}

/* 번호 */
td.num {
    color: #8994a5;
}

/* 페이지 번호 */
.pagination {
    display: flex;
    justify-content: center;
    gap: 6px;
    margin-top: 30px;
}

.pagination a {
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 1px solid #e2e6ec;
    border-radius: 4px;
    text-decoration: none;
    color: #667085;
    font-size: 12px;
}

.pagination a.active {
    background: #26354a;
    color: white;
    border-color: #26354a;
}

/* 모바일 */
@media(max-width: 600px) {

    body {
        padding: 25px 10px;
    }

    .board {
        padding: 20px 12px;
    }

    .board-header h1 {
        font-size: 23px;
    }

    .table-wrap {
        overflow-x: auto;
    }

    table {
        min-width: 600px;
    }
}
</style>
</head>

<body>

<div class="board">

    <!-- 게시판 제목 -->
    <div class="board-header">
        <h1>자유게시판</h1>
    </div>

    <!-- 게시판 상단 -->
    <div class="board-top">

        <div>
            전체 게시글 <b><%= rowCount %></b>건
        </div>

        <div class="board-new">
            <a href="insert.jsp">+ 새글 작성</a>
        </div>

    </div>

    <!-- 게시글 목록 -->
    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th width="10%">번호</th>
                    <th>제목</th>
                    <th width="15%">이름</th>
                    <th width="15%">작성일</th>
                    <th width="10%">조회수</th>
                </tr>
            </thead>
            <tbody>
            <% for(BoardVO vo : list) {
            	
            %>
                <tr>
                    <td class="num"><%= count-- %></td>
                    <td class="title">
                        <a href="detail.jsp"><%= vo.getSubject() %></a>
                    </td>
                    <td><%= vo.getName() %></td>
                    <td><%= vo.getRegdate().toString() %></td>
                    <td><%= vo.getHit() %></td>
                </tr>
             <%
            	}
             %>
            </tbody>
        </table>
    </div>

    <!-- 페이지 번호 -->
    <div class="pagination">
    	<a href="list.jsp?page=<%=curPage>1?curPage-1:curPage %>">«</a>
    	<%=curPage %> page / <%=totalPage %> pages
    	<a href="list.jsp?page=<%=endPage<totalPage?curPage+1:curPage%>">»</a>
    	<%-- <%
    		if(startPage > 1) {
    	%>
        <a href="list.jsp?page=<%=startPage-1 %>">«</a>
        <%
    		}
        %>
        <%
        	for(int i=startPage; i <= endPage; i++) {
        %>
        <a href="list.jsp?page=<%=i %>" class="active"><%= i==curPage ? "active" : "" %>
        	<%= i %>
        </a>
        <%
        	}
        %>
        <%
        	if(endPage < totalPage) {
        %>
        <a href="#">»</a>
        <%
        	}
        %> --%>
    </div>

</div>
</body>
</html>