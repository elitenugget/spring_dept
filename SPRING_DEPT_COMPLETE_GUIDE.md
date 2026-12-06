# spring_dept 프로젝트 전체 통합 문서

이 문서는 `spring_dept` 프로젝트의 개발환경, Maven 라이브러리, 폴더 구조, Spring MVC 설정, MyBatis 설정, 클래스 구조, CRUD 기능, JSP 연결, SQL, 빌드 및 실제 검사 결과를 하나로 정리한 통합본입니다.

## 1. 프로젝트 개요

- 프로젝트 형식: Spring Boot를 사용하지 않는 Spring MVC 웹 애플리케이션
- 빌드 도구: Apache Maven
- 패키징: WAR
- 데이터베이스: Oracle Database 26ai Free
- 데이터 접근: MyBatis와 MyBatis-Spring
- 배포 서버: Apache Tomcat 11
- 기본 패키지: `min.spring.dept`
- Maven 좌표: `min.test:spring:1.0-SNAPSHOT`

## 2. 개발환경

| 항목 | 현재 기준 |
|---|---|
| JDK | Java 21 |
| Spring Framework | 7.0.9 |
| Spring MVC | 7.0.9 |
| Spring Boot | 사용하지 않음 |
| Tomcat | 11.0.25 |
| Servlet API | Jakarta Servlet 6.1 |
| JSP API | Jakarta JSP 4.0 |
| JSTL | Jakarta JSTL 3.x |
| Oracle | Database 26ai Free |
| MyBatis | 3.5.19 |
| MyBatis-Spring | 4.0.0 |
| Maven Compiler | Java release 21 |
| IDE | IntelliJ IDEA |

## 3. Maven 라이브러리

아래 목록은 현재 `pom.xml`을 기준으로 하며 버전이나 scope를 임의로 변경하지 않습니다.

| 분류 | groupId / artifactId | 버전 | scope | 용도 |
|---|---|---:|---|---|
| MyBatis 연동 | `org.mybatis:mybatis-spring` | 4.0.0 | compile | Spring과 MyBatis 통합, `SqlSessionTemplate` 제공 |
| MyBatis | `org.mybatis:mybatis` | 3.5.19 | compile | SQL Mapper 실행 |
| Spring 트랜잭션 | `org.springframework:spring-tx` | 7.0.9 | compile | 트랜잭션 추상화와 관리 |
| Spring 테스트 | `org.springframework:spring-test` | 7.0.9 | compile | Spring 테스트 지원 |
| Connection Pool | `com.zaxxer:HikariCP` | 7.1.0 | compile | Oracle JDBC 연결 풀 |
| Spring JDBC | `org.springframework:spring-jdbc` | 7.0.9 | compile | DataSource, JdbcTemplate, 트랜잭션 연동 |
| Oracle JDBC | `com.oracle.database.jdbc:ojdbc17` | 23.26.3.0.0 | compile | Oracle JDBC 드라이버 |
| 코드 생성 | `org.projectlombok:lombok` | 1.18.46 | compile | Getter, Setter, ToString, 생성자 코드 생성 |
| Spring Core Container | `org.springframework:spring-context` | 7.0.9 | compile | IoC Container, Bean, 컴포넌트 스캔 |
| Spring MVC | `org.springframework:spring-webmvc` | 7.0.9 | compile | Controller, 요청 매핑, ViewResolver |
| Logging API | `org.slf4j:slf4j-api` | 2.0.20 | compile | 로깅 추상화 |
| Log4j API | `org.apache.logging.log4j:log4j-api` | 2.26.1 | compile | Log4j API |
| Log4j Core | `org.apache.logging.log4j:log4j-core` | 2.26.1 | compile | Log4j 구현체 |
| SLF4J 연결 | `org.apache.logging.log4j:log4j-slf4j2-impl` | 2.26.1 | compile | SLF4J 로그를 Log4j2로 연결 |
| Jakarta DI | `jakarta.inject:jakarta.inject-api` | 2.0.1 | compile | Jakarta 의존성 주입 API |
| Servlet API | `jakarta.servlet:jakarta.servlet-api` | 6.1.0 | provided | Tomcat이 제공하는 Servlet API |
| JSP API | `jakarta.servlet.jsp:jakarta.servlet.jsp-api` | 4.0.0 | provided | Tomcat이 제공하는 JSP API |
| JSTL API | `jakarta.servlet.jsp.jstl:jakarta.servlet.jsp.jstl-api` | 3.0.2 | compile | JSP 표준 태그 API |
| JSTL 구현 | `org.glassfish.web:jakarta.servlet.jsp.jstl` | 3.0.1 | compile | JSTL 구현체 |
| 테스트 | `org.junit.jupiter:junit-jupiter` | 6.0.3 | test | JUnit 5 테스트 |

