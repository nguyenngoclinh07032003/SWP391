package com.fpt.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Base64;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect(req.getContextPath() + "/");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        switch (action != null ? action : "") {

            case "google":
                handleGoogleOAuth(req, res);
                break;

            case "feid":
                req.setAttribute("message", "Chức năng Login with FEID đang được phát triển.");
                req.getRequestDispatcher("/index.jsp").forward(req, res);
                break;

            case "syllabus":
                req.setAttribute("message", "Sign in for Syllabus Reviewer/Designer đang được phát triển.");
                req.getRequestDispatcher("/index.jsp").forward(req, res);
                break;

            case "alumni":
                req.setAttribute("message", "Sign in for Alumni đang được phát triển.");
                req.getRequestDispatcher("/index.jsp").forward(req, res);
                break;

            case "selectLevel":
                req.setAttribute("selectedLevel", req.getParameter("educationLevel"));
                req.getRequestDispatcher("/index.jsp").forward(req, res);
                break;

            default:
                res.sendRedirect(req.getContextPath() + "/");
        }
    }

    /**
     * Xử lý Google OAuth JWT credential.
     * credential là JWT token do Google Identity Services trả về.
     * Decode phần payload (base64) để lấy email, name, picture.
     * Trong production nên verify chữ ký JWT với Google public key.
     */
    private void handleGoogleOAuth(HttpServletRequest req,
                                   HttpServletResponse res)
            throws ServletException, IOException {

        String credential = req.getParameter("credential");

        if (credential == null || credential.trim().isEmpty()) {
            req.setAttribute("message", "Đăng nhập Google thất bại. Vui lòng thử lại.");
            req.setAttribute("messageType", "error");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        try {
            // JWT gồm 3 phần: header.payload.signature
            String[] parts   = credential.split("\\.");
            if (parts.length < 2) throw new Exception("Invalid JWT");

            // Decode payload (base64url)
            String payload   = new String(Base64.getUrlDecoder().decode(padBase64(parts[1])));

            // Parse email từ JSON đơn giản (không cần thư viện JSON)
            String email     = extractJson(payload, "email");
            String name      = extractJson(payload, "name");
            String picture   = extractJson(payload, "picture");

            if (email == null || email.isEmpty()) throw new Exception("No email in token");

            // Lưu session
            HttpSession session = req.getSession();
            session.setAttribute("loggedInEmail",  email);
            session.setAttribute("loggedInName",   name  != null ? name  : email);
            session.setAttribute("loggedInPicture",picture != null ? picture : "");
            session.setAttribute("loginMethod",    "google");

            // Redirect đến trang Home sau đăng nhập
            res.sendRedirect(req.getContextPath() + "/home");

        } catch (Exception e) {
            req.setAttribute("message", "Xác thực Google thất bại: " + e.getMessage());
            req.setAttribute("messageType", "error");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
        }
    }

    /** Thêm padding cho base64url */
    private String padBase64(String s) {
        int pad = s.length() % 4;
        if (pad == 2) s += "==";
        else if (pad == 3) s += "=";
        return s.replace('-', '+').replace('_', '/');
    }

    /** Trích giá trị đơn giản từ JSON string không cần thư viện */
    private String extractJson(String json, String key) {
        String search = "\"" + key + "\"";
        int idx = json.indexOf(search);
        if (idx < 0) return null;
        int colon = json.indexOf(':', idx + search.length());
        if (colon < 0) return null;
        // skip whitespace
        int start = colon + 1;
        while (start < json.length() && json.charAt(start) == ' ') start++;
        if (start >= json.length()) return null;
        if (json.charAt(start) == '"') {
            int end = json.indexOf('"', start + 1);
            if (end < 0) return null;
            return json.substring(start + 1, end);
        }
        // boolean/number
        int end = json.indexOf(',', start);
        if (end < 0) end = json.indexOf('}', start);
        if (end < 0) return null;
        return json.substring(start, end).trim();
    }
}
