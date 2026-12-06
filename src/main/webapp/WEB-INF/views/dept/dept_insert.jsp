<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 등록</title>
</head>
<body>
<h1>부서 등록</h1>

<form action="<c:url value='/DeptInsert'/>" method="post">
    <p>
        <label for="deptno">부서 번호</label>
        <input type="number" id="deptno" name="deptno" required>
    </p>
    <p>
        <label for="dname">부서명</label>
        <input type="text" id="dname" name="dname" required>
    </p>
    <p>
        <label for="loc">지역</label>
        <input type="text" id="loc" name="loc" required>
    </p>
    <button type="submit">등록</button>
</form>

<p><a href="<c:url value='/DeptSelect'/>">부서 목록</a></p>
</body>
</html>