### Maven 플러그인

| 플러그인 | 버전 | 역할 |
|---|---:|---|
| `maven-compiler-plugin` | 3.15.0 | Java 21 컴파일 |
| `maven-surefire-plugin` | 3.6.0 | 단위 테스트 실행 |
| `maven-war-plugin` | 3.5.1 | WAR 파일 생성 |

## 4. 프로젝트 구조

```text
spring_dept/
├── pom.xml
├── README.md
├── SPRING_DEPT_COMPLETE_GUIDE.md
├── DEPT_CRUD_INTEGRATED.md
├── DEPT_SELECT_ALL.md
├── DEPT_SELECT_DETAIL.md
├── DEPT_INSERT.md
├── DEPT_UPDATE.md
├── DEPT_DELETE.md
└── src/
    ├── main/
    │   ├── java/min/spring/dept/
    │   │   ├── controller/DeptController.java
    │   │   ├── service/DeptService.java
    │   │   ├── service/DeptServiceImp.java
    │   │   ├── dao/DeptDAO.java
    │   │   ├── dao/DeptDAOImp.java
    │   │   └── dto/DeptDTO.java
    │   ├── resources/
    │   │   ├── configuration/config.xml
    │   │   ├── mapper/mapper.xml
    │   │   └── log4j2.xml
    │   └── webapp/
    │       ├── index.jsp
    │       └── WEB-INF/
    │           ├── web.xml
    │           ├── spring/
    │           │   ├── root-context.xml
    │           │   └── appServlet/servlet-context.xml
    │           └── views/dept/
    │               ├── dept_select_view.jsp
    │               ├── dept_select_detail_view.jsp
    │               ├── dept_insert.jsp
    │               ├── dept_insert_view.jsp
    │               ├── dept_update.jsp
    │               ├── dept_update_view.jsp
    │               ├── dept_delete.jsp
    │               └── dept_delete_view.jsp
    └── test/java/
```

## 5. 애플리케이션 계층

```text
Browser
→ index.jsp
→ DispatcherServlet
→ DeptController
→ DeptService
→ DeptServiceImp
→ DeptDAO
→ DeptDAOImp
→ SqlSessionTemplate
→ mapper.xml
→ Oracle DEPT
```

| 계층 | 역할 |
|---|---|
| Controller | 요청 파라미터 수신, Service 호출, Model과 View 선택 |
| Service | 부서 업무 기능 선언 |
| ServiceImp | Service 구현과 DAO 호출 |
| DAO | 데이터 접근 기능 선언 |
| DAOImp | `SqlSessionTemplate`을 이용한 MyBatis 실행 |
| DTO | `deptno`, `dname`, `loc` 계층 간 전달 |
| Mapper | Oracle SQL 정의 |
| JSP | 입력 폼 및 결과 HTML 출력 |

## 6. Spring 설정 연결

```text
pom.xml
→ web.xml
  ├→ root-context.xml
  │   ├→ HikariDataSource
  │   ├→ DataSourceTransactionManager
  │   ├→ SqlSessionFactoryBean
  │   └→ SqlSessionTemplate
  └→ appServlet/servlet-context.xml
      ├→ annotation-driven
      ├→ component-scan
      └→ InternalResourceViewResolver
```

### web.xml

- Root Context: `/WEB-INF/spring/root-context.xml`
- DispatcherServlet 이름: `appServlet`
- Servlet Context: `/WEB-INF/spring/appServlet/servlet-context.xml`
- URL 패턴: `/`
- 문자 인코딩: UTF-8

### root-context.xml

- Oracle Driver: `oracle.jdbc.OracleDriver`
- JDBC URL: `jdbc:oracle:thin:@localhost:1521/freepdb1`
- Connection Pool: `HikariDataSource`
- MyBatis 설정: `classpath:/configuration/config.xml`
- Mapper 위치: `classpath:/mapper/mapper.xml`
- MyBatis 실행 객체: `SqlSessionTemplate`
- 트랜잭션 관리자 Bean은 존재하지만 `tx:annotation-driven`은 현재 주석 상태

