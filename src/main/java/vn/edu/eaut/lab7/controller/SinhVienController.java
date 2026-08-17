package vn.edu.eaut.lab7.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.edu.eaut.lab7.model.SinhVien;
import vn.edu.eaut.lab7.repository.SinhVienRepository;

import java.io.IOException;

@WebServlet("/sinhvien")
public class SinhVienController extends HttpServlet {
    private SinhVienRepository repository = new SinhVienRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                showForm(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            case "delete":
                deleteSinhVien(req, resp);
                break;
            case "detail":
                showDetail(req, resp);
                break;
            default:
                listSinhVien(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("save".equals(action)) {
            saveSinhVien(req, resp);
        }
    }

    private void listSinhVien(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String pageStr = req.getParameter("page");
        int page = (pageStr != null && !pageStr.isEmpty()) ? Integer.parseInt(pageStr) : 1;
        int size = 5;

        String keyword = req.getParameter("keyword");
        if (keyword != null && !keyword.isEmpty()) {
            req.setAttribute("sinhViens", repository.search(keyword));
        } else {
            req.setAttribute("sinhViens", repository.findPaginated(page, size));
            req.setAttribute("totalPages", (int) Math.ceil((double) repository.count() / size));
            req.setAttribute("currentPage", page);
        }
        req.getRequestDispatcher("/views/sinhvien/list.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("sinhVien", new SinhVien());
        req.setAttribute("action", "new");
        req.getRequestDispatcher("/views/sinhvien/form.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String maSV = req.getParameter("maSV");
        SinhVien sv = repository.findById(maSV);
        if (sv != null) {
            req.setAttribute("sinhVien", sv);
            req.setAttribute("action", "edit");
            req.getRequestDispatcher("/views/sinhvien/form.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("sinhvien?action=list");
        }
    }

    private void showDetail(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String maSV = req.getParameter("maSV");
        SinhVien sv = repository.findById(maSV);
        if (sv != null) {
            req.setAttribute("sinhVien", sv);
            req.getRequestDispatcher("/views/sinhvien/detail.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("sinhvien?action=list");
        }
    }

    private void saveSinhVien(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String maSV = req.getParameter("maSV");
        String hoTen = req.getParameter("hoTen");
        String email = req.getParameter("email");
        String soDienThoai = req.getParameter("soDienThoai");
        String diaChi = req.getParameter("diaChi");
        String maLop = req.getParameter("maLop");

        SinhVien sv = new SinhVien(maSV, hoTen, email, soDienThoai, diaChi, maLop);
        repository.save(sv);
        resp.sendRedirect("sinhvien?action=list");
    }

    private void deleteSinhVien(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String maSV = req.getParameter("maSV");
        repository.deleteById(maSV);
        resp.sendRedirect("sinhvien?action=list");
    }
}