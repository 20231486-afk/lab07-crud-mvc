package vn.edu.eaut.lab7.repository;

import vn.edu.eaut.lab7.model.LopHoc;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class LopHocRepository {
    private static List<LopHoc> lopHocs = new ArrayList<>();

    static {
        lopHocs.add(new LopHoc("CNTT01", "Công nghệ thông tin K1", "ThS. Nguyễn Văn X", 40));
        lopHocs.add(new LopHoc("CNTT02", "Công nghệ thông tin K2", "ThS. Trần Thị Y", 35));
        lopHocs.add(new LopHoc("QTKD01", "Quản trị kinh doanh K1", "TS. Lê Văn Z", 45));
    }

    public List<LopHoc> findAll() {
        return new ArrayList<>(lopHocs);
    }

    public LopHoc findById(String maLop) {
        return lopHocs.stream()
                .filter(l -> l.getMaLop().equals(maLop))
                .findFirst()
                .orElse(null);
    }

    public void save(LopHoc lopHoc) {
        LopHoc existing = findById(lopHoc.getMaLop());
        if (existing != null) {
            existing.setTenLop(lopHoc.getTenLop());
            existing.setCoVanHocTap(lopHoc.getCoVanHocTap());
            existing.setSoLuongSinhVien(lopHoc.getSoLuongSinhVien());
        } else {
            lopHocs.add(lopHoc);
        }
    }

    public void deleteById(String maLop) {
        lopHocs.removeIf(l -> l.getMaLop().equals(maLop));
    }

    public List<LopHoc> search(String keyword) {
        return lopHocs.stream()
                .filter(l -> l.getMaLop().toLowerCase().contains(keyword.toLowerCase()) ||
                        l.getTenLop().toLowerCase().contains(keyword.toLowerCase()))
                .collect(Collectors.toList());
    }
}