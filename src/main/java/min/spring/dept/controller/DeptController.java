package min.spring.dept.controller;

import lombok.RequiredArgsConstructor;
import min.spring.dept.dto.DeptDTO;
import min.spring.dept.service.DeptService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequiredArgsConstructor
public class DeptController {

    private final DeptService deptService;

    @GetMapping("/DeptSelect")
    public String deptSelect(Model model) {
        model.addAttribute("deptList", deptService.selectAll());
        return "dept/dept_select_view";
    }

    @GetMapping("/DeptSelectDetail")
    public String deptSelectDetail(@RequestParam("deptno") int deptno, Model model) {
        model.addAttribute("dept", deptService.selectDetail(deptno));
        return "dept/dept_select_detail_view";
    }

    @GetMapping("/DeptInsert")
    public String deptInsert() {
        return "dept/dept_insert";
    }


    @PostMapping("/DeptInsert")
    public String deptInsert(DeptDTO deptDTO, Model model) {
        deptService.insert(deptDTO);
        model.addAttribute("dept", deptDTO);
        return "dept/dept_insert_view";
    }

    @GetMapping("/DeptUpdate")
    public String deptUpdate(Model model, DeptDTO deptDTO) {
        model.addAttribute("dept", deptService.selectDetail(deptDTO.getDeptno()));
        return "dept/dept_update";
    }

    @PostMapping("/DeptUpdate")
    public String deptUpdate(DeptDTO deptDTO) {
        deptService.update(deptDTO);
        return "dept/dept_update_view";
    }

    @GetMapping("/DeptDelete")
    public String deptDelete() {
        return "dept/dept_delete";
    }

    @PostMapping("/DeptDelete")
    public String deptDelete(DeptDTO deptDTO) {
        deptService.delete(deptDTO.getDeptno());
        return "dept/dept_delete_view";
    }
}
