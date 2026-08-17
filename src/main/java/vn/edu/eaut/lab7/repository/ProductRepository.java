package vn.edu.eaut.lab7.repository;

import vn.edu.eaut.lab7.model.Product;
import java.util.ArrayList;
import java.util.List;

public class ProductRepository {
    private static List<Product> products = new ArrayList<>();

    static {
        products.add(new Product("P001", "Laptop", "High performance laptop", 1500.0, 10));
        products.add(new Product("P002", "Mouse", "Wireless mouse", 25.0, 50));
        products.add(new Product("P003", "Keyboard", "Mechanical keyboard", 80.0, 30));
    }

    public List<Product> findAll() {
        return new ArrayList<>(products);
    }

    public Product findById(String maSanPham) {
        return products.stream()
                .filter(p -> p.getMaSanPham().equals(maSanPham))
                .findFirst()
                .orElse(null);
    }

    public void save(Product product) {
        Product existing = findById(product.getMaSanPham());
        if (existing != null) {
            existing.setTenSanPham(product.getTenSanPham());
            existing.setMoTa(product.getMoTa());
            existing.setGia(product.getGia());
            existing.setSoLuong(product.getSoLuong());
        } else {
            products.add(product);
        }
    }

    public void deleteById(String maSanPham) {
        products.removeIf(p -> p.getMaSanPham().equals(maSanPham));
    }

    public List<Product> search(String keyword) {
        return products.stream()
                .filter(p -> p.getTenSanPham().toLowerCase().contains(keyword.toLowerCase()) ||
                        p.getMoTa().toLowerCase().contains(keyword.toLowerCase()))
                .collect(ArrayList::new, ArrayList::add, ArrayList::addAll);
    }
}