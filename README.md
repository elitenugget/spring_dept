# spring_dept

Spring Boot를 사용하지 않고 구성한 **Spring MVC 기반 부서 관리 웹 애플리케이션**입니다.  
Oracle Database의 `DEPT` 테이블을 대상으로 부서 조회·등록·수정·삭제 기능을 제공하며, Maven으로 WAR 파일을 빌드해 Apache Tomcat에 배포합니다.

## 주요 기능

| 기능 | HTTP 메서드 | 요청 경로 | 설명 |
| --- | --- | --- | --- |
| 부서 전체 조회 | `GET` | `/DeptSelect` | 부서 목록을 부서 번호순으로 조회합니다. |
| 부서 상세 조회 | `GET` | `/DeptSelectDetail?deptno={번호}` | 지정한 부서의 상세 정보를 조회합니다. |
| 부서 등록 화면 | `GET` | `/DeptInsert` | 부서 등록 폼을 표시합니다. |
| 부서 등록 | `POST` | `/DeptInsert` | 새 부서를 등록합니다. |
| 부서 수정 화면 | `GET` | `/DeptUpdate?deptno={번호}` | 기존 정보를 조회해 수정 폼에 표시합니다. |
| 부서 수정 | `POST` | `/DeptUpdate` | 부서명과 지역을 수정합니다. |
| 부서 삭제 화면 | `GET` | `/DeptDelete` | 삭제할 부서 번호 입력 폼을 표시합니다. |
| 부서 삭제 | `POST` | `/DeptDelete` | 지정한 부서를 삭제합니다. |

## 기술 스택

- Java 21
- Spring Framework 7.0.9 / Spring MVC
- MyBatis 3.5.19 / MyBatis-Spring 4.0.0
- HikariCP 7.1.0
- Oracle JDBC (`ojdbc17` 23.26.3.0.0)
- JSP / JSTL
- Jakarta Servlet 6.1
- Apache Tomcat 11
- Apache Maven / WAR 패키징
- Lombok / Log4j 2 / SLF4J

라이브러리의 정확한 버전과 범위는 [`pom.xml`](pom.xml)을 기준으로 합니다.

## 프로젝트 구조

```text
src/main
├─ java/min/spring/dept
│  ├─ controller   # HTTP 요청 처리 및 JSP 연결
│  ├─ service      # 비즈니스 로직
│  ├─ dao          # MyBatis를 통한 데이터 접근
│  └─ dto          # 부서 데이터 객체
├─ resources
│  ├─ configuration/config.xml  # MyBatis 공통 설정
│  ├─ mapper/mapper.xml          # DEPT CRUD SQL
│  └─ log4j2.xml                 # 로깅 설정
└─ webapp
   ├─ index.jsp                  # 메인 화면
   └─ WEB-INF
      ├─ spring                  # Root/MVC 컨테이너 설정
      ├─ views/dept              # 기능별 JSP 화면
      └─ web.xml                 # DispatcherServlet 및 필터 설정
```

요청은 `Controller → Service → DAO → MyBatis → Oracle Database` 순서로 처리되고, 결과는 JSP 뷰로 렌더링됩니다.

## 실행 전 준비

다음 항목이 필요합니다.

1. JDK 21
2. Maven 3.9 이상
3. Apache Tomcat 11
4. Oracle Database 및 접속 계정

Oracle 계정에 아래와 같은 `DEPT` 테이블을 준비합니다.

```sql
CREATE TABLE DEPT (
    DEPTNO NUMBER(2) PRIMARY KEY,
    DNAME  VARCHAR2(14),
    LOC    VARCHAR2(13)
);

INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (40, 'OPERATIONS', 'BOSTON');
COMMIT;
```

## 데이터베이스 연결 설정

데이터베이스 연결 정보는 `src/main/resources/db-local.properties`에서 관리합니다. 최초 실행 시 공개 예제 파일을 복사합니다.

```shell
copy src\main\resources\db-local.properties.example src\main\resources\db-local.properties
```

복사한 `db-local.properties`에 로컬 Oracle 환경에 맞는 값을 입력합니다.

