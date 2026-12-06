<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 관리</title>
</head>
<body>
<h1>부서 관리</h1>
<ul>
    <li><a href="<c:url value='/DeptSelect'/>">부서 전체조회</a></li>
    <li><a href="<c:url value='/DeptInsert'/>">부서 등록</a></li>
    <li>
        <form action="<c:url value='/DeptUpdate'/>" method="get">
            <label for="updateDeptno">수정할 부서 번호</label>
            <input type="number" id="updateDeptno" name="deptno" required>
            <button type="submit">부서 수정</button>
        </form>
    </li>
    <li><a href="<c:url value='/DeptDelete'/>">부서 삭제</a></li>
</ul>
</body>
</html>
