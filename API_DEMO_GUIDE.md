# CMS API Demo - Hướng dẫn sử dụng

## 🚀 Cách chạy ứng dụng

1. Đảm bảo XAMPP đang chạy (Apache + MySQL)
2. Mở terminal trong thư mục project
3. Chạy lệnh: `mvn spring-boot:run`
4. Ứng dụng sẽ chạy tại `http://localhost:8080`

## 📋 API Documentation

### 1. MEMBER ENDPOINTS

#### Lấy danh sách tất cả thành viên

```
GET http://localhost:8080/api/members
```

#### Lấy thành viên theo ID

```
GET http://localhost:8080/api/members/1
```

#### Lấy thành viên theo username

```
GET http://localhost:8080/api/members/username/admin
```

#### Tạo thành viên mới

```
POST http://localhost:8080/api/members
Content-Type: application/json

{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "password123",
  "firstname": "John",
  "lastname": "Doe",
  "phone": "0123456789",
  "description": "Developer"
}
```

#### Cập nhật thông tin thành viên

```
PUT http://localhost:8080/api/members/3
Content-Type: application/json

{
  "email": "john.doe@example.com",
  "phone": "0987654321"
}
```

#### Xóa thành viên

```
DELETE http://localhost:8080/api/members/3
```

### 2. CONTENT ENDPOINTS

#### Lấy danh sách tất cả nội dung

```
GET http://localhost:8080/api/contents
```

#### Lấy nội dung theo ID

```
GET http://localhost:8080/api/contents/1
```

#### Lấy nội dung theo tác giả

```
GET http://localhost:8080/api/contents/author/1
```

#### Tìm kiếm nội dung theo tiêu đề

```
GET http://localhost:8080/api/contents/search?title=Java
```

#### Tạo nội dung mới

```
POST http://localhost:8080/api/contents
Content-Type: application/json

{
  "title": "Spring Boot Tutorial",
  "brief": "Học Spring Boot framework",
  "content": "Spring Boot là framework tuyệt vời...",
  "authorId": 1,
  "sort": 0
}
```

#### Cập nhật nội dung

```
PUT http://localhost:8080/api/contents/3
Content-Type: application/json

{
  "title": "Advanced Spring Boot",
  "brief": "Các chủ đề nâng cao"
}
```

#### Xóa nội dung

```
DELETE http://localhost:8080/api/contents/3
```

### 3. DEMO ENDPOINT

Xem danh sách tất cả endpoints:

```
GET http://localhost:8080/api/demo
```

## 🧪 Thử nghiệm với Postman

1. Mở Postman
2. Copy URL từ phía trên
3. Chọn method (GET, POST, PUT, DELETE)
4. Nếu là POST/PUT, thêm JSON body trong tab "Body"
5. Click "Send"

## 📝 Các lưu ý

- Default password từ database XAMPP: (rỗng)
- Username admin tồn tại sẵn (ID = 1)
- Tất cả thao tác đều có xử lý lỗi và trả về JSON response

## ✅ Dữ liệu mẫu có sẵn

Thành viên:

- admin (ID: 1)
- user1 (ID: 2)

Nội dung:

- Java Servlet Tutorial (ID: 1, tác giả: admin)
- JSP Tutorial (ID: 2, tác giả: admin)
