# 부서 상세조회 기능

- 요청: `GET /DeptSelectDetail?deptno={부서번호}`
- Controller: `deptSelectDetail(int deptno, Model model)`
- Model: `dept`
- View: `dept/dept_select_detail_view`

## 처리 흐름

```text
Controller → Service.selectDetail(deptno) → DAO.selectDetail(deptno)
→ MyBatis min.spring.dept.selectDetail → Oracle DEPT
```

## SQL

```sql
SELECT DEPTNO, DNAME, LOC FROM DEPT WHERE DEPTNO = #{deptno}
```

## 확인 결과

- `deptno=10` 요청 HTTP 200
- `ACCOUNTING / NEW YORK` 출력

