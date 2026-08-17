package vn.edu.eaut.lab7.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.edu.eaut.lab7.model.DiemSinhVien;
import vn.edu.eaut.lab7.repository.GradeRepository;

import java.io.IOException;

@WebServlet("/admin/grade")
public class GradeController extends HttpServlet {
    private GradeRepository repository = new GradeRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("diem", new DiemSinhVien());
                req.setAttribute("action", "new");
                req.getRequestDispatcher("/views/grade/form.jsp").forward(req, resp);
                break;
            case "edit":
                String maSV = req.getParameter("maSV");
                DiemSinhVien diem = repository.findById(maSV);
                if (diem != null) {
                    req.setAttribute("diem", diem);
                    req.setAttribute("action", "edit");
                    req.getRequestDispatcher("/views/grade/form.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect("grade?action=list");
                }
                break;
            case "delete":
                repository.deleteById(req.getParameter("maSV"));
                resp.sendRedirect("grade?action=list");
                break;
            default:
                req.setAttribute("diems", repository.findAll());
                req.getRequestDispatcher("/views/grade/list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("save".equals(action)) {
            String maSV = req.getParameter("maSV");
            String hoTen = req.getParameter("hoTen");
            double diemChuyenCan = Double.parseDouble(req.getParameter("diemChuyenCan"));
            double diemGiuaKy = Double.parseDouble(req.getParameter("diemGiuaKy"));
            double diemCuoiKy = Double.parseDouble(req.getParameter("diemCuoiKy"));

            // Validation: điểm từ 0-10
            String error = null;
            if (diemChuyenCan < 0 || diemChuyenCan > 10) {
                error = "Điểm chuyên cần phải từ 0 đến 10!";
            } else if (diemGiuaKy < 0 || diemGiuaKy > 10) {
                error = "Điểm giữa kỳ phải từ 0 đến 10!";
            } else if (diemCuoiKy < 0 || diemCuoiKy > 10) {
                error = "Điểm cuối kỳ phải từ 0 đến 10!";
            }

            if (error != null) {
                req.setAttribute("error", error);
                DiemSinhVien diem = new DiemSinhVien(maSV, hoTen, diemChuyenCan, diemGiuaKy, diemCuoiKy);
                req.setAttribute("diem", diem);
                req.setAttribute("action", "edit");
                req.getRequestDispatcher("/views/grade/form.jsp").forward(req, resp);
                return;
            }

            DiemSinhVien diem = new DiemSinhVien(maSV, hoTen, diemChuyenCan, diemGiuaKy, diemCuoiKy);
            repository.save(diem);
        }
        resp.sendRedirect("grade?action=list");
    }
}