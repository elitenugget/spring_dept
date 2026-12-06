# 부서 삭제 기능

| 단계 | HTTP | 경로 | Controller | View |
|---|---|---|---|---|
| 입력 | GET | `/DeptDelete` | `deptDelete()` | `dept/dept_delete` |
| 삭제 | POST | `/DeptDelete` | `deptDelete(DeptDTO)` | `dept/dept_delete_view` |

GET과 POST는 오버로딩 메서드입니다.

## 처리 흐름

```text
Controller → Service.delete(deptno) → DAO.delete(deptno)
→ MyBatis min.spring.dept.delete → Oracle DEPT
```

## SQL

```sql
DELETE FROM DEPT WHERE DEPTNO = #{deptno}
```

## 확인 결과

- 삭제 입력 화면과 POST 처리 HTTP 200
- 임시 데이터 삭제 1행 및 삭제 후 조회 0건
- 테스트 데이터 정리 완료

