package vn.edu.eaut.lab7.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.edu.eaut.lab7.model.Product;
import vn.edu.eaut.lab7.repository.ProductRepository;

import java.io.IOException;

@WebServlet("/admin/product")
public class ProductController extends HttpServlet {
    private ProductRepository repository = new ProductRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("product", new Product());
                req.setAttribute("action", "new");
                req.getRequestDispatcher("/views/product/form.jsp").forward(req, resp);
                break;
            case "edit":
                String maSP = req.getParameter("maSanPham");
                Product product = repository.findById(maSP);
                if (product != null) {
                    req.setAttribute("product", product);
                    req.setAttribute("action", "edit");
                    req.getRequestDispatcher("/views/product/form.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect("product?action=list");
                }
                break;
            case "delete":
                repository.deleteById(req.getParameter("maSanPham"));
                resp.sendRedirect("product?action=list");
                break;
            case "search":
                String keyword = req.getParameter("keyword");
                req.setAttribute("products", repository.search(keyword));
                req.getRequestDispatcher("/views/product/list.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("products", repository.findAll());
                req.getRequestDispatcher("/views/product/list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("save".equals(action)) {
            double gia = Double.parseDouble(req.getParameter("gia"));
            int soLuong = Integer.parseInt(req.getParameter("soLuong"));

            // Validation
            String error = null;
            if (gia <= 0) {
                error = "Giá sản phẩm phải lớn hơn 0!";
            } else if (soLuong < 0) {
                error = "Số lượng sản phẩm phải lớn hơn hoặc bằng 0!";
            }

            if (error != null) {
                req.setAttribute("error", error);
                Product product = new Product();
                product.setMaSanPham(req.getParameter("maSanPham"));
                product.setTenSanPham(req.getParameter("tenSanPham"));
                product.setMoTa(req.getParameter("moTa"));
                product.setGia(gia);
                product.setSoLuong(soLuong);
                req.setAttribute("product", product);
                req.setAttribute("action", "edit");
                req.getRequestDispatcher("/views/product/form.jsp").forward(req, resp);
                return;
            }

            Product product = new Product(
                    req.getParameter("maSanPham"),
                    req.getParameter("tenSanPham"),
                    req.getParameter("moTa"),
                    gia,
                    soLuong
            );
            repository.save(product);
        }
        resp.sendRedirect("product?action=list");
    }
}