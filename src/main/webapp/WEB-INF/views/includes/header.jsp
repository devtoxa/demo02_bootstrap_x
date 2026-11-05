<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <title>Insert title here</title>
    <link rel="shortcut icon" href="#">
</head>
<body>
<div>
    <h1>[Board]</h1>
</div>
<nav>
    <div>
        <ul>
            <li><a href="/home">홈</a>
            <li>
                <a href="/board/list">리스트</a>

                <c:choose>
                <c:when test="${not empty sessionScope.sMember }">
            <li>
                <a href="/board/insert">글쓰기</a>
            </li>
            </c:when>
            </c:choose>
        </ul>
        <ul>
            <c:choose>
                <c:when test="${empty sessionScope.sMember }">
                    <li><a href="/member/join">회원가입</a></li>
                    <li><a href="/member/login">로그인</a></li>
                </c:when>
                <c:when test="${not empty sessionScope.sMember }">
                    <li><a href="/member/update">회원수정</a></li>
                    <li><a href="/member/logout">로그아웃(${sessionScope.sMember.id })</a></li>
                </c:when>
            </c:choose>
        </ul>
    </div>
</nav>

<hr>