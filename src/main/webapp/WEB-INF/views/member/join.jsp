<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="../includes/header.jsp"%>
<div>
	<form action="join" method="post" id="frm">
		<div>
			<label for="name">Name:</label> <input type="text" id="name" placeholder="Enter name" name="name">
		</div>
		<div>
			<div>
				<label for="id">id:</label> <input type="text"
					id="id" placeholder="Enter Userid" name="id">
			</div>
			<div>
				<span id="idcheck"></span>
			</div>
		</div>
		<div>
			<label for="password">Password:</label> <input type="password" id="password" placeholder="Enter password"
				name="password">
		</div>

		<div>
			<label for="pwd_check">Password_Check:</label> <input type="password" id="pwd_check" placeholder="Enter pwd_check"
				name="pwd_check">
		</div>
		<div>
			<label for="addr">Address:</label> <input type="text" id="addr" placeholder="Enter Address"
				name="addr">
		</div>
		<div>
			<button type="button" id="btnJoin">회원가입</button>
		</div>
	</form>
</div>
<script>
$("#btnJoin").click(function(){
	  if ($("#password").val() !=$("#pwd_check").val()){
		  alert("비밀번호, 재입력 비밀번호가 다릅니다");
		return ;
	  }
	  let data ={
			 id : $("#id").val(),
			 name :$("#name").val(),
			 password :$("#password").val(),
			 addr : $("#addr").val()
	  }
	$.ajax({
		type:"post",
		url : "/member/join",
		contentType : "application/json;charset=utf-8",
		data :  JSON.stringify(data)    //id, name, password,addr
	})
	.done(function(resp){
		//alert(resp)
		if(resp=="success"){
			  alert("회원 가입을 축하합니다");
			  location.href="/board/list"
		}else if(resp=="fail"){
			$("#idcheck").html("<b>이미 존재하는 아이디 입니다. </b>");
			$("#id").val("");
		}
	})
	.fail(function(e){
		alert("회원가입실패 :" + e);
	})
})

</script>







<%@ include file="../includes/footer.jsp"%>