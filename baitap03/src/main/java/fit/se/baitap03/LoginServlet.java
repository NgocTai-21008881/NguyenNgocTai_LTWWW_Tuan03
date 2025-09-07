package fit.se.baitap03;

import java.io.IOException;
import java.util.Locale;
import java.util.ResourceBundle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Lấy tham số lang từ form chọn ngôn ngữ
        String lang = request.getParameter("lang");

        // Nếu không chọn gì, mặc định là tiếng Việt
        if (lang == null || lang.isEmpty()) {
            lang = "vi";
        }

        Locale locale = new Locale(lang);
        ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);

        // Lưu locale vào session để JSTL fmt sử dụng
        request.getSession().setAttribute("javax.servlet.jsp.jstl.fmt.locale.session", locale);
        request.getSession().setAttribute("bundle", bundle);

        // Gửi ngôn ngữ hiện tại xuống JSP
        request.setAttribute("lang", lang);

        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
