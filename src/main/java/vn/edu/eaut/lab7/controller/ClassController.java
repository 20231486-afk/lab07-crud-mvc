package vn.edu.eaut.lab7.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.edu.eaut.lab7.model.LopHoc;
import vn.edu.eaut.lab7.repository.LopHocRepository;

import java.io.IOException;

@WebServlet("/admin/class")
public class ClassController extends HttpServlet {
    private LopHocRepository repository = new LopHocRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("lopHoc", new LopHoc());
                req.setAttribute("action", "new");
                req.getRequestDispatcher("/views/class/form.jsp").forward(req, resp);
                break;
            case "edit":
                String maLop = req.getParameter("maLop");
                LopHoc lopHoc = repository.findById(maLop);
                if (lopHoc != null) {
                    req.setAttribute("lopHoc", lopHoc);
                    req.setAttribute("action", "edit");
                    req.getRequestDispatcher("/views/class/form.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect("class?action=list");
                }
                break;
            case "delete":
                repository.deleteById(req.getParameter("maLop"));
                resp.sendRedirect("class?action=list");
                break;
            case "search":
                String keyword = req.getParameter("keyword");
                req.setAttribute("lopHocs", repository.search(keyword));
                req.getRequestDispatcher("/views/class/list.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("lopHocs", repository.findAll());
                req.getRequestDispatcher("/views/class/list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("save".equals(action)) {
            LopHoc lopHoc = new LopHoc(
                    req.getParameter("maLop"),
                    req.getParameter("tenLop"),
                    req.getParameter("coVanHocTap"),
                    Integer.parseInt(req.getParameter("soLuongSinhVien"))
            );
            repository.save(lopHoc);
        }
        resp.sendRedirect("class?action=list");
    }
}