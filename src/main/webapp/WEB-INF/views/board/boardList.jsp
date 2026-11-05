<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%@ include file="../includes/header.jsp"%>

<div>
	<div>
		${count}
	</div>
	<table>
		<thead>
		<tr>
			<th>번호</th>
			<th>제목</th>
			<th>작성자</th>
			<th>작성일</th>
			<th>조회수</th>
		</tr>
		</thead>
		<c:forEach var="board" items="${boards }">
			<tr>
				<td>${board.num }</td>
				<td><a href="view?num=${board.num}">${board.title }</a></td>
				<td>${board.writer }</td>
				<td><fmt:formatDate value="${board.regdate}"
									pattern="yyyy-MM-dd" /></td>
					<%-- <td>${board.regdate }</td> --%>
				<td>${board.hitcount }</td>
			</tr>
		</c:forEach>
	</table>
	<div>
		<ul>
			<c:if test="${p.startPage  > p.blockPage}">
				<li><a href="list?pageNum=${p.startPage-p.blockPage }&searchField=${p.searchField}&searchWord=${p.searchWord}">Previous</a></li>
			</c:if>
			<c:forEach begin="${p.startPage }" end="${p.endPage }" var="i">
				<c:if test="${p.currentPage == i}">
					<li><a href="#">${i}</a></li>
				</c:if>
				<c:if test="${p.currentPage != i}">
					<li><a href="list?pageNum=${i}&searchField=${p.searchField}&searchWord=${p.searchWord}">${i}</a></li>
				</c:if>
			</c:forEach>
			<!-- 다음 -->
			<c:if test="${p.endPage   < p.totPage}">
				<li><a href="list?pageNum=${p.endPage +1 }&searchField=${p.searchField}&searchWord=${p.searchWord}">Next</a></li>
			</c:if>
		</ul>
		<form action="list">
			<select id="searchField" name="searchField">
				<option value="title" ${p.searchField eq 'title' ? 'selected' : ''}>제목</option>
				<option value="writer" ${p.searchField eq 'writer' ? 'selected' : ''}>작성자</option>
			</select>
			<input type="text" id="searchWord" name="searchWord" value="${p.searchWord}">
			<button type="submit">Search</button>
		</form>
	</div>

</div>
<%@ include file="../includes/footer.jsp"%>
