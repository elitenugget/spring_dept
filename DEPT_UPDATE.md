# 부서 수정 기능

| 단계 | HTTP | 경로 | Controller | View |
|---|---|---|---|---|
| 입력 | GET | `/DeptUpdate?deptno={부서번호}` | `deptUpdate(Model, DeptDTO)` | `dept/dept_update` |
| 수정 | POST | `/DeptUpdate` | `deptUpdate(DeptDTO)` | `dept/dept_update_view` |

GET과 POST는 오버로딩 메서드입니다.

## 처리 흐름

```text
Controller → Service.update(deptDTO) → DAO.update(deptDTO)
→ MyBatis min.spring.dept.update → Oracle DEPT
```

## SQL

```sql
UPDATE DEPT SET DNAME = #{dname}, LOC = #{loc}
WHERE DEPTNO = #{deptno}
```

## 확인 결과

- 수정 화면과 POST 처리 HTTP 200
- 임시 데이터 수정 1행 및 변경값 재조회

