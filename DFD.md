# 부서 관리 시스템 DFD

## 레벨 0: 컨텍스트 다이어그램

```mermaid
flowchart LR
    user[사용자]
    system((부서 관리 시스템))
    database[(Oracle Database 26ai Free)]
    user -->|부서 조회·등록·수정·삭제 요청| system
    system -->|처리 결과 및 화면| user
    system -->|SQL 실행| database
    database -->|부서 데이터 및 처리 결과| system
```

## 레벨 1: 애플리케이션 데이터 흐름

```mermaid
flowchart LR
    user[사용자] -->|HTTP 요청| controller[DeptController]
    controller --> service[DeptService / DeptServiceImp]
    service --> dao[DeptDAO / DeptDAOImp]
    dao --> mybatis[MyBatis config.xml / mapper.xml]
    mybatis --> database[(Oracle DEPT)]
    database --> mybatis --> dao --> service --> controller
    controller -->|Model 및 View 이름| views[JSP Views]
    views -->|HTML 응답| user
```

## 설정 흐름

```mermaid
flowchart LR
    webxml[web.xml] --> root[root-context.xml]
    webxml --> servlet[appServlet/servlet-context.xml]
    root --> jdbc[jdbc.properties]
    root --> config[config.xml]
    config --> mapper[mapper.xml]
    servlet --> controller[DeptController]
    servlet --> views[WEB-INF/views/dept]
```
