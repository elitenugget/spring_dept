<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>부서 수정</title>
</head>
<body>
<h1>부서 수정</h1>

<c:choose>
    <c:when test="${empty dept}">
        <p>수정할 부서를 찾을 수 없습니다.</p>
    </c:when>
    <c:otherwise>
        <form action="<c:url value='/DeptUpdate'/>" method="post">
            <p>
                <label for="deptno">부서 번호</label>
                <input type="number" id="deptno" name="deptno"
                       value="<c:out value='${dept.deptno}'/>" readonly>
            </p>
            <p>
                <label for="dname">부서명</label>
                <input type="text" id="dname" name="dname"
                       value="<c:out value='${dept.dname}'/>" required>
            </p>
            <p>
                <label for="loc">지역</label>
                <input type="text" id="loc" name="loc"
                       value="<c:out value='${dept.loc}'/>" required>
            </p>
            <button type="submit">수정</button>
        </form>
    </c:otherwise>
</c:choose>

<p><a href="<c:url value='/DeptSelect'/>">부서 목록</a></p>
</body>
</html>
