package service;


import domain.Admin;
import domain.CDC;

import java.util.List;

/**
 * 学院专业班级的业务接口
 */
public interface CDCService {
    List<CDC> findAllCollege();

    List<CDC> findAllDepartment();

    List<CDC> findAllClass();

    List<CDC> findAll();

    List<CDC> findByCollege(String college);

    List<CDC> findByCondition(java.util.Map<String, String[]> condition);

    List<String> findDepartmentsByCollege(String college);

    List<String> findClassesByCollegeAndDepartment(String college, String department);

    void addCDC(CDC cdc);

    void deleteCDC(CDC cdc);

    void updateCDC(CDC oldCDC, CDC newCDC);
}
