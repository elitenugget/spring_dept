# 부서 관리 프로젝트 패키지 구조

이 문서는 현재 구현된 패키지와 파일 구조를 기준으로 작성했습니다.

## Java 패키지 구조

```text
src/main/java/min/spring/dept/
├── controller/
│   └── DeptController.java
├── service/
│   ├── DeptService.java
│   └── DeptServiceImp.java
├── dao/
│   ├── DeptDAO.java
│   └── DeptDAOImp.java
└── dto/
    └── DeptDTO.java
```

## 리소스 구조

```text
src/main/resources/
├── configuration/
│   └── config.xml
├── mapper/
│   └── mapper.xml
└── log4j2.xml
```

## 웹 애플리케이션 구조

```text
src/main/webapp/
├── index.jsp
└── WEB-INF/
    ├── web.xml
    ├── spring/
    │   ├── root-context.xml
    │   └── appServlet/
    │       └── servlet-context.xml
    └── views/
        └── dept/
            ├── dept_select_view.jsp
            ├── dept_select_detail_view.jsp
            ├── dept_insert_view.jsp
            ├── dept_insert.jsp
            ├── dept_update_view.jsp
            ├── dept_update.jsp
            ├── dept_delete_view.jsp
            └── dept_delete.jsp
```

계층 의존 방향은 `Controller → Service → DAO → MyBatis Mapper → Oracle Database`입니다.

## 계층별 패키지 역할

| 패키지 | 역할 |
|---|---|
| `min.spring.dept.controller` | HTTP 요청과 JSP View 연결 |
| `min.spring.dept.service` | 부서 CRUD 서비스 및 트랜잭션 처리 |
| `min.spring.dept.dao` | MyBatis를 통한 데이터 접근 |
| `min.spring.dept.dto` | 계층 사이의 부서 데이터 전달 |

## 현재 구현 상태

- Java 패키지와 클래스: CRUD 구현 완료
- MyBatis namespace: `min.spring.dept`
- Mapper SQL: `selectAll`, `selectDetail`, `insert`, `update`, `delete`
- Spring MVC Controller 및 JSP 연결: 구현 완료
- 부서 CRUD JSP 8개: 구현 완료
- Maven WAR 빌드 및 실제 CRUD 요청: 확인 완료
- 테스트 클래스: 미생성

## 기능 문서

- `DEPT_SELECT_ALL.md`
- `DEPT_SELECT_DETAIL.md`
- `DEPT_INSERT.md`
- `DEPT_UPDATE.md`
- `DEPT_DELETE.md`
