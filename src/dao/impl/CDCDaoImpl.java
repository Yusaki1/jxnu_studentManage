package dao.impl;

import dao.CDCDao;
import domain.CDC;
import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import utils.JDBCUtils;

import java.util.List;
import java.util.ArrayList;
import java.util.Map;
import java.util.Set;

public class CDCDaoImpl implements CDCDao {
    private JdbcTemplate template = new JdbcTemplate(JDBCUtils.getDataSource());

    @Override
    public List<CDC> findAllCollege() {
        try {
            String sql = "select distinct college from college_department_class";
            List<CDC> cdcs = template.query(sql, new BeanPropertyRowMapper<CDC>(CDC.class));
            return cdcs;
        } catch (DataAccessException e) {
            e.printStackTrace();
            return  null;
        }
    }

    @Override
    public List<CDC> findAllDepartment() {
        try {
            String sql = "select distinct department from college_department_class";
            List<CDC> cdcs = template.query(sql, new BeanPropertyRowMapper<CDC>(CDC.class));
            return cdcs;
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public List<CDC> findAllClass() {
        try {
            String sql = "select distinct cclass from college_department_class";
            List<CDC> cdcs = template.query(sql, new BeanPropertyRowMapper<CDC>(CDC.class));
            return cdcs;
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public List<CDC> findAll() {
        try {
            String sql = "select * from college_department_class";
            List<CDC> cdcs = template.query(sql, new BeanPropertyRowMapper<CDC>(CDC.class));
            return cdcs;
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public List<CDC> findByCollege(String college) {
        try {
            String sql = "select * from college_department_class where college = ?";
            List<CDC> cdcs = template.query(sql, new BeanPropertyRowMapper<CDC>(CDC.class), college);
            return cdcs;
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public List<CDC> findByCondition(Map<String, String[]> condition) {
        try {
            String sql = "select * from college_department_class where 1=1";
            StringBuilder sb = new StringBuilder(sql);
            Set<String> keySet = condition.keySet();
            List<Object> params = new ArrayList<Object>();
            for (String key : keySet) {
                if("college".equals(key) || "department".equals(key)){
                    String value = condition.get(key)[0];
                    if (value != null && !"".equals(value)) {
                        sb.append(" and "+key+" like ? ");
                        params.add("%"+value+"%");
                    }
                }
            }
            return template.query(sb.toString(), new BeanPropertyRowMapper<CDC>(CDC.class), params.toArray());
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public List<String> findDepartmentsByCollege(String college) {
        try {
            String sql = "select distinct department from college_department_class where college = ?";
            return template.queryForList(sql, String.class, college);
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public List<String> findClassesByCollegeAndDepartment(String college, String department) {
        try {
            String sql = "select distinct cclass from college_department_class where college = ? and department = ?";
            return template.queryForList(sql, String.class, college, department);
        } catch (DataAccessException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public void add(CDC cdc) {
        try {
            String sql = "insert into college_department_class values(?,?,?)";
            template.update(sql, cdc.getCollege(), cdc.getDepartment(), cdc.getCclass());
        } catch (DataAccessException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void delete(CDC cdc) {
        try {
            String sql = "delete from college_department_class where college=? and department=? and cclass=?";
            template.update(sql, cdc.getCollege(), cdc.getDepartment(), cdc.getCclass());
        } catch (DataAccessException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void update(CDC oldCDC, CDC newCDC) {
        try {
            String sql = "update college_department_class set college=?, department=?, cclass=? where college=? and department=? and cclass=?";
            template.update(sql, newCDC.getCollege(), newCDC.getDepartment(), newCDC.getCclass(), oldCDC.getCollege(), oldCDC.getDepartment(), oldCDC.getCclass());
        } catch (DataAccessException e) {
            e.printStackTrace();
        }
    }
}
