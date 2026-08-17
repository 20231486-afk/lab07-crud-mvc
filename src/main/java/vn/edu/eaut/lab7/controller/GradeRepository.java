package vn.edu.eaut.lab7.repository;

import vn.edu.eaut.lab7.model.DiemSinhVien;
import java.util.ArrayList;
import java.util.List;

public class GradeRepository {
    private static List<DiemSinhVien> diemSinhViens = new ArrayList<>();

    static {
        diemSinhViens.add(new DiemSinhVien("SV001", "Nguyễn Văn A", 8.5, 7.0, 9.0));
        diemSinhViens.add(new DiemSinhVien("SV002", "Trần Thị B", 9.0, 8.5, 7.5));
        diemSinhViens.add(new DiemSinhVien("SV003", "Lê Văn C", 6.5, 5.0, 4.5));
    }

    public List<DiemSinhVien> findAll() {
        return new ArrayList<>(diemSinhViens);
    }

    public DiemSinhVien findById(String maSV) {
        return diemSinhViens.stream()
                .filter(d -> d.getMaSV().equals(maSV))
                .findFirst()
                .orElse(null);
    }

    public void save(DiemSinhVien diem) {
        DiemSinhVien existing = findById(diem.getMaSV());
        if (existing != null) {
            existing.setHoTen(diem.getHoTen());
            existing.setDiemChuyenCan(diem.getDiemChuyenCan());
            existing.setDiemGiuaKy(diem.getDiemGiuaKy());
            existing.setDiemCuoiKy(diem.getDiemCuoiKy());
            existing.tinhDiemTongKet();
        } else {
            diemSinhViens.add(diem);
        }
    }

    public void deleteById(String maSV) {
        diemSinhViens.removeIf(d -> d.getMaSV().equals(maSV));
    }
}