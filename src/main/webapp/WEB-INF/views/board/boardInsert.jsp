<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="../includes/header.jsp"%>

<div >
	<form action="insert" method="post">
		<div>
			<label for="title">제목:</label> <input type="text" id="title" placeholder="Enter title"
				name="title">
		</div>
		<div>
			<label for="writer">글쓴이:</label> <input type="text" readonly="readonly"
				id="writer" placeholder="Enter writer" name="writer" value="${sessionScope.sMember.id}" >
		</div>
		<div>
			<label>내용</label>
			<textarea rows="5" id="content" name="content"></textarea>
		</div>
		<div>
			<button type="submit">Submit</button>
		</div>
	</form>
</div>
<%@ include file="../includes/footer.jsp"%>