package vn.edu.eaut.lab7.repository;

import vn.edu.eaut.lab7.model.SinhVien;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

public class SinhVienRepository {
    private static List<SinhVien> danhSachSV = new ArrayList<>();
    private static AtomicInteger idCounter = new AtomicInteger(1);

    static {
        // Dữ liệu mẫu
        danhSachSV.add(new SinhVien("SV001", "Nguyễn Văn A", "a@email.com", "0912345678", "Hà Nội", "CNTT01"));
        danhSachSV.add(new SinhVien("SV002", "Trần Thị B", "b@email.com", "0987654321", "Hồ Chí Minh", "CNTT02"));
        danhSachSV.add(new SinhVien("SV003", "Lê Văn C", "c@email.com", "0978123456", "Đà Nẵng", "CNTT01"));
    }

    public List<SinhVien> findAll() {
        return new ArrayList<>(danhSachSV);
    }

    public SinhVien findById(String maSV) {
        return danhSachSV.stream()
                .filter(sv -> sv.getMaSV().equals(maSV))
                .findFirst()
                .orElse(null);
    }

    public void save(SinhVien sinhVien) {
        SinhVien existing = findById(sinhVien.getMaSV());
        if (existing != null) {
            existing.setHoTen(sinhVien.getHoTen());
            existing.setEmail(sinhVien.getEmail());
            existing.setSoDienThoai(sinhVien.getSoDienThoai());
            existing.setDiaChi(sinhVien.getDiaChi());
            existing.setMaLop(sinhVien.getMaLop());
        } else {
            danhSachSV.add(sinhVien);
        }
    }

    public void deleteById(String maSV) {
        danhSachSV.removeIf(sv -> sv.getMaSV().equals(maSV));
    }

    public List<SinhVien> search(String keyword) {
        return danhSachSV.stream()
                .filter(sv -> sv.getHoTen().toLowerCase().contains(keyword.toLowerCase()) ||
                        sv.getMaSV().toLowerCase().contains(keyword.toLowerCase()))
                .collect(ArrayList::new, ArrayList::add, ArrayList::addAll);
    }

    public List<SinhVien> findPaginated(int page, int size) {
        int start = (page - 1) * size;
        int end = Math.min(start + size, danhSachSV.size());
        if (start >= danhSachSV.size()) {
            return new ArrayList<>();
        }
        return new ArrayList<>(danhSachSV.subList(start, end));
    }

    public int count() {
        return danhSachSV.size();
    }
}