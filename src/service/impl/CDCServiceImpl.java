package service.impl;

import dao.CDCDao;
import dao.impl.CDCDaoImpl;
import domain.CDC;
import service.CDCService;

import java.util.List;

public class CDCServiceImpl implements CDCService {
    private CDCDao dao = new CDCDaoImpl();

    @Override
    public List<CDC> findAllCollege() {
        return dao.findAllCollege();
    }

    @Override
    public List<CDC> findAllDepartment() {
        return dao.findAllDepartment();
    }

    @Override
    public List<CDC> findAllClass() {
        return dao.findAllClass();
    }

    @Override
    public List<CDC> findAll() {
        return dao.findAll();
    }

    @Override
    public List<CDC> findByCollege(String college) {
        return dao.findByCollege(college);
    }

    @Override
    public List<CDC> findByCondition(java.util.Map<String, String[]> condition) {
        return dao.findByCondition(condition);
    }

    @Override
    public List<String> findDepartmentsByCollege(String college) {
        return dao.findDepartmentsByCollege(college);
    }

    @Override
    public List<String> findClassesByCollegeAndDepartment(String college, String department) {
        return dao.findClassesByCollegeAndDepartment(college, department);
    }

    @Override
    public void addCDC(CDC cdc) {
        dao.add(cdc);
    }

    @Override
    public void deleteCDC(CDC cdc) {
        dao.delete(cdc);
    }

    @Override
    public void updateCDC(CDC oldCDC, CDC newCDC) {
        dao.update(oldCDC, newCDC);
    }
}
