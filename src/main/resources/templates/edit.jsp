<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>CMS Dashboard</title>
    <style>
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
      }

      body {
        background: #f4f4f4;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
      }

      .topbar {
        height: 60px;
        background: #ffffff;
        border-bottom: 1px solid #ddd;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 20px;
        flex-shrink: 0;
        position: sticky;
        top: 0;
        z-index: 999;
      }

      .logo {
        font-weight: bold;
        font-size: 18px;
      }

      .user-menu {
        position: relative;
        display: flex;
        align-items: center;
        gap: 15px;
      }

      .user-info {
        text-align: right;
        display: flex;
        flex-direction: column;
        justify-content: center;
      }

      .user-name {
        font-weight: 600;
        color: #333;
        font-size: 14px;
        margin: 0;
      }

      .user-email {
        color: #999;
        font-size: 12px;
        margin: 0;
      }

      .user-btn {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        width: 44px;
        height: 44px;
        border-radius: 50%;
        font-size: 20px;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        position: relative;
        transition: transform 0.3s ease;
        flex-shrink: 0;
      }

      .user-btn:hover {
        transform: scale(1.05);
      }

      .dropdown {
        position: absolute;
        right: -10px;
        top: 55px;
        background: white;
        border: 1px solid #ddd;
        border-radius: 8px;
        display: none;
        flex-direction: column;
        min-width: 150px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
      }

      .dropdown.active {
        display: flex;
      }

      .dropdown-item {
        padding: 12px 16px;
        cursor: pointer;
        border-bottom: 1px solid #eee;
        font-size: 14px;
        color: #333;
        transition: background-color 0.2s;
      }

      .dropdown-item:last-child {
        border-bottom: none;
      }

      .dropdown-item:hover {
        background-color: #f4f4f4;
      }

      .dropdown-item.logout {
        color: #e74c3c;
      }

      .container {
        display: flex;
        flex: 1;
      }

      .sidebar {
        width: 250px;
        background: #2c3e50;
        color: white;
        padding: 20px 0;
      }

      .sidebar-item {
        padding: 15px 20px;
        cursor: pointer;
        transition: background-color 0.2s;
        border-left: 4px solid transparent;
      }

      .sidebar-item:hover {
        background-color: #34495e;
      }

      .sidebar-item.active {
        background-color: #3498db;
        border-left-color: #2980b9;
      }

      .content {
        flex: 1;
        padding: 20px;
        overflow-y: auto;
      }

      .section {
        display: none;
        background: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      }

      .section.active {
        display: block;
      }

      .form-group {
        margin-bottom: 15px;
      }

      label {
        display: block;
        margin-bottom: 5px;
        font-weight: 600;
        color: #333;
      }

      input, textarea, select {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        font-size: 14px;
        font-family: Arial, sans-serif;
      }

      input:focus, textarea:focus, select:focus {
        outline: none;
        border-color: #3498db;
        box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
      }

      textarea {
        resize: vertical;
        min-height: 100px;
      }

      .btn {
        background: #3498db;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 600;
        transition: background-color 0.2s;
      }

      .btn:hover {
        background-color: #2980b9;
      }

      .btn.danger {
        background-color: #e74c3c;
      }

      .btn.danger:hover {
        background-color: #c0392b;
      }

      .btn.success {
        background-color: #27ae60;
      }

      .btn.success:hover {
        background-color: #229954;
      }

      .message {
        padding: 12px 15px;
        border-radius: 4px;
        margin-bottom: 20px;
        display: none;
      }

      .message.success {
        background-color: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
        display: block;
      }

      .message.error {
        background-color: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
        display: block;
      }

      .content-item {
        background: #f9f9f9;
        padding: 15px;
        margin-bottom: 15px;
        border-radius: 4px;
        border-left: 4px solid #3498db;
      }

      .content-title {
        font-weight: 600;
        color: #333;
        margin-bottom: 5px;
      }

      .content-brief {
        color: #666;
        font-size: 13px;
        margin-bottom: 10px;
      }

      .content-actions {
        display: flex;
        gap: 10px;
      }

      .content-actions button {
        padding: 6px 12px;
        font-size: 12px;
      }

      .search-box {
        margin-bottom: 20px;
        display: flex;
        gap: 10px;
      }

      .search-box input {
        flex: 1;
      }

      .search-results {
        margin-top: 20px;
      }

      @media (max-width: 768px) {
        .sidebar {
          width: 200px;
        }
        
        .content {
          padding: 15px;
        }
      }
    </style>
  </head>
  <body>
    <!-- Topbar -->
    <div class="topbar">
      <div class="logo">CMS Dashboard</div>
      <div class="user-menu">
        <div class="user-info">
          <p class="user-name" id="displayUsername">Loading...</p>
          <p class="user-email" id="displayEmail">Loading...</p>
        </div>
        <button class="user-btn" id="userBtn">👤</button>
        <div class="dropdown" id="dropdown">
          <div class="dropdown-item" onclick="switchSection('profile')">Edit Profile</div>
          <div class="dropdown-item logout" onclick="handleLogout()">Logout</div>
        </div>
      </div>
    </div>

    <!-- Main Container -->
    <div class="container">
      <!-- Sidebar -->
      <div class="sidebar">
        <div class="sidebar-item active" onclick="switchSection('dashboard')">📊 Dashboard</div>
        <div class="sidebar-item" onclick="switchSection('profile')">👤 Edit Profile</div>
        <div class="sidebar-item" onclick="switchSection('addContent')">✍️ Add Content</div>
        <div class="sidebar-item" onclick="switchSection('viewContent')">📝 View Content</div>
        <div class="sidebar-item" onclick="switchSection('search')">🔍 Search Content</div>
      </div>

      <!-- Content Area -->
      <div class="content">
        <!-- Dashboard Section -->
        <div id="dashboard" class="section active">
          <h2>Welcome to CMS Dashboard</h2>
          <p>Chào mừng đến với hệ thống quản lý nội dung. Sử dụng menu bên trái để quản lý hồ sơ, thêm bài viết, xem nội dung và tìm kiếm.</p>
        </div>

        <!-- Edit Profile Section -->
        <div id="profile" class="section">
          <h2>Edit Profile</h2>
          <div id="profileMessage" class="message"></div>
          <form onsubmit="handleUpdateProfile(event)">
            <div class="form-group">
              <label for="firstname">First Name</label>
              <input type="text" id="firstname" required />
            </div>

            <div class="form-group">
              <label for="lastname">Last Name</label>
              <input type="text" id="lastname" required />
            </div>

            <div class="form-group">
              <label for="email">Email</label>
              <input type="email" id="email" required />
            </div>

            <div class="form-group">
              <label for="phone">Phone</label>
              <input type="text" id="phone" />
            </div>

            <div class="form-group">
              <label for="description">Description</label>
              <textarea id="description"></textarea>
            </div>

            <button type="submit" class="btn success">Update Profile</button>
          </form>
        </div>

        <!-- Add Content Section -->
        <div id="addContent" class="section">
          <h2>Add New Content</h2>
          <div id="addMessage" class="message"></div>
          <form onsubmit="handleAddContent(event)">
            <div class="form-group">
              <label for="contentTitle">Title</label>
              <input type="text" id="contentTitle" required />
            </div>

            <div class="form-group">
              <label for="contentBrief">Brief</label>
              <input type="text" id="contentBrief" required />
            </div>

            <div class="form-group">
              <label for="contentBody">Content</label>
              <textarea id="contentBody" required></textarea>
            </div>

            <div class="form-group">
              <label for="contentSort">Sort Order</label>
              <input type="number" id="contentSort" value="0" />
            </div>

            <button type="submit" class="btn success">Add Content</button>
          </form>
        </div>

        <!-- View Content Section -->
        <div id="viewContent" class="section">
          <h2>My Content</h2>
          <div id="viewMessage" class="message"></div>
          <div id="contentList"></div>
        </div>

        <!-- Search Content Section -->
        <div id="search" class="section">
          <h2>Search Content</h2>
          <div class="search-box">
            <input type="text" id="searchKeyword" placeholder="Enter search keyword..." />
            <button class="btn" onclick="handleSearchContent()">Search</button>
          </div>
          <div id="searchResults" class="search-results"></div>
        </div>
      </div>
    </div>

    <script>
      let currentUserId = null;

      // Initialize
      document.addEventListener("DOMContentLoaded", function () {
        loadCurrentUser();
        loadUserContent();

        // Toggle dropdown
        document.getElementById("userBtn").addEventListener("click", function () {
          const dropdown = document.getElementById("dropdown");
          dropdown.classList.toggle("active");
        });

        // Close dropdown when clicking outside
        document.addEventListener("click", function (e) {
          const userMenu = document.querySelector(".user-menu");
          if (!userMenu.contains(e.target)) {
            document.getElementById("dropdown").classList.remove("active");
          }
        });
      });

      // Load current user info
      async function loadCurrentUser() {
        try {
          const response = await fetch("/api/auth/current");
          const result = await response.json();

          if (result.success && result.data) {
            const user = result.data;
            currentUserId = user.userId;
            document.getElementById("displayUsername").textContent = user.username;
            document.getElementById("displayEmail").textContent = user.email;

            // Load profile data
            document.getElementById("firstname").value = user.firstname || "";
            document.getElementById("lastname").value = user.lastname || "";
            document.getElementById("email").value = user.email || "";
          } else {
            // Not logged in, redirect to login
            window.location.href = "/login";
          }
        } catch (error) {
          console.error("Error:", error);
        }
      }

      // Switch sections
      function switchSection(sectionId) {
        // Hide all sections
        const sections = document.querySelectorAll(".section");
        sections.forEach((section) => {
          section.classList.remove("active");
        });

        // Remove active from sidebar
        const sidebarItems = document.querySelectorAll(".sidebar-item");
        sidebarItems.forEach((item) => {
          item.classList.remove("active");
        });

        // Show selected section
        document.getElementById(sectionId).classList.add("active");

        // Add active to sidebar
        event.target.classList.add("active");

        // Reload content if viewing
        if (sectionId === "viewContent") {
          loadUserContent();
        }
      }

      // Update profile
      async function handleUpdateProfile(event) {
        event.preventDefault();
        const messageDiv = document.getElementById("profileMessage");

        try {
          const updateData = {
            firstname: document.getElementById("firstname").value,
            lastname: document.getElementById("lastname").value,
            email: document.getElementById("email").value,
            phone: document.getElementById("phone").value,
            description: document.getElementById("description").value,
          };

          const response = await fetch(`/api/members/${currentUserId}`, {
            method: "PUT",
            headers: {
              "Content-Type": "application/json",
            },
            body: JSON.stringify(updateData),
          });

          const result = await response.json();
          if (result.success) {
            showMessage(messageDiv, "Cập nhật hồ sơ thành công", "success");
          } else {
            showMessage(messageDiv, result.message, "error");
          }
        } catch (error) {
          showMessage(messageDiv, "Lỗi: " + error.message, "error");
        }
      }

      // Add content
      async function handleAddContent(event) {
        event.preventDefault();
        const messageDiv = document.getElementById("addMessage");

        try {
          const contentData = {
            title: document.getElementById("contentTitle").value,
            brief: document.getElementById("contentBrief").value,
            content: document.getElementById("contentBody").value,
            authorId: currentUserId,
            sort: parseInt(document.getElementById("contentSort").value),
          };

          const response = await fetch("/api/contents", {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
            },
            body: JSON.stringify(contentData),
          });

          const result = await response.json();
          if (result.success) {
            showMessage(messageDiv, "Thêm bài viết thành công", "success");
            event.target.reset();
            loadUserContent();
          } else {
            showMessage(messageDiv, result.message, "error");
          }
        } catch (error) {
          showMessage(messageDiv, "Lỗi: " + error.message, "error");
        }
      }

      // Load user's content
      async function loadUserContent() {
        if (!currentUserId) return;

        const contentListDiv = document.getElementById("contentList");
        try {
          const response = await fetch(`/api/contents/author/${currentUserId}`);
          const result = await response.json();

          if (result.success && result.data.length > 0) {
            contentListDiv.innerHTML = result.data
              .map(
                (content) => `
              <div class="content-item">
                <div class="content-title">${content.title}</div>
                <div class="content-brief">${content.brief}</div>
                <div class="content-actions">
                  <button class="btn" onclick="editContent(${content.id})">Edit</button>
                  <button class="btn danger" onclick="deleteContent(${content.id})">Delete</button>
                </div>
              </div>
            `
              )
              .join("");
          } else {
            contentListDiv.innerHTML = "<p>Chưa có bài viết nào</p>";
          }
        } catch (error) {
          contentListDiv.innerHTML = "<p>Lỗi khi tải dữ liệu</p>";
        }
      }

      // Search content (Ajax)
      async function handleSearchContent() {
        const keyword = document.getElementById("searchKeyword").value;
        const resultsDiv = document.getElementById("searchResults");

        if (!keyword) {
          resultsDiv.innerHTML = "<p>Vui lòng nhập từ khóa tìm kiếm</p>";
          return;
        }

        try {
          const response = await fetch(`/api/contents/search?title=${encodeURIComponent(keyword)}`);
          const result = await response.json();

          if (result.success && result.data.length > 0) {
            resultsDiv.innerHTML = result.data
              .map(
                (content) => `
              <div class="content-item">
                <div class="content-title">${content.title}</div>
                <div class="content-brief">${content.brief}</div>
                <p style="color: #999; font-size: 12px; margin-top: 5px;">By Author ID: ${content.authorId}</p>
              </div>
            `
              )
              .join("");
          } else {
            resultsDiv.innerHTML = "<p>Không tìm thấy bài viết nào</p>";
          }
        } catch (error) {
          resultsDiv.innerHTML = "<p>Lỗi tìm kiếm: " + error.message + "</p>";
        }
      }

      // Edit content (placeholder)
      function editContent(contentId) {
        alert("Chức năng sửa bài viết sẽ được thêm vào");
      }

      // Delete content
      async function deleteContent(contentId) {
        if (!confirm("Bạn có chắc muốn xóa bài viết này?")) return;

        try {
          const response = await fetch(`/api/contents/${contentId}`, {
            method: "DELETE",
          });

          const result = await response.json();
          if (result.success) {
            alert("Xóa thành công");
            loadUserContent();
          } else {
            alert(result.message);
          }
        } catch (error) {
          alert("Lỗi: " + error.message);
        }
      }

      // Logout
      async function handleLogout() {
        try {
          const response = await fetch("/api/auth/logout");
          const result = await response.json();
          if (result.success) {
            window.location.href = "/login";
          }
        } catch (error) {
          alert("Lỗi đăng xuất: " + error.message);
        }
      }

      // Show message
      function showMessage(element, message, type) {
        element.textContent = message;
        element.className = "message " + type;
        setTimeout(() => {
          element.className = "message";
        }, 3000);
      }
    </script>
  </body>
