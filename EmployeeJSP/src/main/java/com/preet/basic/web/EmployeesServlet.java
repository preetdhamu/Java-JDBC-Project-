package com.preet.basic.web;

import com.preet.basic.dao.EmployeeDao;
import com.preet.basic.dao.EmployeeDaoImpl;
import com.preet.basic.model.Employee;
import com.preet.basic.model.Response;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/employee/*")
public class EmployeesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDao employeeDao;

    public void init() {
        employeeDao = new EmployeeDaoImpl();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();

        try {
            if (action == null) {
                listEmployee(request, response);
                return;
            }

            switch (action) {
                case "/new":
                    showNewForm(request, response);
                    break;
                case "/insert":
                    insertEmployee(request, response);
                    break;
                case "/delete":
                    deleteEmployee(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateEmployee(request, response);
                    break;
                case "/search":
                    searchEmployee(request, response);
                    break;
                case "/list":
                default:
                    listEmployee(request, response);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void searchEmployee(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String keyword = request.getParameter("keyword");
        Response<List<Employee>> listEmployee = employeeDao.searchAllRecord(keyword);

        if (listEmployee.isSuccess()) {
            request.setAttribute("listEmployee", listEmployee.getData());
        } else {
            request.setAttribute("errorMessage", listEmployee.getError());
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher("/employee-list.jsp");
        dispatcher.forward(request, response);
    }

    private void listEmployee(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Response<List<Employee>> listEmployee = employeeDao.showAllRecords();
        if (listEmployee.isSuccess()) {
            request.setAttribute("listEmployee", listEmployee.getData());
        } else {
            request.setAttribute("errorMessage", listEmployee.getError());
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher("/employee-list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/employee-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int empId = Integer.parseInt(request.getParameter("empId"));
        Response<Employee> existingEmployee = employeeDao.searchRecord(empId);

        if (existingEmployee.isSuccess()) {
            request.setAttribute("employee", existingEmployee.getData());
        } else {
            request.setAttribute("errorMessage", existingEmployee.getError());
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher("/employee-form.jsp");
        dispatcher.forward(request, response);
    }

    private void insertEmployee(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        Integer empId = Integer.parseInt(request.getParameter("empId"));
        String empName = request.getParameter("empName");
        double empSal = Double.parseDouble(request.getParameter("empSal"));

        Employee newEmployee = new Employee();
        newEmployee.setEmpName(empName);
        newEmployee.setEmpNo(empId);
        newEmployee.setEmpSal(empSal);
        Response<Employee> res = employeeDao.addRecord(newEmployee);

        if (res.isSuccess()) {
            request.setAttribute("successMessage", "Employee added successfully!");
            listEmployee(request, response);
        } else {
            request.setAttribute("errorMessage", res.getError());
            request.setAttribute("errorMessage", res.getError());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
        
    }

    private void updateEmployee(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        Integer empId = Integer.parseInt(request.getParameter("empId"));
        String empName = request.getParameter("empName");
        Double empSal = Double.parseDouble(request.getParameter("empSal"));

        Employee updatedEmployee = new Employee();
        updatedEmployee.setEmpName(empName);
        updatedEmployee.setEmpNo(empId);
        updatedEmployee .setEmpSal(empSal);
       
        Response<Employee> res = employeeDao.updateRecord(updatedEmployee);

        if (res.isSuccess()) {
            request.setAttribute("successMessage", "Employee updated successfully!");
        } else {
            request.setAttribute("errorMessage", res.getError());
        }
        listEmployee(request, response);
    }

    private void deleteEmployee(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        int empId = Integer.parseInt(request.getParameter("empId"));
        Response<Integer> res = employeeDao.deleteRecord(empId);

        if (res.isSuccess()) {
            request.setAttribute("successMessage", "Employee deleted successfully!");
        } else {
            request.setAttribute("errorMessage", res.getError());
        }
        listEmployee(request, response);
    }
}
