package controller;

import dao.RegistrationDAO;
import model.CourseRegistration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/registration/delete")
public class RegistrationDeleteServlet extends HttpServlet {
    private final RegistrationDAO registrationDAO = new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/registrations");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String confirmed = request.getParameter("confirmed");
        if (!"true".equals(confirmed)) {
            request.getSession().setAttribute("errorMessage", "Thao tác xóa chưa được xác nhận");
            response.sendRedirect(request.getContextPath() + "/registrations");
            return;
        }

        int id = parseId(request.getParameter("id"));
        CourseRegistration registration = registrationDAO.findById(id);

        if (registration == null) {
            request.getSession().setAttribute("errorMessage", "Không tìm thấy đăng ký cần xóa");
            response.sendRedirect(request.getContextPath() + "/registrations");
            return;
        }

        boolean deleted = registrationDAO.delete(id);
        if (deleted) {
            request.getSession().setAttribute("successMessage", "Xóa đăng ký thành công");
        } else {
            request.getSession().setAttribute("errorMessage", "Không thể xóa đăng ký. Vui lòng thử lại");
        }
        response.sendRedirect(request.getContextPath() + "/registrations");
    }

    private int parseId(String idValue) {
        try {
            return Integer.parseInt(idValue);
        } catch (NumberFormatException e) {
            return -1;
        }
    }
}
