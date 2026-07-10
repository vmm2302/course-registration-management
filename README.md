# Hệ thống quản lý đăng ký môn học

## 1. Phân tích chức năng và luồng hoạt động

Hệ thống có 2 nhóm chức năng chính: đăng nhập và quản lý đăng ký môn học. Người dùng mở `/login`, nhập username/password, `LoginServlet` lấy user từ bảng `users`, sau đó dùng `BCrypt.checkpw(password, password_hash)` để kiểm tra mật khẩu. Nếu đúng, servlet tạo `HttpSession`, lưu user vào `loggedInUser`, rồi chuyển đến `/registrations`.

Các URL quản lý được `AuthenticationFilter` bảo vệ. Nếu chưa đăng nhập mà truy cập `/registrations`, `/registration/create`, `/registration/edit` hoặc `/registration/delete`, hệ thống tự chuyển về `/login`.

Phần CRUD gồm: xem danh sách, thêm, sửa và xóa đăng ký môn học. Servlet nhận request, gọi DAO, DAO dùng JDBC và `PreparedStatement` để làm việc với MySQL. JSP chỉ hiển thị dữ liệu bằng JSTL/EL, không viết SQL trong JSP.

## 2. Cấu trúc thư mục project

```text
src/main/java/
├── controller/
│   ├── LoginServlet.java
│   ├── LogoutServlet.java
│   ├── RegistrationListServlet.java
│   ├── RegistrationCreateServlet.java
│   ├── RegistrationEditServlet.java
│   └── RegistrationDeleteServlet.java
├── dao/
│   ├── UserDAO.java
│   └── RegistrationDAO.java
├── filter/
│   └── AuthenticationFilter.java
├── model/
│   ├── User.java
│   └── CourseRegistration.java
└── util/
    └── DBConnection.java

src/main/webapp/
├── css/
│   └── style.css
├── WEB-INF/
│   └── views/
│       ├── login.jsp
│       ├── registration-list.jsp
│       └── registration-form.jsp
└── index.jsp

database/
└── course_registration.sql
```

## 3. File SQL tạo database và dữ liệu mẫu

File: `database/course_registration.sql`

File này tạo database `course_registration_db`, bảng `users`, bảng `course_registrations`, ràng buộc unique `(student_code, course_code, semester)`, 1 tài khoản mẫu và 5 đăng ký môn học mẫu.

## 4. Cấu hình thư viện cần thiết trong pom.xml

File: `pom.xml`

Các thư viện chính:

- `javax.servlet-api`: viết Servlet/Filter.
- `javax.servlet.jsp-api`: hỗ trợ JSP.
- `jstl`: dùng JSTL trong JSP.
- `mysql-connector-java`: kết nối MySQL bằng JDBC.
- `jbcrypt`: băm và kiểm tra mật khẩu BCrypt.

Project dùng `packaging` là `war`, phù hợp deploy lên Apache Tomcat.

## 5. Model

File:

- `src/main/java/model/User.java`
- `src/main/java/model/CourseRegistration.java`

`User` lưu thông tin tài khoản đăng nhập. `CourseRegistration` lưu thông tin đăng ký môn học, ngày đăng ký dùng `LocalDate`.

## 6. DBConnection

File: `src/main/java/util/DBConnection.java`

Mặc định:

```java
private static final String URL = "jdbc:mysql://localhost:3306/course_registration_db?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Ho_Chi_Minh";
private static final String USERNAME = "root";
private static final String PASSWORD = "";
```

Nếu MySQL của bạn có mật khẩu, sửa lại biến `PASSWORD`.

## 7. DAO

File:

- `src/main/java/dao/UserDAO.java`
- `src/main/java/dao/RegistrationDAO.java`

`UserDAO` có `findByUsername(String username)`. `RegistrationDAO` có đủ `findAll`, `findById`, `insert`, `update`, `delete`, `existsRegistration`. Tất cả câu SQL đều dùng `PreparedStatement` và try-with-resources.

## 8. Servlet

File:

- `LoginServlet.java`: GET hiển thị login, POST kiểm tra BCrypt.
- `LogoutServlet.java`: hủy session.
- `RegistrationListServlet.java`: lấy danh sách và forward sang JSP.
- `RegistrationCreateServlet.java`: GET form thêm, POST validate và thêm.
- `RegistrationEditServlet.java`: GET form sửa, POST validate và cập nhật.
- `RegistrationDeleteServlet.java`: nhận POST, kiểm tra tồn tại rồi xóa.

URL:

```text
/login
/logout
/registrations
/registration/create
/registration/edit
/registration/delete
```

