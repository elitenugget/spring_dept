# 부서 관리 클래스 구조

## 클래스 목록

| 계층 | 클래스 | 역할 |
|---|---|---|
| DTO | `DeptDTO` | `deptno`, `dname`, `loc` 전달 |
| DAO | `DeptDAO` | 데이터 접근 메서드 선언 |
| DAO | `DeptDAOImp` | `SqlSessionTemplate`으로 MyBatis 실행 |
| Service | `DeptService` | 서비스 메서드 선언 |
| Service | `DeptServiceImp` | DAO 호출 및 서비스 구현 |
| Controller | `DeptController` | HTTP 요청, Model, JSP View 연결 |

## DAO와 Service 메서드

```java
List<DeptDTO> selectAll();
DeptDTO selectDetail(int deptno);
void insert(DeptDTO deptDTO);
void update(DeptDTO deptDTO);
void delete(int deptno);
```

## Controller 매핑

| HTTP | 경로 | 메서드 | View |
|---|---|---|---|
| GET | `/DeptSelect` | `deptSelect(Model)` | `dept/dept_select_view` |
| GET | `/DeptSelectDetail` | `deptSelectDetail(int, Model)` | `dept/dept_select_detail_view` |
| GET | `/DeptInsert` | `deptInsert()` | `dept/dept_insert` |
| POST | `/DeptInsert` | `deptInsert(DeptDTO, Model)` | `dept/dept_insert_view` |
| GET | `/DeptUpdate` | `deptUpdate(Model, DeptDTO)` | `dept/dept_update` |
| POST | `/DeptUpdate` | `deptUpdate(DeptDTO)` | `dept/dept_update_view` |
| GET | `/DeptDelete` | `deptDelete()` | `dept/dept_delete` |
| POST | `/DeptDelete` | `deptDelete(DeptDTO)` | `dept/dept_delete_view` |

## MyBatis 연결

- Mapper namespace: `min.spring.dept`
- SQL ID: `selectAll`, `selectDetail`, `insert`, `update`, `delete`
- DAO 고유 주소: `min.spring.dept.{SQL ID}`

## 의존 관계

```text
DeptController
→ DeptService
→ DeptServiceImp
→ DeptDAO
→ DeptDAOImp
→ SqlSessionTemplate
→ mapper.xml
→ Oracle DEPT
```

## 확인 상태

- Maven WAR 빌드 성공
- 전체조회·상세조회·등록·수정·삭제 실제 요청 성공
- CRUD 검사에 사용한 임시 데이터 삭제 완료

