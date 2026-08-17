package vn.edu.eaut.lab7.model;

public class DiemSinhVien {
    private String maSV;
    private String hoTen;
    private double diemChuyenCan;
    private double diemGiuaKy;
    private double diemCuoiKy;
    private double diemTongKet;
    private String xepLoai;

    public DiemSinhVien() {}

    public DiemSinhVien(String maSV, String hoTen, double diemChuyenCan, double diemGiuaKy, double diemCuoiKy) {
        this.maSV = maSV;
        this.hoTen = hoTen;
        this.diemChuyenCan = diemChuyenCan;
        this.diemGiuaKy = diemGiuaKy;
        this.diemCuoiKy = diemCuoiKy;
        this.tinhDiemTongKet();
    }

    public void tinhDiemTongKet() {
        this.diemTongKet = (diemChuyenCan * 0.1) + (diemGiuaKy * 0.3) + (diemCuoiKy * 0.6);
        this.xepLoai = xepLoai(this.diemTongKet);
    }

    private String xepLoai(double diem) {
        if (diem >= 8.5) return "A";
        else if (diem >= 7.0) return "B";
        else if (diem >= 5.5) return "C";
        else if (diem >= 4.0) return "D";
        else return "F";
    }

    // Getters and Setters
    public String getMaSV() { return maSV; }
    public void setMaSV(String maSV) { this.maSV = maSV; }
    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    public double getDiemChuyenCan() { return diemChuyenCan; }
    public void setDiemChuyenCan(double diemChuyenCan) { this.diemChuyenCan = diemChuyenCan; }
    public double getDiemGiuaKy() { return diemGiuaKy; }
    public void setDiemGiuaKy(double diemGiuaKy) { this.diemGiuaKy = diemGiuaKy; }
    public double getDiemCuoiKy() { return diemCuoiKy; }
    public void setDiemCuoiKy(double diemCuoiKy) { this.diemCuoiKy = diemCuoiKy; }
    public double getDiemTongKet() { return diemTongKet; }
    public String getXepLoai() { return xepLoai; }
}