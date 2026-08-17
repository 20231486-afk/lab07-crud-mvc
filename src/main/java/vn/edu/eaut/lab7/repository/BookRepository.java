package vn.edu.eaut.lab7.repository;

import vn.edu.eaut.lab7.model.Book;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class BookRepository {
    private static List<Book> books = new ArrayList<>();

    static {
        books.add(new Book("B001", "Java Programming", "John Doe", "Tech Publisher", 2020));
        books.add(new Book("B002", "Spring Framework", "Jane Smith", "Code Press", 2021));
        books.add(new Book("B003", "Web Development", "Bob Johnson", "Web Books", 2019));
    }

    public List<Book> findAll() {
        return new ArrayList<>(books);
    }

    public Book findById(String maSach) {
        return books.stream()
                .filter(b -> b.getMaSach().equals(maSach))
                .findFirst()
                .orElse(null);
    }

    public void save(Book book) {
        Book existing = findById(book.getMaSach());
        if (existing != null) {
            existing.setTenSach(book.getTenSach());
            existing.setTacGia(book.getTacGia());
            existing.setNhaXuatBan(book.getNhaXuatBan());
            existing.setNamXuatBan(book.getNamXuatBan());
        } else {
            books.add(book);
        }
    }

    public void deleteById(String maSach) {
        books.removeIf(b -> b.getMaSach().equals(maSach));
    }

    public List<Book> search(String keyword) {
        return books.stream()
                .filter(b -> b.getTenSach().toLowerCase().contains(keyword.toLowerCase()) ||
                        b.getTacGia().toLowerCase().contains(keyword.toLowerCase()))
                .collect(Collectors.toList());
    }
}