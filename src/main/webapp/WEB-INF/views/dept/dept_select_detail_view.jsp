<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 상세</title>
</head>
<body>
<h1>부서 상세</h1>

<c:choose>
    <c:when test="${empty dept}">
        <p>조회된 부서가 없습니다.</p>
    </c:when>
    <c:otherwise>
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
    </c:otherwise>
</c:choose>

<p><a href="<c:url value='/DeptSelect'/>">부서 목록으로 돌아가기</a></p>
</body>
</html>
