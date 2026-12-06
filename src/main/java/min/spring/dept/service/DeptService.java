package min.spring.dept.service;

import min.spring.dept.dto.DeptDTO;

import java.util.List;

public interface DeptService {

    public List<DeptDTO> selectAll();

    public DeptDTO selectDetail(int deptno);

    public void insert(DeptDTO deptDTO);

    public void update(DeptDTO deptDTO);

    public void delete(int deptno);
}
