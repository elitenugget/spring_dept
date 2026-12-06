# 부서 등록 기능

| 단계 | HTTP | 경로 | Controller | View |
|---|---|---|---|---|
| 입력 | GET | `/DeptInsert` | `deptInsert()` | `dept/dept_insert` |
| 저장 | POST | `/DeptInsert` | `deptInsert(DeptDTO, Model)` | `dept/dept_insert_view` |

## 처리 흐름

```text
Controller → Service.insert(deptDTO) → DAO.insert(deptDTO)
→ MyBatis min.spring.dept.insert → Oracle DEPT
```

## SQL

```sql
INSERT INTO DEPT (DEPTNO, DNAME, LOC)
VALUES (#{deptno}, #{dname}, #{loc})
```

## 확인 결과

- 입력 화면과 POST 처리 HTTP 200
- 임시 데이터 등록 1행

