<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 삭제</title>
</head>
<body>
<h1>부서 삭제</h1>

<form action="<c:url value='/DeptDelete'/>" method="post">
    <p>
        <label for="deptno">삭제할 부서 번호</label>
        <input type="number" id="deptno" name="deptno" required>
    </p>
    <button type="submit">삭제</button>
</form>

<p><a href="<c:url value='/DeptSelect'/>">부서 목록</a></p>
</body>
</html>