```properties
DB_URL=jdbc:oracle:thin:@localhost:1521/{SERVICE_NAME}
DB_USERNAME={DB_USERNAME}
DB_PASSWORD={DB_PASSWORD}
```

`root-context.xml`은 이 파일의 `DB_URL`, `DB_USERNAME`, `DB_PASSWORD` 값을 불러옵니다. 실제 접속정보가 포함된 `db-local.properties`는 `.gitignore`에 등록되어 있으므로 Git에 커밋하지 않고, `db-local.properties.example`만 커밋합니다.

## 빌드 및 실행

프로젝트 루트에서 다음 명령을 실행합니다.

```shell
mvn clean package
```

빌드가 완료되면 다음 WAR 파일이 생성됩니다.

```text
target/spring-1.0-SNAPSHOT.war
```

생성된 WAR 파일을 Tomcat의 `webapps` 디렉터리에 복사하고 Tomcat을 시작합니다. 기본 파일명을 유지했다면 아래 주소로 접속할 수 있습니다.

```text
http://localhost:8080/spring-1.0-SNAPSHOT/
```

WAR 파일을 `spring_dept.war`로 변경해 배포하면 컨텍스트 경로는 `/spring_dept`가 됩니다. IDE에서 Tomcat을 실행하는 경우에는 서버 설정에 지정한 Application context를 기준으로 접속합니다.

## Git 제외 설정

이 저장소의 [`.gitignore`](.gitignore)는 다음 개발 환경을 기준으로 구성되어 있습니다.

```text
Java, Maven, IntelliJ, Eclipse, VisualStudioCode, Windows, macOS
```

Spring Framework와 Oracle은 별도의 gitignore 생성 키워드가 필요하지 않습니다. Spring 관련 IDE 캐시와 로그는 기존 Java·Maven·IDE 규칙으로 제외하고, Oracle은 데이터베이스 자체가 아니라 로컬 접속정보와 Wallet 같은 민감 파일만 직접 제외합니다.

```gitignore
# Spring Tool Suite 및 로그
.springBeans
.sts4-cache/
*.log
logs/

# Oracle 로컬 접속정보
db.properties
db-local.properties
oracle.properties
.env
.env.*

# Oracle Wallet 및 네트워크 설정
wallet/
*.sso
*.p12
*.jks
tnsnames.ora
sqlnet.ora
```

`src/`, `pom.xml`, `.mvn/`, Spring XML 설정 파일 및 MyBatis 매퍼는 애플리케이션을 빌드하는 데 필요하므로 Git에 포함합니다. 반면 실제 비밀번호가 들어 있는 로컬 설정이나 Wallet 파일은 커밋하지 않습니다.

## 개발 시 유의사항

- Spring Boot 전용 설정과 기능을 사용하지 않습니다.
- Tomcat 11에 맞춰 `javax.*` 대신 `jakarta.*` API를 사용합니다.
- JSP 파일은 직접 노출되지 않도록 `WEB-INF/views` 아래에 배치합니다.
- SQL 문은 [`mapper.xml`](src/main/resources/mapper/mapper.xml)에서 관리합니다.
- Maven 의존성과 플러그인을 변경할 때는 Tomcat/Jakarta 호환성을 함께 확인합니다.

## 상세 문서

### 기능 문서

- [프로젝트 전체 통합 문서](SPRING_DEPT_COMPLETE_GUIDE.md)
- [부서 CRUD 통합 문서](DEPT_CRUD_INTEGRATED.md)
- [부서 전체 조회](DEPT_SELECT_ALL.md)
- [부서 상세 조회](DEPT_SELECT_DETAIL.md)
- [부서 등록](DEPT_INSERT.md)
- [부서 수정](DEPT_UPDATE.md)
- [부서 삭제](DEPT_DELETE.md)

### 설계 및 구조 문서

- [패키지 구조](PACKAGE_STRUCTURE.md)
- [클래스 구조](CLASS_STRUCTURE.md)
- [데이터 흐름도](DFD.md)
- [설정 연결](CONFIG_CONNECTION.md)