</html>
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
      z-index: 1000;
    }

    .dropdown.active {
      display: flex;
    }

    .dropdown a {
      padding: 12px 16px;
      text-decoration: none;
      color: #333;
      border-bottom: 1px solid #eee;
      transition: background 0.3s ease;
      white-space: nowrap;
    }

    .dropdown a:first-child {
      border-top-left-radius: 8px;
      border-top-right-radius: 8px;
    }

    .dropdown a:last-child {
      border-bottom: none;
      border-bottom-left-radius: 8px;
      border-bottom-right-radius: 8px;
    }

    .dropdown a:hover {
      background: #f5f5f5;
    }

    .dropdown a.logout-link {
      color: #d32f2f;
      font-weight: 600;
    }

    .dropdown a.logout-link:hover {
      background: #ffebee;
    }

    .layout {
      display: flex;
      flex: 1;
      min-height: 0;
    }

    .sidebar {
      width: 220px;
      background: #ffffff;
      border-right: 1px solid #ddd;
      padding: 15px;
      flex-shrink: 0;
      overflow-y: auto;
    }

    .search-box {
      display: flex;
      margin-bottom: 20px;
      gap: 5px;
    }

    .search-box input {
      flex: 1;
      padding: 8px 10px;
      border: 1px solid #ccc;
      border-radius: 4px;
      font-size: 14px;
    }

    .search-box button {
      padding: 8px 12px;
      border: 1px solid #ccc;
      background: #eee;
      cursor: pointer;
      border-radius: 4px;
      font-size: 14px;
      flex-shrink: 0;
    }

    .search-box button:hover {
      background: #ddd;
    }

    .menu a {
      display: block;
      padding: 10px;
      color: #333;
      text-decoration: none;
      border-radius: 4px;
      transition: all 0.3s ease;
    }

    .menu a:hover {
      background: #f2f2f2;
    }

    .menu a.active {
      background: #e8f0fe;
      color: #2c7be5;
      font-weight: 600;
      border-left: 3px solid #2c7be5;
      padding-left: 7px;
    }

    .content {
      flex: 1;
      padding: 30px;
      overflow-y: auto;
      min-width: 0;
    }

    .content h1 {
      margin-bottom: 25px;
      color: #333;
      font-size: 28px;
    }

    .card {
      background: white;
      border: 1px solid #ddd;
      border-radius: 6px;
      overflow: hidden;
      max-width: 800px;
    }

    .card-header {
      padding: 15px 25px;
      border-bottom: 1px solid #ddd;
      font-weight: 600;
      background: #fafafa;
      color: #333;
      font-size: 14px;
    }

    .profile-form {
      padding: 25px;
    }

    .edit-profile-form {
      padding: 25px;
    }

    .form-group {
      margin-bottom: 20px;
    }

    .form-group label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
      color: #333;
      font-size: 14px;
    }

    .form-group input,
    .form-group textarea {
      width: 100%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 4px;
      font-size: 14px;
      font-family: Arial, sans-serif;
    }

    .form-group input:focus,
    .form-group textarea:focus {
      outline: none;
      border-color: #2c7be5;
      box-shadow: 0 0 6px rgba(44, 123, 229, 0.2);
    }

    .form-group textarea {
      resize: vertical;
      min-height: 100px;
    }

    .email {
      padding: 10px;
      background: #f9f9f9;
      border: 1px solid #ddd;
      border-radius: 4px;
      color: #666;
      font-size: 14px;
      margin: 0;
    }

    .form-actions {
      margin-top: 25px;
      padding-top: 15px;
      border-top: 1px solid #eee;
      display: flex;
      gap: 10px;
    }

    .btn-primary {
      background: #2c7be5;
      color: white;
      border: none;
      padding: 10px 20px;
      cursor: pointer;
      border-radius: 4px;
      font-size: 14px;
      font-weight: 600;
      transition: background 0.3s ease;
    }

    .btn-secondary {
      background: #e0e0e0;
      border: none;
      padding: 10px 20px;
      cursor: pointer;
      border-radius: 4px;
      font-size: 14px;
      font-weight: 600;
      color: #333;
      transition: background 0.3s ease;
    }

    .btn-primary:hover {
      background: #1a68d1;
    }

    .btn-secondary:hover {
      background: #d5d5d5;
    }

    .btn-primary:active,
    .btn-secondary:active {
      transform: scale(0.98);
    }

    /* Content Sections */
    .content-section {
      display: none;
    }

    .content-section.active {
      display: block;
    }

    /* Table Styles */
    .card-body {
      padding: 25px;
      overflow-x: auto;
    }

    .content-table {
      width: 100%;
      border-collapse: collapse;
      font-size: 14px;
    }

    .content-table thead {
      background-color: #f5f5f5;
      border-bottom: 2px solid #ddd;
    }

    .content-table th {
      padding: 12px 15px;
      text-align: left;
      font-weight: 600;
      color: #333;
    }

    .content-table td {
      padding: 12px 15px;
      border-bottom: 1px solid #ddd;
      color: #666;
    }

    .content-table tbody tr {
      transition: background-color 0.2s ease;
    }

    .content-table tbody tr:hover {
      background-color: #f9f9f9;
    }

    .content-table tbody tr:last-child td {
      border-bottom: none;
    }
  </style>
  <body>
    <!-- Top Navbar -->
    <header class="topbar">
      <div class="logo">CMS</div>
      <div class="user-menu">
        <div class="user-info">
          <div class="user-name">Nguyễn Văn A</div>
          <div class="user-email">a@example.com</div>
        </div>
        <button class="user-btn" onclick="toggleDropdown()">👤</button>
        <div class="dropdown" id="userDropdown">
          <a href="/profile">📋 User Profile</a>
          <a href="/logout" class="logout-link">🚪 Logout</a>
        </div>
      </div>
    </header>

    <!-- Main Layout -->
    <div class="layout">
      <!-- Sidebar -->
      <aside class="sidebar">
        <div class="search-box">
          <input type="text" id="searchInput" placeholder="Search..." />
          <button>🔍</button>
        </div>

        <nav class="menu">
          <a href="#" class="menu-item active" data-section="view-contents">
            📄 View contents
          </a>
          <a href="#" class="menu-item" data-section="form-content">
            ✏️ Form content
          </a>
          <a href="#" class="menu-item" data-section="edit-profile">
            👤 Edit Profile
          </a>
        </nav>
      </aside>

      <!-- Main Content Area -->
      <main class="content">
        <!-- View Contents Section -->
        <section id="view-contents" class="content-section active">
          <h1>View Content</h1>
          <div class="card">
            <div class="card-header">View Content List</div>
            <div class="card-body">
              <table class="content-table">
                <thead>
                  <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Brief</th>
                    <th>Created Date</th>
                  </tr>
                </thead>
                <tbody>
                  <tr>
                    <td>1</td>
                    <td>Lorem ipsum dolor sit amet</td>
                    <td>Excepteur sint occaecat cupidatat non proident</td>
                    <td>31/08/2016 12:03</td>
                  </tr>
                  <tr>
                    <td>2</td>
                    <td>Vestibulum tincidunt est vitae</td>
                    <td>Aliquam ornare lacus adipiscing</td>
                    <td>31/08/2016 13:13</td>
                  </tr>
                  <tr>
                    <td>3</td>
                    <td>Aliquam ornare lacus adipiscing</td>
                    <td>Lorem ipsum dolor sit amet</td>
                    <td>01/09/2016 15:09</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </section>

        <!-- Form Content Section -->
        <section id="form-content" class="content-section">
          <h1>Add Content</h1>
          <div class="card">
            <div class="card-header">Content Form Elements</div>
            <form class="profile-form">
              <div class="form-group">
                <label for="title">Title</label>
                <input
                  type="text"
                  id="title"
                  name="title"
                  placeholder="Enter content title"
                  required
                />
              </div>

              <div class="form-group">
                <label for="brief">Brief</label>
                <textarea
                  id="brief"
                  name="brief"
                  placeholder="Enter brief description"
                  rows="4"
                  required
                ></textarea>
              </div>

              <div class="form-group">
                <label for="content">Content</label>
                <textarea
                  id="content"
                  name="content"
                  placeholder="Enter full content"
                  rows="6"
                  required
                ></textarea>
              </div>

              <div class="form-actions">
                <button type="submit" class="btn-primary">Submit Button</button>
                <button type="reset" class="btn-secondary">Reset Button</button>
              </div>
            </form>
          </div>
        </section>

        <!-- Edit Profile Section -->
        <section id="edit-profile" class="content-section">
          <h1>Edit Profile</h1>
          <div class="card">
            <div class="card-header">Profile Form Elements</div>
            <form class="edit-profile-form">
              <div class="form-group">
                <label for="firstName">First Name</label>
                <input
                  type="text"
                  id="firstName"
                  name="firstName"
                  placeholder="Enter the first name"
                  required
                />
              </div>

              <div class="form-group">
                <label for="lastName">Last Name</label>
                <input
                  type="text"
                  id="lastName"
                  name="lastName"
                  placeholder="Enter the last name"
                  required
                />
              </div>

              <div class="form-group">
                <label for="profileEmail">Email</label>
                <p class="email">your_email@example.com</p>
              </div>

              <div class="form-group">
                <label for="phone">Phone</label>
                <input
                  type="text"
                  id="phone"
                  name="phone"
                  placeholder="Enter your phone number"
                  required
                />
              </div>

              <div class="form-group">
                <label for="description">Description</label>
                <textarea
                  id="description"
                  name="description"
                  rows="4"
                  placeholder="Enter your description"
                ></textarea>
              </div>

              <div class="form-actions">
                <button type="submit" class="btn-primary">Submit Button</button>
                <button type="reset" class="btn-secondary">Reset Button</button>
              </div>
            </form>
          </div>
        </section>
      </main>
    </div>

    <script>
      // Toggle user dropdown menu
      function toggleDropdown() {
        const dropdown = document.getElementById("userDropdown");
        dropdown.classList.toggle("active");
      }

      // Close dropdown when clicking outside
      document.addEventListener("click", function (event) {
        const dropdown = document.getElementById("userDropdown");
        const userMenu = event.target.closest(".user-menu");
        if (!userMenu && dropdown) {
          dropdown.classList.remove("active");
        }
      });

      // SPA Navigation
      document.querySelectorAll(".menu-item").forEach((item) => {
        item.addEventListener("click", function (e) {
          e.preventDefault();

          // Get section ID from data attribute
          const sectionId = this.getAttribute("data-section");

          // Remove active class from all items and sections
          document.querySelectorAll(".menu-item").forEach((m) => {
            m.classList.remove("active");
          });
          document.querySelectorAll(".content-section").forEach((section) => {
            section.classList.remove("active");
          });

          // Add active class to clicked item and corresponding section
          this.classList.add("active");
          document.getElementById(sectionId).classList.add("active");
        });
      });

      // Form submission handler for Add Content
      document
        .querySelector(".profile-form")
        .addEventListener("submit", function (e) {
          e.preventDefault();

          const formData = {
            title: document.getElementById("title").value,
            brief: document.getElementById("brief").value,
            content: document.getElementById("content").value,
          };

          console.log("Form submitted:", formData);
          alert("Content submitted successfully!\n\nTitle: " + formData.title);
          this.reset();
        });

      // Form submission handler for Edit Profile
      document
        .querySelector(".edit-profile-form")
        .addEventListener("submit", function (e) {
          e.preventDefault();

          const formData = {
            firstName: document.getElementById("firstName").value,
            lastName: document.getElementById("lastName").value,
            phone: document.getElementById("phone").value,
            description: document.getElementById("description").value,
          };

          console.log("Profile updated:", formData);
          alert(
            "Profile updated successfully!\n\nName: " +
              formData.firstName +
              " " +
              formData.lastName,
          );
          this.reset();
        });

      // Search functionality
      document
        .getElementById("searchInput")
        .addEventListener("input", function (e) {
          const searchTerm = e.target.value.toLowerCase();
          const rows = document.querySelectorAll(".content-table tbody tr");

          rows.forEach((row) => {
            const text = row.textContent.toLowerCase();
            if (text.includes(searchTerm)) {
              row.style.display = "";
            } else {
              row.style.display = "none";
            }
          });
        });
    </script>
  </body>
</html>
