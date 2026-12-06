package min.spring.dept.service;

import min.spring.dept.dao.DeptDAO;
import min.spring.dept.dto.DeptDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DeptServiceImp implements DeptService {

    private final DeptDAO deptDAO;

    @Autowired
    public DeptServiceImp(@Qualifier("deptDAOImp") DeptDAO deptDAO) {
        this.deptDAO = deptDAO;
    }

    @Override
    public List<DeptDTO> selectAll() {
        return deptDAO.selectAll();
    }

    @Override
    public DeptDTO selectDetail(int deptno) {
        return deptDAO.selectDetail(deptno);
    }

    @Override
    public void insert(DeptDTO deptDTO) {
        deptDAO.insert(deptDTO);
    }

    @Override
    public void update(DeptDTO deptDTO) {
        deptDAO.update(deptDTO);
    }

    @Override
    public void delete(int deptno) {
        deptDAO.delete(deptno);
    }
}