## 9. AuthenticationFilter

File: `src/main/java/filter/AuthenticationFilter.java`

Filter kiểm tra session có `loggedInUser` hay không. Nếu chưa có, redirect về `/login`.

## 10. JSP

File:

- `login.jsp`: form đăng nhập.
- `registration-list.jsp`: bảng danh sách, nút thêm, sửa, xóa, đăng xuất.
- `registration-form.jsp`: dùng chung cho thêm và sửa.

JSP dùng JSTL/EL và `<c:out>` để escape dữ liệu hiển thị.

## 11. CSS

File: `src/main/webapp/css/style.css`

Giao diện đơn giản: form đăng nhập ở giữa màn hình, bảng có viền, nút thêm màu xanh, sửa màu vàng, xóa màu đỏ, thông báo lỗi/thành công rõ màu.

## 12. Cách cấu hình database

1. Mở MySQL Workbench, phpMyAdmin hoặc terminal MySQL.
2. Chạy toàn bộ file `database/course_registration.sql`.
3. Mở `DBConnection.java`.
4. Sửa `USERNAME` và `PASSWORD` cho đúng MySQL trên máy bạn.

## 13. Cách chạy project bằng Apache Tomcat trên VS Code

1. Cài JDK 11 trở lên.
2. Cài Apache Tomcat 9.
3. Cài Maven hoặc dùng Maven tích hợp trong IDE.
4. Trong VS Code cài Extension Pack for Java và Community Server Connectors.
5. Mở thư mục project.
6. Chạy `mvn clean package` để tạo file WAR.
7. Add Tomcat Server trong VS Code.
8. Deploy project hoặc file `target/course-registration-management.war`.
9. Truy cập:

```text
http://localhost:8080/course-registration-management/
```

## 14. Tài khoản mẫu để kiểm tra

```text
Username: admin
Password: password
BCrypt hash: $2a$10$Bu94EZkEu4rkbJQieRfe/ujFUbhjA95dc1FX1yAbjgH1z6dZVcwPi
```

## 15. Giải thích ngắn gọn cách BCrypt hoạt động

BCrypt không lưu mật khẩu gốc. Khi tạo tài khoản, mật khẩu được băm kèm salt ngẫu nhiên và cost factor. Vì salt khác nhau nên cùng một mật khẩu có thể tạo ra các chuỗi hash khác nhau. Khi đăng nhập, không băm lại rồi dùng `equals()`, mà phải gọi `BCrypt.checkpw(passwordNguoiDungNhap, hashTrongDatabase)`. Hàm này tự lấy salt/cost trong chuỗi hash để kiểm tra đúng cách.

## 16. Các câu hỏi giảng viên có thể hỏi và câu trả lời gợi ý

1. Vì sao dùng `PreparedStatement`?
   Vì giúp truyền tham số an toàn, tránh SQL Injection và code dễ bảo trì hơn.

2. Vì sao không viết SQL trong JSP?
   Vì project dùng MVC. JSP chỉ là View, Servlet là Controller, DAO mới chịu trách nhiệm truy cập database.

3. Vì sao không so sánh mật khẩu bằng `equals()`?
   Vì BCrypt dùng salt ngẫu nhiên, cùng mật khẩu vẫn có thể sinh hash khác nhau. Phải dùng `BCrypt.checkpw`.

4. Filter dùng để làm gì?
   Để chặn người chưa đăng nhập truy cập trực tiếp các URL quản lý.

5. Vì sao dùng session?
   Để lưu trạng thái đăng nhập của người dùng trong nhiều request.

6. Luồng thêm đăng ký hoạt động thế nào?
   Người dùng mở form, nhập dữ liệu, Servlet validate, kiểm tra trùng mã sinh viên + mã môn học + học kỳ, sau đó DAO insert vào database.

7. Luồng sửa khác thêm ở điểm nào?
   Sửa cần lấy bản ghi theo `id` trước, khi kiểm tra trùng phải loại trừ chính bản ghi đang sửa bằng `excludedId`.

8. Vì sao xóa dùng POST?
   Vì xóa làm thay đổi dữ liệu. GET chỉ nên dùng để xem dữ liệu, còn POST phù hợp hơn cho thao tác thay đổi.

9. Làm sao hạn chế XSS trong JSP?
   Khi hiển thị dữ liệu người dùng nhập, dùng `<c:out>` để escape HTML.

10. Unique constraint trong database có tác dụng gì?
    Đảm bảo database không cho lưu trùng cùng `student_code`, `course_code`, `semester`, kể cả khi lỗi validate ở tầng Servlet.
