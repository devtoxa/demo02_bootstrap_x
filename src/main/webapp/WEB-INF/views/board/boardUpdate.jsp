<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="../includes/header.jsp"%>
<c:if test="${empty sessionScope.sMember}">
	<c:redirect url="/board/list" />
</c:if>
<div>
	<form method="post">
		<div>
			<label for="title">제목:</label> <input type="text" id="title" placeholder="Enter title"
				name="title" value=${board.title }>
		</div>
		<div>
			<label for="pwd">글쓴이:</label> <input type="text"
				id="writer" placeholder="Enter writer" name="writer" readonly="readonly"
				value="${board.writer }">
		</div>
		<div>
			<label for="content">내용</label>
			<textarea rows="5" id="content" name="content">${board.content}</textarea>
		</div>
		<div>
			<button type="button" id="btnUpdate">Update</button>
		</div>
		<input type="hidden" value="${board.num }" id="num" />
	</form>
</div>
<script>
	$("#btnUpdate").click(
			function() {
				dataVal = {
					"title" : $("#title").val(),
					"content" : $("#content").val(),
					"num" : $("#num").val()
				}
				console.log(dataVal);
				$.ajax({
					type : "PUT",
					url : "/board/update",
					contentType: "application/json;charset=utf-8",
					data : JSON.stringify(dataVal),
					success : function(resp) {
						console.log(resp);
						//alert(JSON.parse(resp))
						alert("수정성공");
					},
					error : function(e) {
						console.log(e);
						alert("수정 실패:" + e)
					}
				})
			})
</script>
<%@ include file="../includes/footer.jsp"%>