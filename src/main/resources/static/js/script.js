// Hàm chào mừng
function welcomeUser() {
    const name = prompt("Nhập tên của bạn:");
    if (name) {
        alert("Xin chào " + name + "!");
    }
}

// Hàm thay đổi màu nền
function changeTheme(color) {
    document.body.style.background = color;
    localStorage.setItem('theme', color);
}

// Khi trang load, lấy màu theme đã lưu
window.addEventListener('DOMContentLoaded', function() {
    const savedTheme = localStorage.getItem('theme');
    if (savedTheme) {
        document.body.style.background = savedTheme;
    }
});