데이터베이스 계정 정보가 XML에 직접 들어 있으므로 외부 공유 시 자격 증명을 제거하거나 별도 설정 파일로 분리해야 합니다.

### servlet-context.xml

- Spring MVC 어노테이션 처리 활성화
- Controller 검색 패키지: `min.spring.dept.controller`
- JSP prefix: `/WEB-INF/views/`
- JSP suffix: `.jsp`
- 정적 리소스: `/resources/**`

Controller 컴포넌트 스캔 설정이 두 번 선언되어 있으므로 기능에는 문제가 없지만 중복 상태입니다.

## 7. MyBatis 설정

### config.xml

- 로그 구현: `STDOUT_LOGGING`
- DTO 별칭: `DeptDTO` → `min.spring.dept.dto.DeptDTO`

### mapper.xml

- namespace: `min.spring.dept`
- SQL ID: `selectAll`, `selectDetail`, `insert`, `update`, `delete`

| 기능 | MyBatis 고유 주소 |
|---|---|
| 전체조회 | `min.spring.dept.selectAll` |
| 상세조회 | `min.spring.dept.selectDetail` |
| 등록 | `min.spring.dept.insert` |
| 수정 | `min.spring.dept.update` |
| 삭제 | `min.spring.dept.delete` |

## 8. Java 클래스

### DeptDTO

```java
private int deptno;
private String dname;
private String loc;
```

Lombok의 `@Getter`, `@Setter`, `@ToString`을 사용합니다.

### DeptDAO와 DeptService

```java
List<DeptDTO> selectAll();
DeptDTO selectDetail(int deptno);
void insert(DeptDTO deptDTO);
void update(DeptDTO deptDTO);
void delete(int deptno);
```

### 의존성 주입

- `DeptController`는 `DeptService` 인터페이스에 의존
- 실제 주입 구현체는 `DeptServiceImp`
- `DeptServiceImp`는 `DeptDAO` 인터페이스에 의존
- 실제 DAO 구현체는 `DeptDAOImp`
- `DeptDAOImp`는 `SqlSessionTemplate`에 의존

## 9. Controller 매핑

| 기능 | HTTP | 경로 | 메서드 | View |
|---|---|---|---|---|
| 전체조회 | GET | `/DeptSelect` | `deptSelect(Model)` | `dept/dept_select_view` |
| 상세조회 | GET | `/DeptSelectDetail` | `deptSelectDetail(int, Model)` | `dept/dept_select_detail_view` |
| 등록 화면 | GET | `/DeptInsert` | `deptInsert()` | `dept/dept_insert` |
| 등록 처리 | POST | `/DeptInsert` | `deptInsert(DeptDTO, Model)` | `dept/dept_insert_view` |
| 수정 화면 | GET | `/DeptUpdate` | `deptUpdate(Model, DeptDTO)` | `dept/dept_update` |
| 수정 처리 | POST | `/DeptUpdate` | `deptUpdate(DeptDTO)` | `dept/dept_update_view` |
| 삭제 화면 | GET | `/DeptDelete` | `deptDelete()` | `dept/dept_delete` |
| 삭제 처리 | POST | `/DeptDelete` | `deptDelete(DeptDTO)` | `dept/dept_delete_view` |

수정과 삭제의 GET/POST 메서드는 매개변수 구성이 서로 다른 오버로딩 메서드입니다.

## 10. CRUD SQL

### 전체조회

```sql
SELECT DEPTNO, DNAME, LOC
FROM DEPT
ORDER BY DEPTNO
```

### 상세조회

```sql
SELECT DEPTNO, DNAME, LOC
FROM DEPT
WHERE DEPTNO = #{deptno}
```

### 등록

```sql
INSERT INTO DEPT (DEPTNO, DNAME, LOC)
VALUES (#{deptno}, #{dname}, #{loc})
```

### 수정

```sql
UPDATE DEPT
SET DNAME = #{dname},
    LOC = #{loc}
WHERE DEPTNO = #{deptno}
```

### 삭제

```sql
DELETE FROM DEPT
WHERE DEPTNO = #{deptno}
```

## 11. JSP 화면

