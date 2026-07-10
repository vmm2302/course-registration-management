package dao;

import model.CourseRegistration;
import util.DBConnection;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RegistrationDAO {
    public List<CourseRegistration> findAll() {
        List<CourseRegistration> registrations = new ArrayList<>();
        String sql = "SELECT id, student_code, student_name, course_code, course_name, credits, semester, registration_date, status " +
                "FROM course_registrations ORDER BY id DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                registrations.add(mapResultSetToRegistration(resultSet));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return registrations;
    }

    public CourseRegistration findById(int id) {
        String sql = "SELECT id, student_code, student_name, course_code, course_name, credits, semester, registration_date, status " +
                "FROM course_registrations WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, id);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapResultSetToRegistration(resultSet);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean insert(CourseRegistration registration) {
        String sql = "INSERT INTO course_registrations " +
                "(student_code, student_name, course_code, course_name, credits, semester, registration_date, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            setRegistrationParameters(statement, registration);
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean update(CourseRegistration registration) {
        String sql = "UPDATE course_registrations SET student_code = ?, student_name = ?, course_code = ?, " +
                "course_name = ?, credits = ?, semester = ?, registration_date = ?, status = ? WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            setRegistrationParameters(statement, registration);
            statement.setInt(9, registration.getId());
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM course_registrations WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean existsRegistration(String studentCode, String courseCode, String semester, Integer excludedId) {
        String sql = "SELECT id FROM course_registrations " +
                "WHERE student_code = ? AND course_code = ? AND semester = ? " +
                "AND (? IS NULL OR id <> ?) LIMIT 1";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, studentCode);
            statement.setString(2, courseCode);
            statement.setString(3, semester);
            if (excludedId == null) {
                statement.setNull(4, java.sql.Types.INTEGER);
                statement.setNull(5, java.sql.Types.INTEGER);
            } else {
                statement.setInt(4, excludedId);
                statement.setInt(5, excludedId);
            }

            try (ResultSet resultSet = statement.executeQuery()) {
                return resultSet.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    private CourseRegistration mapResultSetToRegistration(ResultSet resultSet) throws SQLException {
        return new CourseRegistration(
                resultSet.getInt("id"),
                resultSet.getString("student_code"),
                resultSet.getString("student_name"),
                resultSet.getString("course_code"),
                resultSet.getString("course_name"),
                resultSet.getInt("credits"),
                resultSet.getString("semester"),
                resultSet.getDate("registration_date").toLocalDate(),
                resultSet.getString("status")
        );
    }

    private void setRegistrationParameters(PreparedStatement statement, CourseRegistration registration) throws SQLException {
        statement.setString(1, registration.getStudentCode());
        statement.setString(2, registration.getStudentName());
        statement.setString(3, registration.getCourseCode());
        statement.setString(4, registration.getCourseName());
        statement.setInt(5, registration.getCredits());
        statement.setString(6, registration.getSemester());
        statement.setDate(7, Date.valueOf(registration.getRegistrationDate()));
        statement.setString(8, registration.getStatus());
    }
}
