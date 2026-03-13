<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>modern auth · login / register</title>
    <style>
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family:
          system-ui,
          -apple-system,
          "Segoe UI",
          Roboto,
          "Helvetica Neue",
          "Noto Sans",
          sans-serif;
      }

      body {
        min-height: 100vh;
        background-color: #f1f5f9; /* light gray background */
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 1rem;
      }

      .auth-card {
        background-color: #ffffff;
        width: 100%;
        max-width: 380px; /* ≈ 350px + comfortable padding */
        border-radius: 28px;
        box-shadow:
          0 20px 35px -8px rgba(0, 0, 0, 0.15),
          0 4px 10px -2px rgba(0, 0, 0, 0.05);
        padding: 2rem 1.8rem;
        transition: all 0.2s ease;
      }

      /* form containers – only one visible at a time */
      .form-container {
        display: block;
      }

      .form-container.hidden {
        display: none;
      }

      h2 {
        font-size: 1.9rem;
        font-weight: 600;
        letter-spacing: -0.02em;
        color: #0a1e2e;
        margin-bottom: 1.8rem;
        text-align: center;
      }

      .input-group {
        margin-bottom: 1.25rem;
      }

      label {
        display: block;
        font-size: 0.9rem;
        font-weight: 500;
        color: #334155;
        margin-bottom: 0.3rem;
        margin-left: 0.2rem;
      }

      input {
        width: 100%;
        padding: 0.85rem 1.1rem;
        font-size: 1rem;
        background-color: #f8fafc;
        border: 1px solid #e2e8f0;
        border-radius: 40px; /* large rounded input fields */
        outline: none;
        transition:
          border 0.15s,
          box-shadow 0.15s;
      }

      input:focus {
        border-color: #2b7a4b;
        box-shadow: 0 0 0 4px rgba(43, 122, 75, 0.15);
        background-color: #ffffff;
      }

      /* checkbox row */
      .checkbox-row {
        display: flex;
        align-items: center;
        margin: 1.5rem 0 1.8rem 0;
      }

      .checkbox-row input[type="checkbox"] {
        width: 1.1rem;
        height: 1.1rem;
        margin-right: 0.6rem;
        accent-color: #2b7a4b;
        border-radius: 6px;
        flex-shrink: 0;
      }

      .checkbox-row label {
        margin-bottom: 0;
        font-weight: 400;
        color: #1e293b;
        font-size: 0.95rem;
      }

      .btn {
        width: 100%;
        background-color: #1f8b4c; /* deep green */
        border: none;
        color: white;
        font-weight: 600;
        font-size: 1.1rem;
        padding: 0.85rem 0;
        border-radius: 60px;
        cursor: pointer;
        transition:
          background-color 0.15s,
          transform 0.1s,
          box-shadow 0.15s;
        box-shadow: 0 8px 18px -6px rgba(31, 139, 76, 0.4);
        letter-spacing: 0.3px;
        border: 1px solid rgba(255, 255, 255, 0.1);
      }

      .btn:hover {
        background-color: #157a3e;
        box-shadow: 0 10px 22px -8px rgba(31, 139, 76, 0.5);
      }

      .btn:active {
        transform: scale(0.98);
        box-shadow: 0 5px 12px -6px #157a3e;
      }

      .toggle-link {
        text-align: center;
        margin-top: 1.8rem;
        font-size: 0.95rem;
        color: #475569;
      }

      .toggle-link a {
        color: #1f8b4c;
        font-weight: 600;
        text-decoration: none;
        border-bottom: 1px dotted #b6e6c9;
        transition: border 0.1s;
      }

      .toggle-link a:hover {
        border-bottom: 2px solid #1f8b4c;
      }

      /* extra spacing for register form (4 fields) */
      #registerForm .input-group:last-of-type {
        margin-bottom: 1.8rem;
      }

      /* fine tune for mobile */
      @media (max-width: 420px) {
        .auth-card {
          padding: 1.8rem 1.2rem;
        }
        h2 {
          font-size: 1.7rem;
          margin-bottom: 1.5rem;
        }
        input {
          padding: 0.8rem 1rem;
        }
      }

      /* preserve card width on very small screens */
      @media (max-width: 360px) {
        .auth-card {
          padding: 1.5rem 0.9rem;
        }
      }

      /* simple transition for hidden forms */
      .form-container {
        transition: opacity 0.18s;
      }
      .hidden {
        display: none;
      }
    </style>
  </head>
  <body>
    <div class="auth-card">
      <!-- LOGIN FORM -->
      <div id="loginForm" class="form-container">
        <h2>Please Sign In</h2>

        <div class="input-group">
          <label for="loginEmail">Username or Email</label>
          <input
            type="text"
            id="loginEmail"
            placeholder="admin or email@example.com"
            autocomplete="username"
          />
        </div>

        <div class="input-group">
          <label for="loginPassword">Password</label>
          <input
            type="password"
            id="loginPassword"
            placeholder="••••••••"
            autocomplete="current-password"
          />
        </div>

        <div class="checkbox-row">
          <input type="checkbox" id="rememberMe" />
          <label for="rememberMe">Remember Me</label>
        </div>

        <button class="btn" id="loginBtn" type="button">Login</button>

        <div class="toggle-link">
          <span>No account? </span
          ><a href="#" id="goToRegisterLink">Click here to Register</a>
        </div>
      </div>

      <!-- REGISTER FORM (initially hidden) -->
      <div id="registerForm" class="form-container hidden">
        <h2>Register</h2>

        <div class="input-group">
          <label for="regUsername">User name</label>
          <input
            type="text"
            id="regUsername"
            placeholder="alex_codes"
            autocomplete="username"
          />
        </div>

        <div class="input-group">
          <label for="regEmail">E-mail</label>
          <input
            type="email"
            id="regEmail"
            placeholder="hello@domain.com"
            autocomplete="email"
          />
        </div>

        <div class="input-group">
          <label for="regPassword">Password</label>
          <input
            type="password"
            id="regPassword"
            placeholder="create a strong one"
            autocomplete="new-password"
          />
        </div>

        <div class="input-group">
          <label for="regRePassword">Re Password</label>
          <input
            type="password"
            id="regRePassword"
            placeholder="confirm password"
            autocomplete="off"
          />
        </div>

        <button class="btn" id="registerBtn" type="button">Register</button>

        <div class="toggle-link">
          <span>Already a member? </span
          ><a href="#" id="goToLoginLink">Click here to Login</a>
        </div>
      </div>
    </div>

    <!-- minimal JavaScript: toggle forms, plus dummy button feedback -->
    <script>
      (function () {
        // get form containers
        const loginContainer = document.getElementById("loginForm");
        const registerContainer = document.getElementById("registerForm");

        // get toggle links
        const toRegisterLink = document.getElementById("goToRegisterLink");
        const toLoginLink = document.getElementById("goToLoginLink");

        // utility: show login, hide register
        function showLoginForm() {
          loginContainer.classList.remove("hidden");
          registerContainer.classList.add("hidden");
        }

        // utility: show register, hide login
        function showRegisterForm() {
          registerContainer.classList.remove("hidden");
          loginContainer.classList.add("hidden");
        }

        // event listeners for links
        toRegisterLink.addEventListener("click", function (e) {
          e.preventDefault();
          showRegisterForm();
        });

        toLoginLink.addEventListener("click", function (e) {
          e.preventDefault();
          showLoginForm();
        });

        // (optional) prevent any accidental form submit / page reload
        // and give a tiny feedback on button clicks (non‑functional demo)
        const loginBtn = document.getElementById("loginBtn");
        const registerBtn = document.getElementById("registerBtn");

        loginBtn.addEventListener("click", function () {
          handleLogin();
        });

        registerBtn.addEventListener("click", function () {
          handleRegister();
        });

        // also if someone presses Enter inside inputs, we don't want weird page reload.
        // prevent any accidental form wrapping (there is no <form> element, but still)
        const allInputs = document.querySelectorAll("input");
        allInputs.forEach((input) => {
          input.addEventListener("keydown", (e) => {
            if (e.key === "Enter") {
              e.preventDefault(); // stop any implicit form behaviour
              // optionally trigger the visible form's button
              if (!loginContainer.classList.contains("hidden")) {
                loginBtn.click();
              } else {
                registerBtn.click();
              }
            }
          });
        });

        // ensure that the initial state is correct (login visible)
        // (already login visible, register hidden – but just in case)
        showLoginForm();
      })();

      // Login handler
      async function handleLogin() {
        const loginBtn = document.getElementById("loginBtn");
        const username = document.getElementById("loginEmail").value.trim();
        const password = document.getElementById("loginPassword").value;

        if (!username || !password) {
          alert("Vui lòng nhập username/email và password");
          return;
        }

        if (loginBtn.disabled) return; // Prevent double submission

        // Disable button and show loading state
        loginBtn.disabled = true;
        const originalText = loginBtn.textContent;
        loginBtn.textContent = "Đang đăng nhập...";

        try {
          console.log("Attempting login with username:", username);

          const response = await fetch("/api/auth/login", {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
            },
            credentials: "include",
            body: JSON.stringify({
              username: username,
              password: password,
            }),
          });

          const data = await response.json();
          console.log("Login response:", data);

          if (data.success) {
            console.log("Login successful, redirecting to dashboard...");
            // Clear inputs
            document.getElementById("loginEmail").value = "";
            document.getElementById("loginPassword").value = "";
            // Redirect
            setTimeout(() => {
              window.location.href = "/dashboard";
            }, 300);
          } else {
            alert(
              data.message ||
                "Đăng nhập thất bại. Vui lòng kiểm tra username/password",
            );
            // Re-enable button
            loginBtn.disabled = false;
            loginBtn.textContent = originalText;
          }
        } catch (error) {
          console.error("Login error:", error);
          alert("Lỗi đăng nhập: " + error.message);
          // Re-enable button
          loginBtn.disabled = false;
          loginBtn.textContent = originalText;
        }
      }

      // Register handler
      async function handleRegister() {
        const registerBtn = document.getElementById("registerBtn");
        const username = document.getElementById("regUsername").value.trim();
        const email = document.getElementById("regEmail").value.trim();
        const password = document.getElementById("regPassword").value;
        const confirmPassword = document.getElementById("regRePassword").value;

        // Validation
        if (!username || !email || !password || !confirmPassword) {
          alert("Vui lòng điền đầy đủ thông tin");
          return;
        }

        if (username.length < 3) {
          alert("Username phải có ít nhất 3 ký tự");
          return;
        }

        if (password.length < 6) {
          alert("Mật khẩu phải có ít nhất 6 ký tự");
          return;
        }

        if (password !== confirmPassword) {
          alert("Mật khẩu không khớp");
          return;
        }

        // Simple email validation
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
          alert("Email không hợp lệ");
          return;
        }

        if (registerBtn.disabled) return; // Prevent double submission

        // Disable button and show loading state
        registerBtn.disabled = true;
        const originalText = registerBtn.textContent;
        registerBtn.textContent = "Đang đăng ký...";

        try {
          const response = await fetch("/api/auth/register", {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
            },
            credentials: "include",
            body: JSON.stringify({
              username: username,
              email: email,
              password: password,
              confirmPassword: confirmPassword,
            }),
          });

          const data = await response.json();
          console.log("Register response:", data);

          if (data.success) {
            alert(
              data.message ||
                "Đăng ký thành công! Chuyển hướng đến dashboard...",
            );
            // Clear inputs
            document.getElementById("regUsername").value = "";
            document.getElementById("regEmail").value = "";
            document.getElementById("regPassword").value = "";
            document.getElementById("regRePassword").value = "";
            // Redirect
            setTimeout(() => {
              window.location.href = "/dashboard";
            }, 300);
          } else {
            alert(
              data.message || "Đăng ký thất bại. Vui lòng kiểm tra thông tin.",
            );
            // Re-enable button
            registerBtn.disabled = false;
            registerBtn.textContent = originalText;
          }
        } catch (error) {
          console.error("Register error:", error);
          alert("Lỗi đăng ký: " + error.message);
          // Re-enable button
          registerBtn.disabled = false;
          registerBtn.textContent = originalText;
        }
      }
    </script>
  </body>
</html>
