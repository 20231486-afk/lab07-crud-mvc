package vn.edu.eaut.lab7.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import vn.edu.eaut.lab7.model.CartItem;
import vn.edu.eaut.lab7.model.Product;
import vn.edu.eaut.lab7.repository.ProductRepository;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart")
public class CartController extends HttpServlet {
    private ProductRepository productRepository = new ProductRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "view";

        switch (action) {
            case "add":
                addToCart(req, resp);
                break;
            case "update":
                updateCart(req, resp);
                break;
            case "remove":
                removeFromCart(req, resp);
                break;
            case "clear":
                clearCart(req, resp);
                break;
            default:
                viewCart(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }

    private void viewCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        double total = cart.stream().mapToDouble(CartItem::getTotal).sum();
        req.setAttribute("cartItems", cart);
        req.setAttribute("total", total);
        req.getRequestDispatcher("/views/cart/view.jsp").forward(req, resp);
    }

    private void addToCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String maSanPham = req.getParameter("maSanPham");
        Product product = productRepository.findById(maSanPham);

        if (product != null) {
            HttpSession session = req.getSession();
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
                session.setAttribute("cart", cart);
            }

            // Check if product already in cart
            boolean found = false;
            for (CartItem item : cart) {
                if (item.getProduct().getMaSanPham().equals(maSanPham)) {
                    item.setQuantity(item.getQuantity() + 1);
                    found = true;
                    break;
                }
            }

            if (!found) {
                cart.add(new CartItem(product, 1));
            }

            session.setAttribute("cart", cart);
            req.setAttribute("message", "Đã thêm sản phẩm vào giỏ hàng!");
        } else {
            req.setAttribute("error", "Không tìm thấy sản phẩm!");
        }

        viewCart(req, resp);
    }

    private void updateCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String maSanPham = req.getParameter("maSanPham");
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        HttpSession session = req.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {
            for (CartItem item : cart) {
                if (item.getProduct().getMaSanPham().equals(maSanPham)) {
                    if (quantity <= 0) {
                        cart.remove(item);
                    } else {
                        item.setQuantity(quantity);
                    }
                    break;
                }
            }
            session.setAttribute("cart", cart);
        }

        viewCart(req, resp);
    }

    private void removeFromCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String maSanPham = req.getParameter("maSanPham");

        HttpSession session = req.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {
            cart.removeIf(item -> item.getProduct().getMaSanPham().equals(maSanPham));
            session.setAttribute("cart", cart);
        }

        viewCart(req, resp);
    }

    private void clearCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        session.removeAttribute("cart");
        viewCart(req, resp);
    }
}