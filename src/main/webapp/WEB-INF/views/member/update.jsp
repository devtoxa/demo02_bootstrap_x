<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ include file="../includes/header.jsp" %>
<div>
    <form id="frm">
        <div>
            <label for="name">Name:</label> <input type="text" id="name" placeholder="Enter name" name="name"
                                                   value="${ sMember.name }">
        </div>
        <div>
            <div>
                <label for="id">id:</label> <input type="text"
                                                   id="id" placeholder="Enter Userid" name="id" readonly="readonly"
                                                   value="${sMember.id}">
            </div>
            <div></div>
        </div>
        <div>
            <label for="password">Password:</label> <input type="password" id="password"
                                                           placeholder="Enter password"
                                                           name="password" value="${sMember.password}">
        </div>

        <div>
            <label for="pwd_check">Password_Check:</label> <input type="password" id="pwd_check"
                                                                  placeholder="Enter pwd_check"
                                                                  name="pwd_check" value="${sMember.password}">
        </div>
        <div>
            <label for="addr">Address:</label> <input type="text" id="addr" placeholder="Enter Address"
                                                      name="addr" value="${sMember.addr }">
        </div>
        <div>
            <button type="button" id="btnUpdate">회원정보수정</button>
        </div>
    </form>
</div>
<script>
    $("#btnUpdate").click(function () {
        if ($("#password").val() != $("#pwd_check").val()) {
            alert("비밀번호, 재입력 비밀번호가 다릅니다");
            return;
        }
        let data = {
            id: $("#id").val(),
            name: $("#name").val(),
            password: $("#password").val(),
            addr: $("#addr").val()
        }
        $.ajax({
            type: "put",
            url: "/member/update",
            contentType: "application/json;charset=utf-8",
            data: JSON.stringify(data)
            //id, name, password,addr
        }).done(function (resp) {
            //alert(resp)
            if (resp == "success") {
                alert("회원 정보 수정 완료");
                location.href = "/board/list"
            }
        }).fail(function (e) {
            alert("회원정보 수정 실패 :" + e);
        })
    })
</script>


<%@ include file="../includes/footer.jsp" %>