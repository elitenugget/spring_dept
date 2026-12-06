package min.spring.dept.dao;

import lombok.RequiredArgsConstructor;
import min.spring.dept.dto.DeptDTO;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@RequiredArgsConstructor
public class DeptDAOImp implements DeptDAO {

    private final SqlSessionTemplate sqlSessionTemplate;

    @Override
    public List<DeptDTO> selectAll() {
        return sqlSessionTemplate.selectList("min.spring.dept.selectAll");
    }

    @Override
    public DeptDTO selectDetail(int deptno) {
        return sqlSessionTemplate.selectOne(
                "min.spring.dept.selectDetail",
                deptno
        );
    }

    @Override
    public void insert(DeptDTO deptDTO) {
        sqlSessionTemplate.insert(
                "min.spring.dept.insert",
                deptDTO
        );
    }

    @Override
    public void update(DeptDTO deptDTO) {
        sqlSessionTemplate.update(
                "min.spring.dept.update",
                deptDTO
        );
    }

    @Override
    public void delete(int deptno) {
        sqlSessionTemplate.delete(
                "min.spring.dept.delete",
                deptno
        );
    }
}
