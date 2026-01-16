<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cookie/Session Demo</title>
</head>
<body>

<h1>Cookie/Session Demo 0363.46.46.46</h1>

<!-- Hiển thị lỗi khi sai username/password -->
<c:if test="${not empty param.error}">
    <p style="color:red;">Invalid username or password!</p>
</c:if>

<form action="${pageContext.request.contextPath}/LoginServlet" method="post">

    UserName: <input type="text" name="username"><br>
    Password: <input type="password" name="password"><br>

    <input type="checkbox" name="remember" value="true"> Remember me!<br>

    <input type="submit" value="Login">
    <button type="reset">Reset</button>
</form>

</body>
</html>
