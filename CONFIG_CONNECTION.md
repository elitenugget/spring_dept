# Spring 설정 연결 점검

## 점검 범위

```text
pom.xml
  ↓
web.xml
  ├── root-context.xml
  └── appServlet/servlet-context.xml
```

컴포넌트 검색 설정의 중복 여부는 이번 점검 대상에서 제외했습니다.

## 점검 결과

| 점검 항목 | 현재 설정 | 결과 |
|---|---|---|
| Java 버전 | Java 21 | 정상 |
| 패키징 | WAR | 정상 |
| Spring Framework | 7.0.9 | 정상 |
| Servlet API | Jakarta Servlet 6.1 | 정상 |
| Root Context 경로 | `/WEB-INF/spring/root-context.xml` | 정상 |
| DispatcherServlet Context 경로 | `/WEB-INF/spring/appServlet/servlet-context.xml` | 정상 |
| DispatcherServlet URL | `/` | 정상 |
| Controller 검색 패키지 | `min.spring.dept.controller` | 정상 |
| Java 기본 패키지 | `min.spring.dept` | 정상 |
| MyBatis 설정 경로 | `classpath:/configuration/config.xml` | 정상 |
| MyBatis Mapper 경로 | `classpath:/mapper/mapper.xml` | 정상 |
| DTO 별칭 | `min.spring.dept.dto.DeptDTO` | 정상 |
| Mapper namespace | `min.spring.dept` | 정상 |
| JSP View 경로 | `/WEB-INF/views/` + `.jsp` | 정상 |

## 연결 구조

```mermaid
flowchart TD
    pom[pom.xml] --> web[web.xml]
    web --> root[root-context.xml]
    web --> servlet[appServlet/servlet-context.xml]
    root --> dataSource[HikariDataSource]
    root --> transaction[DataSourceTransactionManager]
    root --> factory[SqlSessionFactoryBean]
    factory --> config[configuration/config.xml]
    factory --> mapper[mapper/mapper.xml]
    root --> template[SqlSessionTemplate]
    servlet --> controller[min.spring.dept.controller]
    servlet --> views[WEB-INF/views/*.jsp]
```

## 실제 패키지

```text
min.spring.dept.controller
min.spring.dept.service
min.spring.dept.dao
min.spring.dept.dto
```

## 참고 사항

- `tx:annotation-driven`은 현재 주석 상태입니다. Java 코드에서 `@Transactional`을 사용하기 전에는 활성화가 필요하지 않습니다.
- `/resources/**` 정적 리소스 매핑은 존재하지만 실제 `webapp/resources` 디렉터리는 아직 없습니다. 정적 리소스를 사용할 때 생성하면 됩니다.
- Java 클래스, Controller 매핑, CRUD JSP가 구현된 상태입니다.
- Mapper XML에 `selectAll`, `selectDetail`, `insert`, `update`, `delete` SQL이 구현되어 있습니다.
- 전체조회·상세조회·등록·수정·삭제 실제 요청을 확인했습니다.
- 이 점검에서는 기존 라이브러리와 XML 설정을 수정하거나 삭제하지 않았습니다.
