// Cấu hình Firebase
const firebaseConfig = {
    apiKey: "YOUR_API_KEY",
    authDomain: "YOUR_AUTH_DOMAIN",
    projectId: "YOUR_PROJECT_ID",
    storageBucket: "YOUR_STORAGE_BUCKET",
    messagingSenderId: "YOUR_MESSAGING_SENDER_ID",
    appId: "YOUR_APP_ID"
};

firebase.initializeApp(firebaseConfig);
const auth = firebase.auth();

// Hàm đăng nhập
function login() {
    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;
    const errorMessage = document.getElementById("error-message");
    errorMessage.textContent = "";

    auth.signInWithEmailAndPassword(email, password)
        .then(() => {
            alert("Đăng nhập thành công!");
            window.location.href = "dashboard.html"; // Chuyển hướng sau khi đăng nhập
        })
        .catch(error => {
            errorMessage.textContent = "Sai tài khoản hoặc mật khẩu";
        });
}
