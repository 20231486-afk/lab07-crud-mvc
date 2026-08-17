package vn.edu.eaut.lab7.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.edu.eaut.lab7.model.Book;
import vn.edu.eaut.lab7.repository.BookRepository;

import java.io.IOException;

@WebServlet("/admin/book")
public class BookController extends HttpServlet {
    private BookRepository repository = new BookRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("book", new Book());
                req.setAttribute("action", "new");
                req.getRequestDispatcher("/views/book/form.jsp").forward(req, resp);
                break;
            case "edit":
                String maSach = req.getParameter("maSach");
                Book book = repository.findById(maSach);
                if (book != null) {
                    req.setAttribute("book", book);
                    req.setAttribute("action", "edit");
                    req.getRequestDispatcher("/views/book/form.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect("book?action=list");
                }
                break;
            case "delete":
                repository.deleteById(req.getParameter("maSach"));
                resp.sendRedirect("book?action=list");
                break;
            case "search":
                String keyword = req.getParameter("keyword");
                req.setAttribute("books", repository.search(keyword));
                req.getRequestDispatcher("/views/book/list.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("books", repository.findAll());
                req.getRequestDispatcher("/views/book/list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("save".equals(action)) {
            Book book = new Book(
                    req.getParameter("maSach"),
                    req.getParameter("tenSach"),
                    req.getParameter("tacGia"),
                    req.getParameter("nhaXuatBan"),
                    Integer.parseInt(req.getParameter("namXuatBan"))
            );
            repository.save(book);
        }
        resp.sendRedirect("book?action=list");
    }
}