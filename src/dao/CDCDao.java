package dao;

import domain.CDC;

import java.util.List;

public interface CDCDao {
    List<CDC> findAllCollege();

    List<CDC> findAllDepartment();

    List<CDC> findAllClass();

    List<CDC> findAll();

    List<CDC> findByCollege(String college);

    List<CDC> findByCondition(java.util.Map<String, String[]> condition);

    List<String> findDepartmentsByCollege(String college);

    List<String> findClassesByCollegeAndDepartment(String college, String department);

    void add(CDC cdc);

    void delete(CDC cdc);

    void update(CDC oldCDC, CDC newCDC);
}