| JSP | 역할 |
|---|---|
| `index.jsp` | 전체조회, 등록, 수정, 삭제 기능으로 이동 |
| `dept_select_view.jsp` | 전체 부서 목록 출력 및 상세조회 연결 |
| `dept_select_detail_view.jsp` | 단일 부서 상세 출력 |
| `dept_insert.jsp` | 부서 등록 입력 폼 |
| `dept_insert_view.jsp` | 등록 결과 출력 |
| `dept_update.jsp` | 기존 정보가 입력된 수정 폼 |
| `dept_update_view.jsp` | 수정 완료 메시지 출력 |
| `dept_delete.jsp` | 삭제할 부서번호 입력 폼 |
| `dept_delete_view.jsp` | 삭제 완료 메시지 출력 |

JSP JSTL URI는 Jakarta 규격인 `jakarta.tags.core`를 사용합니다.

## 12. 기능별 흐름

### 전체조회

```text
GET /DeptSelect
→ selectAll()
→ deptList
→ dept_select_view.jsp
```

### 상세조회

```text
GET /DeptSelectDetail?deptno=10
→ selectDetail(10)
→ dept
→ dept_select_detail_view.jsp
```

### 등록

```text
GET /DeptInsert
→ 등록 폼
→ POST /DeptInsert
→ insert(deptDTO)
→ 등록 결과
```

### 수정

```text
GET /DeptUpdate?deptno=10
→ 기존 정보 조회 및 수정 폼
→ POST /DeptUpdate
→ update(deptDTO)
→ 수정 완료
```

### 삭제

```text
GET /DeptDelete
→ 부서번호 입력 폼
→ POST /DeptDelete
→ delete(deptno)
→ 삭제 완료
```

## 13. 빌드 및 배포

### 빌드

```shell
mvn clean package
```

생성 WAR:

```text
target/spring-1.0-SNAPSHOT.war
```

Tomcat에 배포한 테스트 Context Path는 `/spring_dept`입니다.

예시 URL:

```text
http://localhost:8088/spring_dept/
http://localhost:8088/spring_dept/DeptSelect
http://localhost:8088/spring_dept/DeptSelectDetail?deptno=10
http://localhost:8088/spring_dept/DeptInsert
http://localhost:8088/spring_dept/DeptUpdate?deptno=10
http://localhost:8088/spring_dept/DeptDelete
```

## 14. 실제 검사 결과

| 검사 | 결과 |
|---|---|
| Maven WAR 빌드 | 성공 |
| Spring Root Context 초기화 | 성공 |
| DispatcherServlet 초기화 | 성공 |
| Oracle 연결 | 성공 |
| MyBatis Mapper 실행 | 성공 |
| 전체조회 | HTTP 200, 기본 부서 4건 |
| 상세조회 | HTTP 200, 10번 부서 확인 |
| 등록 | 임시 데이터 1행 등록 확인 |
| 수정 | 임시 데이터 1행 수정 및 재조회 확인 |
| 삭제 | 임시 데이터 1행 삭제 및 재조회 0건 확인 |
| 테스트 데이터 정리 | 완료 |

CRUD 검사에 사용한 임시 부서번호 99는 검사 종료 전에 삭제했으며 기존 부서 데이터는 유지했습니다.

## 15. 현재 주의사항

- JSP의 `required` 이외에 서버 측 Bean Validation은 구현되어 있지 않습니다.
- 중복 부서번호, 존재하지 않는 수정·삭제 대상, 문자열 길이에 대한 업무 검증이 없습니다.
- `tx:annotation-driven`이 주석 상태여서 어노테이션 기반 트랜잭션은 활성화되어 있지 않습니다.
- `servlet-context.xml`의 Controller component-scan이 중복 선언되어 있습니다.
- Spring MVC XML namespace 사용 시 Tomcat 로그에 Java Config 사용을 권장하는 deprecation 경고가 출력되지만 현재 기능 실행에는 문제가 없었습니다.
- 데이터베이스 접속 정보가 `root-context.xml`에 직접 작성되어 있습니다.
- 자동화된 테스트 클래스는 아직 없습니다.

## 16. 관련 문서

- [CRUD 기능 통합 문서](DEPT_CRUD_INTEGRATED.md)
- [전체조회](DEPT_SELECT_ALL.md)
- [상세조회](DEPT_SELECT_DETAIL.md)
- [등록](DEPT_INSERT.md)
- [수정](DEPT_UPDATE.md)
- [삭제](DEPT_DELETE.md)
- [패키지 구조](PACKAGE_STRUCTURE.md)
- [클래스 구조](CLASS_STRUCTURE.md)
- [DFD](DFD.md)
- [설정 연결](CONFIG_CONNECTION.md)

