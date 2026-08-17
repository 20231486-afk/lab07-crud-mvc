package vn.edu.eaut.lab7.model;

public class SinhVien {
    private String maSV;
    private String hoTen;
    private String email;
    private String soDienThoai;
    private String diaChi;
    private String maLop;

    public SinhVien() {}

    public SinhVien(String maSV, String hoTen, String email, String soDienThoai, String diaChi, String maLop) {
        this.maSV = maSV;
        this.hoTen = hoTen;
        this.email = email;
        this.soDienThoai = soDienThoai;
        this.diaChi = diaChi;
        this.maLop = maLop;
    }

    // Getters and Setters
    public String getMaSV() { return maSV; }
    public void setMaSV(String maSV) { this.maSV = maSV; }
    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getSoDienThoai() { return soDienThoai; }
    public void setSoDienThoai(String soDienThoai) { this.soDienThoai = soDienThoai; }
    public String getDiaChi() { return diaChi; }
    public void setDiaChi(String diaChi) { this.diaChi = diaChi; }
    public String getMaLop() { return maLop; }
    public void setMaLop(String maLop) { this.maLop = maLop; }
}