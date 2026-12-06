# 부서 전체조회 기능

- 요청: `GET /DeptSelect`
- Controller: `deptSelect(Model model)`
- Model: `deptList`
- View: `dept/dept_select_view`

## 처리 흐름

```text
Controller → Service.selectAll() → DAO.selectAll()
→ MyBatis min.spring.dept.selectAll → Oracle DEPT
```

## SQL

```sql
SELECT DEPTNO, DNAME, LOC FROM DEPT ORDER BY DEPTNO
```

## 확인 결과

- HTTP 200
- Oracle 기본 부서 4건 출력
- 부서번호에서 상세조회 화면으로 이동

