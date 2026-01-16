<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Lab 5 - Homepage</title>
</head>
<body style="font-family: Arial;">

<h1>Welcome to Lab 5</h1>
<h3>Chọn chức năng:</h3>

<ul>
    <li><a href="<c:url value='/save'/>">Bài 1 - Form Staff (BeanUtils)</a></li>
    <li><a href="<c:url value='/SendMailServlet'/>">Bài 2 - Gửi Email</a></li>
    <li><a href="<c:url value='/LoginServlet'/>">Bài 3 - Login Remember Me (Cookie + Session)</a></li>
</ul>

</body>
</html>
