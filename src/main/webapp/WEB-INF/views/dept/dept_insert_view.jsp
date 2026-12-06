<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 등록 결과</title>
</head>
<body>
<h1>부서 등록 완료</h1>

<table border="1">
    <tbody>
    <tr>
        <th>부서 번호</th>
        <td><c:out value="${dept.deptno}"/></td>
    </tr>
    <tr>
        <th>부서명</th>
        <td><c:out value="${dept.dname}"/></td>
    </tr>
    <tr>
        <th>지역</th>
        <td><c:out value="${dept.loc}"/></td>
    </tr>
    </tbody>
</table>

<p>
    <a href="<c:url value='/DeptSelect'/>">부서 목록</a>
    <a href="<c:url value='/DeptInsert'/>">추가 등록</a>
</p>
</body>
</html>
