package com.example.demo.Controller;

import java.util.Locale;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class PageController {

    private static final String REDIRECT_HOME = "redirect:/trangchu";
    private static final String REDIRECT_ADMIN_HOME = "redirect:/admin/trangchu";

    @GetMapping("/")
    public String home() {
        return REDIRECT_HOME;
    }

    @GetMapping("/trangchu")
    public String trangChu() {
        return "forward:/jsp/trangchu_mobile.jsp";
    }

    @GetMapping("/chitietsanpham")
    public String chiTietSanPham() {
        return "forward:/jsp/chitietsanpham.jsp";
    }

    @GetMapping("/dangki")
    public String dangKiTaiKhoan() {
        return "forward:/jsp/dangki.jsp";
    }

    @GetMapping("/dangnhap")
    public String dangNhap() {
        return "forward:/jsp/dangnhap.jsp";
    }

    @GetMapping("/dathang")
    public String datHang() {
        return "forward:/jsp/dathang.jsp";
    }

    @GetMapping("/dathangthanhcong")
    public String datHangThanhCong() {
        return "forward:/jsp/dathangthanhcong.jsp";
    }

    @GetMapping("/donhangdadat")
    public String donHangDaDat() {
        return "forward:/jsp/donhangdadat.jsp";
    }

    @GetMapping("/giohang")
    public String gioHang() {
        return "forward:/jsp/giohang.jsp";
    }

    @GetMapping("/loctheodanhmucsanpham")
    public String locTheoDanhMucSanPham() {
        return "forward:/jsp/loctheodanhmucsanpham.jsp";
    }

    @GetMapping("/taikhoan")
    public String taiKhoan() {
        return "forward:/jsp/taikhoan.jsp";
    }

    @GetMapping("/doimatkhau")
    public String showChangePasswordPage() {
        return "forward:/jsp/doimatkhau.jsp"; // trỏ tới doimatkhau.jsp
    }

    @GetMapping("/admin/trangchu")
    public String adminTrangChu() {
        return "forward:/admin/trangchu.jsp";
    }

    @GetMapping("/admin/quanlycuahang")
    public String adminQuanLyCuaHang() {
        return "forward:/admin/quanlycuahang.jsp";
    }

    @GetMapping("/admin/quanlyhoadon")
    public String adminQuanLyHoaDon() {
        return "forward:/admin/quanlyhoadon.jsp";
    }

    @GetMapping("/admin/quanlykhachhang")
    public String adminQuanLyKhachHang() {
        return "forward:/admin/quanlykhachhang.jsp";
    }

    @GetMapping("/admin/quanlynhanvien")
    public String adminQuanLyNhanVien() {
        return "forward:/admin/quanlynhanvien.jsp";
    }

    @GetMapping("/admin/quanlysanpham")
    public String adminQuanLySanPham() {
        return "forward:/admin/quanlysanpham.jsp";
    }

    @GetMapping("/admin/chitietkhachhang")
    public String adminChiTietKhachHang() {
        return "forward:/admin/chitietkhachhang.jsp";
    }
    @GetMapping("/admin/doimatkhauad")
    public String doiMatKhauAd() {
        return "forward:/admin/doimatkhauad.jsp";
    }
    @GetMapping("/admin/taikhoanad")
    public String taiKhoanAd() {
        return "forward:/admin/taikhoanad.jsp";
    }

    @GetMapping({"/html/{page}.html", "/{page}.html"})
    public String legacyUserHtml(@PathVariable("page") String page) {
        String normalizedPage = page.toLowerCase(Locale.ROOT);
        switch (normalizedPage) {
            case "trangchu":
                return REDIRECT_HOME;
            case "chitietsanpham":
                return "redirect:/chitietsanpham";
            case "dangki":
                return "redirect:/dangki";
            case "dangnhap":
                return "redirect:/dangnhap";
            case "dathang":
                return "redirect:/dathang";
            case "dathangthanhcong":
                return "redirect:/dathangthanhcong";
            case "donhangdadat":
                return "redirect:/donhangdadat";
            case "giohang":
                return "redirect:/giohang";
            case "loctheodanhmucsanpham":
                return "redirect:/loctheodanhmucsanpham";
            case "taikhoan":
                return "redirect:/taikhoan";
            case "doimatkhau":
                return "redirect:/doimatkhau";
            default:
                return REDIRECT_HOME;
        }
    }

    @GetMapping("/admin/{page}.html")
    public String legacyAdminHtml(@PathVariable("page") String page) {
        String normalizedPage = page.toLowerCase(Locale.ROOT);
        switch (normalizedPage) {
            case "trangchu":
                return REDIRECT_ADMIN_HOME;
            case "quanlycuahang":
                return "redirect:/admin/quanlycuahang";
            case "quanlysanpham", "quanlysanppham":
                return "redirect:/admin/quanlysanpham";
            case "quanlynhanvien":
                return "redirect:/admin/quanlynhanvien";
            case "quanlykhachhang":
                return "redirect:/admin/quanlykhachhang";
            case "quanlyhoadon":
                return "redirect:/admin/quanlyhoadon";
            case "chitietkhachhang":
                return "redirect:/admin/chitietkhachhang";
            case "doimatkhauad":
                return "redirect:/admin/doimatkhauad";
            case "taikhoanad":
                return "redirect:/admin/taikhoanad";
            default:
                return REDIRECT_ADMIN_HOME;
        }
    }


}
