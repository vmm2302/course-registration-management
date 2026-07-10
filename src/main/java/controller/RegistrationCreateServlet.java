package controller;

import dao.RegistrationDAO;
import model.CourseRegistration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/registration/create")
public class RegistrationCreateServlet extends HttpServlet {
    private static final List<String> ALLOWED_STATUSES = Arrays.asList("Đang học", "Đã hoàn thành", "Đã hủy");
    private final RegistrationDAO registrationDAO = new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("mode", "create");
        request.setAttribute("statuses", ALLOWED_STATUSES);
        request.setAttribute("registration", new CourseRegistration());
        request.getRequestDispatcher("/WEB-INF/views/registration-form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        Map<String, String> errors = new HashMap<>();
        CourseRegistration registration = buildRegistrationFromRequest(request, errors);

        if (!errors.containsKey("studentCode") && !errors.containsKey("courseCode") && !errors.containsKey("semester")
                && registrationDAO.existsRegistration(registration.getStudentCode(), registration.getCourseCode(), registration.getSemester(), null)) {
            errors.put("duplicate", "Sinh viên này đã đăng ký môn học trong học kỳ đã chọn");
        }

        if (!errors.isEmpty()) {
            forwardForm(request, response, registration, errors);
            return;
        }

        boolean inserted = registrationDAO.insert(registration);
        if (inserted) {
            request.getSession().setAttribute("successMessage", "Thêm đăng ký thành công");
            response.sendRedirect(request.getContextPath() + "/registrations");
        } else {
            errors.put("general", "Không thể thêm đăng ký. Vui lòng kiểm tra lại dữ liệu");
            forwardForm(request, response, registration, errors);
        }
    }

    private CourseRegistration buildRegistrationFromRequest(HttpServletRequest request, Map<String, String> errors) {
        CourseRegistration registration = new CourseRegistration();

        registration.setStudentCode(getTrimmedParameter(request, "studentCode"));
        registration.setStudentName(getTrimmedParameter(request, "studentName"));
        registration.setCourseCode(getTrimmedParameter(request, "courseCode"));
        registration.setCourseName(getTrimmedParameter(request, "courseName"));
        registration.setSemester(getTrimmedParameter(request, "semester"));
        registration.setStatus(getTrimmedParameter(request, "status"));

        validateRequired(registration.getStudentCode(), "studentCode", "Không được để trống mã sinh viên", errors);
        validateRequired(registration.getStudentName(), "studentName", "Không được để trống họ tên sinh viên", errors);
        validateRequired(registration.getCourseCode(), "courseCode", "Không được để trống mã môn học", errors);
        validateRequired(registration.getCourseName(), "courseName", "Không được để trống tên môn học", errors);
        validateRequired(registration.getSemester(), "semester", "Học kỳ không được để trống", errors);

        String creditsValue = getTrimmedParameter(request, "credits");
        try {
            int credits = Integer.parseInt(creditsValue);
            if (credits <= 0) {
                errors.put("credits", "Số tín chỉ phải là số nguyên lớn hơn 0");
            }
            registration.setCredits(credits);
        } catch (NumberFormatException e) {
            errors.put("credits", "Số tín chỉ phải là số nguyên lớn hơn 0");
        }

        String dateValue = getTrimmedParameter(request, "registrationDate");
        request.setAttribute("registrationDateValue", dateValue);
        try {
            registration.setRegistrationDate(LocalDate.parse(dateValue));
        } catch (DateTimeParseException e) {
            errors.put("registrationDate", "Ngày đăng ký phải hợp lệ");
        }

        if (!ALLOWED_STATUSES.contains(registration.getStatus())) {
            errors.put("status", "Trạng thái không hợp lệ");
        }

        return registration;
    }

    private void forwardForm(HttpServletRequest request, HttpServletResponse response,
                             CourseRegistration registration, Map<String, String> errors) throws ServletException, IOException {
        request.setAttribute("mode", "create");
        request.setAttribute("statuses", ALLOWED_STATUSES);
        request.setAttribute("registration", registration);
        request.setAttribute("errors", errors);
        request.getRequestDispatcher("/WEB-INF/views/registration-form.jsp").forward(request, response);
    }

    private void validateRequired(String value, String field, String message, Map<String, String> errors) {
        if (value == null || value.isEmpty()) {
            errors.put(field, message);
        }
    }

    private String getTrimmedParameter(HttpServletRequest request, String name) {
        String value = request.getParameter(name);
        return value == null ? "" : value.trim();
    }
}
