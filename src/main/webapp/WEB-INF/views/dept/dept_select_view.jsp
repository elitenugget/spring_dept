<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 목록</title>
</head>
<body>
<h1>부서 목록</h1>

<table border="1">
    <thead>
    <tr>
        <th>부서 번호</th>
        <th>부서명</th>
        <th>지역</th>
    </tr>
    </thead>
    <tbody>
    <c:choose>
        <c:when test="${empty deptList}">
            <tr>
                <td colspan="3">조회된 부서가 없습니다.</td>
            </tr>
        </c:when>
        <c:otherwise>
            <c:forEach var="dept" items="${deptList}">
                <tr>
                    <td>
                        <c:url var="detailUrl" value="/DeptSelectDetail">
                            <c:param name="deptno" value="${dept.deptno}"/>
                        </c:url>
                        <a href="${detailUrl}"><c:out value="${dept.deptno}"/></a>
                    </td>
                    <td><c:out value="${dept.dname}"/></td>
                    <td><c:out value="${dept.loc}"/></td>
                </tr>
            </c:forEach>
        </c:otherwise>
    </c:choose>
    </tbody>
</table>
</body>
</html>
