# 부서 관리 CRUD 통합 문서

이 문서는 부서 전체조회, 상세조회, 등록, 수정, 삭제 기능 문서를 하나로 통합한 문서입니다.

## 1. 전체 구조

```text
사용자
→ index.jsp
→ DeptController
→ DeptService
→ DeptServiceImp
→ DeptDAO
→ DeptDAOImp
→ SqlSessionTemplate
→ mapper.xml
→ Oracle DEPT
```

## 2. 공통 데이터

`DeptDTO`는 다음 필드를 전달합니다.

| 필드 | 타입 | 의미 |
|---|---|---|
| `deptno` | `int` | 부서번호 |
| `dname` | `String` | 부서명 |
| `loc` | `String` | 지역 |

DAO와 Service의 공통 메서드는 다음과 같습니다.

```java
List<DeptDTO> selectAll();
DeptDTO selectDetail(int deptno);
void insert(DeptDTO deptDTO);
void update(DeptDTO deptDTO);
void delete(int deptno);
```

## 3. Controller와 View 매핑

| 기능 | HTTP | 요청 경로 | Controller 메서드 | 반환 View |
|---|---|---|---|---|
| 전체조회 | GET | `/DeptSelect` | `deptSelect(Model)` | `dept/dept_select_view` |
| 상세조회 | GET | `/DeptSelectDetail` | `deptSelectDetail(int, Model)` | `dept/dept_select_detail_view` |
| 등록 화면 | GET | `/DeptInsert` | `deptInsert()` | `dept/dept_insert` |
| 등록 처리 | POST | `/DeptInsert` | `deptInsert(DeptDTO, Model)` | `dept/dept_insert_view` |
| 수정 화면 | GET | `/DeptUpdate` | `deptUpdate(Model, DeptDTO)` | `dept/dept_update` |
| 수정 처리 | POST | `/DeptUpdate` | `deptUpdate(DeptDTO)` | `dept/dept_update_view` |
| 삭제 화면 | GET | `/DeptDelete` | `deptDelete()` | `dept/dept_delete` |
| 삭제 처리 | POST | `/DeptDelete` | `deptDelete(DeptDTO)` | `dept/dept_delete_view` |

수정과 삭제 기능의 GET/POST 메서드는 매개변수 구성이 다른 오버로딩 메서드입니다.

## 4. 전체조회

### 요청

```text
GET /DeptSelect
```

### 처리 흐름

```text
DeptController.deptSelect()
→ DeptService.selectAll()
→ DeptServiceImp.selectAll()
→ DeptDAO.selectAll()
→ DeptDAOImp.selectAll()
→ min.spring.dept.selectAll
```

### SQL

```sql
SELECT DEPTNO, DNAME, LOC
FROM DEPT
ORDER BY DEPTNO
```

조회 결과는 `deptList` 속성으로 `dept_select_view.jsp`에 전달됩니다.

## 5. 상세조회

### 요청

```text
GET /DeptSelectDetail?deptno=10
```

### 처리 흐름

```text
DeptController.deptSelectDetail()
→ DeptService.selectDetail(deptno)
→ DeptServiceImp.selectDetail(deptno)
→ DeptDAO.selectDetail(deptno)
→ DeptDAOImp.selectDetail(deptno)
→ min.spring.dept.selectDetail
```

### SQL

```sql
SELECT DEPTNO, DNAME, LOC
FROM DEPT
WHERE DEPTNO = #{deptno}
```

조회 결과는 `dept` 속성으로 `dept_select_detail_view.jsp`에 전달됩니다.

## 6. 등록

### 요청

```text
GET  /DeptInsert
POST /DeptInsert
```

### 처리 흐름

```text
DeptController.deptInsert(deptDTO)
→ DeptService.insert(deptDTO)
→ DeptServiceImp.insert(deptDTO)
→ DeptDAO.insert(deptDTO)
→ DeptDAOImp.insert(deptDTO)
→ min.spring.dept.insert
```

### SQL

```sql
INSERT INTO DEPT (DEPTNO, DNAME, LOC)
VALUES (#{deptno}, #{dname}, #{loc})
```

## 7. 수정

### 요청

```text
GET  /DeptUpdate?deptno=10
POST /DeptUpdate
```

GET에서 기존 부서를 조회해 수정 폼에 표시하고, POST에서 변경된 `DeptDTO`를 저장합니다.

### 처리 흐름

```text
DeptController.deptUpdate(deptDTO)
→ DeptService.update(deptDTO)
→ DeptServiceImp.update(deptDTO)
→ DeptDAO.update(deptDTO)
→ DeptDAOImp.update(deptDTO)
→ min.spring.dept.update
```

### SQL

```sql
UPDATE DEPT
SET DNAME = #{dname},
    LOC = #{loc}
WHERE DEPTNO = #{deptno}
```

## 8. 삭제

### 요청

```text
GET  /DeptDelete
POST /DeptDelete
```

GET은 부서번호 입력 화면을 표시하고, POST는 전달된 `deptno`로 삭제합니다.

### 처리 흐름

```text
DeptController.deptDelete(deptDTO)
→ DeptService.delete(deptno)
→ DeptServiceImp.delete(deptno)
→ DeptDAO.delete(deptno)
→ DeptDAOImp.delete(deptno)
→ min.spring.dept.delete
```

### SQL

```sql
DELETE FROM DEPT
WHERE DEPTNO = #{deptno}
```

## 9. MyBatis SQL 고유 주소

Mapper namespace는 `min.spring.dept`입니다.

| 기능 | SQL ID | DAO에서 사용하는 주소 |
|---|---|---|
| 전체조회 | `selectAll` | `min.spring.dept.selectAll` |
| 상세조회 | `selectDetail` | `min.spring.dept.selectDetail` |
| 등록 | `insert` | `min.spring.dept.insert` |
| 수정 | `update` | `min.spring.dept.update` |
| 삭제 | `delete` | `min.spring.dept.delete` |

## 10. 실제 검사 결과

| 검사 항목 | 결과 |
|---|---|
| Maven WAR 빌드 | 성공 |
| 시작 화면 | 정상 |
| 전체조회 | 정상 |
| 상세조회 | 정상 |
| 등록 | 1행 처리 확인 |
| 수정 | 1행 처리 및 변경값 재조회 확인 |
| 삭제 | 1행 처리 및 삭제 후 0건 확인 |
| 테스트 데이터 정리 | 완료 |

기능 검사에서는 임시 부서번호 99를 등록하고 수정한 뒤 삭제했습니다. 기존 부서 데이터는 변경하지 않았습니다.

## 11. 개별 기능 문서

- [부서 전체조회](DEPT_SELECT_ALL.md)
- [부서 상세조회](DEPT_SELECT_DETAIL.md)
- [부서 등록](DEPT_INSERT.md)
- [부서 수정](DEPT_UPDATE.md)
- [부서 삭제](DEPT_DELETE.md)

