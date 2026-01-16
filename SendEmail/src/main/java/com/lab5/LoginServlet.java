package com.lab5;

import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

import java.io.IOException;
import org.apache.commons.codec.binary.Base64;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Đọc cookie -> gán lại lên form
        Cookie[] cookies = req.getCookies();
        if (cookies != null) {
            for (Cookie ck : cookies) {
                if ("user".equals(ck.getName())) {
                    try {
                        byte[] data = Base64.decodeBase64(ck.getValue());
                        String decoded = new String(data);
                        String[] info = decoded.split(",");

                        if (info.length == 2) {
                            req.setAttribute("username", info[0]);
                            req.setAttribute("password", info[1]);
                        }
                    } catch (Exception e) {
                        System.out.println("Cookie decode error: " + e.getMessage());
                    }
                }
            }
        }

        req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String remember = req.getParameter("remember-me");

        // Kiểm tra nhập thiếu giống bài mẫu
        if (username == null || username.isBlank()
                || password == null || password.isBlank()) {

            req.setAttribute("message", "Please enter both username and password!");
            req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
            return;
        }

        // Kiểm tra đăng nhập
        if (username.equalsIgnoreCase("FPT") && password.equals("poly")) {

            req.setAttribute("message", "Login successfully!");

            HttpSession session = req.getSession();
            session.setAttribute("username", username);

            // Nếu chọn Remember me -> ghi cookie
            if (remember != null) {
                String raw = username + "," + password;
                String encoded = Base64.encodeBase64String(raw.getBytes());

                Cookie cookie = new Cookie("user", encoded);
                cookie.setMaxAge(60 * 60 * 24 * 30); // 30 ngày
                cookie.setPath("/");
                resp.addCookie(cookie);
            } else {
                // Không chọn -> xóa cookie cũ
                Cookie cookie = new Cookie("user", "");
                cookie.setMaxAge(0);
                cookie.setPath("/");
                resp.addCookie(cookie);
            }

        } else {
            req.setAttribute("message", "Invalid login info!");
        }

        req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
    }
}
