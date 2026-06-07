<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FPT Education Learning Materials</title>
    <script src="https://accounts.google.com/gsi/client" async defer></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #fff;
            color: #333;
        }

        /* ---- Tiêu đề ---- */
        .page-title {
            text-align: center;
            padding: 28px 20px 22px;
            font-size: 28px;
            font-weight: bold;
            color: #111;
        }

        /* ---- Alert ---- */
        .alert-message {
            background: #e8f5e9;
            border: 1px solid #a5d6a7;
            color: #2e7d32;
            padding: 10px 16px;
            border-radius: 4px;
            font-size: 14px;
            text-align: center;
            margin: 0 60px 16px;
        }
        .alert-message.error {
            background: #fff3cd;
            border-color: #ffc107;
            color: #856404;
        }

        /* ---- Layout 3 cột ---- */
        .main-container {
            display: flex;
            flex-direction: row;
            justify-content: center;
            align-items: flex-start;
            max-width: 1000px;
            margin: 0 auto;
            padding: 0 40px 50px 40px;
            gap: 0;
        }

        /* ---- Cột guest ---- */
        .guest-section {
            flex: 1;
            min-width: 0;
            max-width: 280px;
            padding: 0 24px;
            text-align: center;
        }

        .guest-section h2 {
            font-size: 17px;
            font-weight: bold;
            color: #111;
            margin-bottom: 20px;
            line-height: 1.45;
            min-height: 54px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Nút cam */
        .guest-section form { margin-bottom: 10px; }
        .guest-section form:last-child { margin-bottom: 0; }

        .btn-feature {
            display: block;
            width: 100%;
            padding: 11px 8px;
            background: #f0883e;
            color: #fff;
            font-size: 13px;
            font-weight: bold;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-align: center;
            line-height: 1.3;
            transition: background 0.2s;
        }
        .btn-feature:hover { background: #d97630; }

        /* ---- Divider dọc ---- */
        .divider {
            width: 1px;
            background: #ddd;
            align-self: stretch;
            flex-shrink: 0;
            margin: 0 8px;
        }

        /* ---- Sign in ---- */
        .signin-section {
            flex: 0 0 260px;
            padding: 0 0 0 28px;
        }

        .signin-section h2 {
            font-size: 21px;
            font-weight: bold;
            color: #111;
            text-align: center;
            margin-bottom: 10px;
        }

        .signin-section .s-label {
            font-size: 13px;
            color: #333;
            display: block;
            margin-bottom: 5px;
        }

        .select-edu {
            width: 100%;
            padding: 7px 10px;
            font-size: 13px;
            border: 1px solid #bbb;
            border-radius: 4px;
            color: #444;
            background: #fff;
            cursor: pointer;
            margin-bottom: 16px;
        }

        .gg-label {
            font-size: 13px;
            color: #333;
            text-align: center;
            display: block;
            margin-bottom: 8px;
        }

        /* Nút Google trắng */
        .btn-google {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            padding: 9px 12px;
            background: #fff;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 13.5px;
            color: #444;
            cursor: pointer;
            margin-bottom: 16px;
            transition: background 0.15s, box-shadow 0.15s;
        }
        .btn-google:hover { background: #f5f5f5; box-shadow: 0 1px 4px rgba(0,0,0,.18); }
        .google-icon { width: 18px; height: 18px; flex-shrink: 0; }

        .feid-label {
            font-size: 12.5px;
            color: #444;
            text-align: center;
            display: block;
            margin-bottom: 8px;
            line-height: 1.5;
        }

        /* Nút FEID xanh */
        .btn-feid {
            display: block;
            width: 100%;
            padding: 10px 14px;
            background: #1a73e8;
            color: #fff;
            font-size: 14px;
            font-weight: bold;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-align: center;
            margin-bottom: 12px;
            transition: background 0.2s;
        }
        .btn-feid:hover { background: #1558b0; }

        /* Link xanh */
        .link-btn {
            display: block;
            text-align: center;
            color: #1a73e8;
            font-size: 13px;
            background: none;
            border: none;
            cursor: pointer;
            width: 100%;
            padding: 3px 0;
            margin-bottom: 4px;
            text-decoration: none;
        }
        .link-btn:hover { text-decoration: underline; color: #0d47a1; }

        /* ---- Google One Tap hidden div ---- */
        #g_id_onload { display: none; }

        /* =====================
           Modal (fallback)
           ===================== */
        .modal-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,.5);
            z-index: 999;
            justify-content: center;
            align-items: center;
        }
        .modal-overlay.active { display: flex; }
        .modal-box {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 24px rgba(0,0,0,.28);
            width: 380px; max-width: 95vw;
            padding: 32px 32px 24px;
            position: relative;
            text-align: center;
        }
        .modal-close {
            position: absolute; top: 10px; right: 14px;
            font-size: 22px; color: #777; cursor: pointer;
            background: none; border: none;
        }
        .modal-close:hover { color: #333; }
        .modal-title { font-size: 22px; font-weight: normal; color: #202124; margin: 10px 0 6px; }
        .modal-sub   { font-size: 14px; color: #5f6368; margin-bottom: 20px; }
        .modal-input-group { text-align: left; margin-bottom: 16px; }
        .modal-input-group label { font-size: 13px; color: #444; display: block; margin-bottom: 4px; }
        .modal-input {
            width: 100%; padding: 10px 12px; font-size: 14px;
            border: 1px solid #dadce0; border-radius: 4px;
            outline: none; transition: border-color .2s;
        }
        .modal-input:focus { border-color: #1a73e8; box-shadow: 0 0 0 2px rgba(26,115,232,.2); }
        .modal-input.err   { border-color: #d93025; }
        .modal-err-text    { color: #d93025; font-size: 12px; margin-top: 4px; display: none; }
        .modal-err-text.show { display: block; }
        .modal-btn {
            width: 100%; padding: 10px; background: #1a73e8; color: #fff;
            font-size: 14px; font-weight: bold; border: none; border-radius: 4px;
            cursor: pointer; margin-bottom: 12px; transition: background .2s;
        }
        .modal-btn:hover { background: #1558b0; }
        .modal-back {
            font-size: 13px; color: #1a73e8; cursor: pointer;
            background: none; border: none; display: block; margin-bottom: 16px;
        }
        .modal-back:hover { text-decoration: underline; }
        .modal-hr { border: none; border-top: 1px solid #e0e0e0; margin: 0 -32px 14px; }
        .modal-note { font-size: 12px; color: #5f6368; }
        .spinner {
            width: 30px; height: 30px;
            border: 3px solid #e0e0e0; border-top-color: #1a73e8;
            border-radius: 50%; animation: spin .8s linear infinite;
            margin: 12px auto 0;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        /* ---- Responsive ---- */
        @media (max-width: 700px) {
            .main-container { flex-direction: column; align-items: center; padding: 16px; gap: 20px; }
            .guest-section  { max-width: 100%; width: 100%; padding: 0; }
            .guest-section h2 { min-height: auto; }
            .divider        { width: 100%; height: 1px; margin: 0; }
            .signin-section { flex: none; width: 100%; padding: 0; }
            .page-title     { font-size: 22px; }
            .alert-message  { margin: 0 16px 14px; }
        }
    </style>
</head>
<body>

<%-- Tiêu đề --%>
<h1 class="page-title">FPT Education Learning Materials</h1>

<%-- Thông báo --%>
<c:if test="${not empty message}">
    <div class="alert-message ${not empty messageType ? messageType : ''}">
        ${message}
    </div>
</c:if>

<div class="main-container">

    <%-- === Cột 1: FPT Schools === --%>
    <div class="guest-section">
        <h2>Guest's features of FPT Schools</h2>

        <form action="${pageContext.request.contextPath}/curriculum" method="get">
            <button class="btn-feature" type="submit">View Curriculums and Syllabi</button>
        </form>
        <form action="${pageContext.request.contextPath}/learningpath" method="get">
            <button class="btn-feature" type="submit">Show Learning Path of a Subject</button>
        </form>
        <form action="${pageContext.request.contextPath}/prerequisite" method="get">
            <button class="btn-feature" type="submit">A subject is the pre-requisite of</button>
        </form>
    </div>

    <div class="divider"></div>

    <%-- === Cột 2: FPT University === --%>
    <div class="guest-section">
        <h2>Guest's features of FPT University</h2>

        <form action="${pageContext.request.contextPath}/syllabus" method="get">
            <button class="btn-feature" type="submit">View Curricula and Syllabi</button>
        </form>
        <form action="${pageContext.request.contextPath}/learningpath" method="get">
            <button class="btn-feature" type="submit">Show Learning Path of a Subject</button>
        </form>
        <form action="${pageContext.request.contextPath}/prerequisite" method="get">
            <button class="btn-feature" type="submit">A subject is the pre-requisite of</button>
        </form>
    </div>

    <div class="divider"></div>

    <%-- === Cột 3: Sign In === --%>
    <div class="signin-section">
        <h2>Sign in</h2>

        <span class="s-label">Select Education Level:</span>
        <form action="${pageContext.request.contextPath}/login" method="post" id="eduForm">
            <select class="select-edu" name="educationLevel"
                    onchange="document.getElementById('eduForm').submit()">
                <option value="" disabled selected>Select Education Level</option>
                <option value="university" <c:if test="${selectedLevel=='university'}">selected</c:if>>FPT University</option>
                <option value="schools"    <c:if test="${selectedLevel=='schools'}">selected</c:if>>FPT Schools</option>
                <option value="college"    <c:if test="${selectedLevel=='college'}">selected</c:if>>FPT College</option>
            </select>
            <input type="hidden" name="action" value="selectLevel">
        </form>

        <span class="gg-label">Sign in using @fpt.edu.vn:</span>
        <button type="button" class="btn-google" id="btnGoogle" onclick="startGoogleLogin()">
            <svg class="google-icon" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
                <path fill="#EA4335" d="M24 9.5c3.14 0 5.95 1.08 8.17 2.85l6.1-6.1C34.46 3 29.5 1 24 1 14.72 1 6.82 6.48 3.18 14.27l7.1 5.52C12.01 13.59 17.53 9.5 24 9.5z"/>
                <path fill="#4285F4" d="M46.52 24.5c0-1.64-.15-3.22-.42-4.75H24v9h12.7c-.55 2.93-2.2 5.42-4.68 7.1l7.3 5.67C43.18 37.56 46.52 31.5 46.52 24.5z"/>
                <path fill="#FBBC05" d="M10.28 28.79A14.56 14.56 0 0 1 9.5 24c0-1.66.29-3.27.78-4.79l-7.1-5.52A23.93 23.93 0 0 0 0 24c0 3.87.92 7.52 2.55 10.74l7.73-5.95z"/>
                <path fill="#34A853" d="M24 47c5.5 0 10.12-1.82 13.49-4.93l-7.3-5.67c-1.82 1.22-4.15 1.95-6.19 1.95-6.47 0-11.99-4.09-13.72-9.79l-7.73 5.95C6.82 41.52 14.72 47 24 47z"/>
            </svg>
            Đăng nhập bằng Google
        </button>

        <span class="feid-label">Với sinh viên từ K19 đăng nhập với FEID</span>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <input type="hidden" name="action" value="feid">
            <button type="submit" class="btn-feid">Login with FEID</button>
        </form>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <input type="hidden" name="action" value="syllabus">
            <button type="submit" class="link-btn">Sign in for Syllabus Reviewer/Designer</button>
        </form>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <input type="hidden" name="action" value="alumni">
            <button type="submit" class="link-btn">Sign in for Alumni</button>
        </form>
    </div>

</div><%-- end main-container --%>


<%-- ===== Google One Tap (tự động nếu có client ID thật) ===== --%>
<div id="g_id_onload"
     data-client_id="YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com"
     data-callback="handleGoogleCredential"
     data-auto_prompt="false">
</div>

<%-- Form POST credential lên server --%>
<form id="gForm" action="${pageContext.request.contextPath}/login" method="post" style="display:none">
    <input type="hidden" name="action"     value="google">
    <input type="hidden" name="credential" id="gCredential">
</form>

<%-- ===== Modal fallback (khi chưa có client ID thật) ===== --%>
<div class="modal-overlay" id="modalOverlay" onclick="if(event.target===this)closeModal()">
    <div class="modal-box">
        <button class="modal-close" onclick="closeModal()">&times;</button>

        <%-- Logo Google --%>
        <div style="margin-bottom:6px;">
            <svg viewBox="0 0 75 24" width="75" height="24" xmlns="http://www.w3.org/2000/svg">
                <path fill="#4285F4" d="M17.9 10.9C17.9 10.4 17.9 10 17.8 9.6H9.1v2.6h4.9c-.2 1.1-.9 2-1.9 2.6v2.2h3.1c1.8-1.7 2.8-4.1 2.7-6.1z"/>
                <path fill="#34A853" d="M9.1 18c2.4 0 4.5-.8 6-2.2l-3.1-2.2c-.8.6-1.8.9-2.9.9-2.3 0-4.2-1.5-4.9-3.6H1v2.3C2.5 16.1 5.6 18 9.1 18z"/>
                <path fill="#FBBC05" d="M4.2 10.9c-.2-.6-.3-1.2-.3-1.9s.1-1.3.3-1.9V4.8H1C.4 6 0 7.4 0 9s.4 3 1 4.2l3.2-2.3z"/>
                <path fill="#EA4335" d="M9.1 3.6c1.3 0 2.5.4 3.4 1.3l2.5-2.5C13.5.9 11.4 0 9.1 0 5.6 0 2.5 1.9 1 4.8l3.2 2.3c.7-2.1 2.6-3.5 4.9-3.5z"/>
                <text x="20" y="17" font-family="Arial" font-size="13" fill="#757575">oogle</text>
            </svg>
        </div>

        <%-- Step 1: email --%>
        <div id="s1">
            <h2 class="modal-title">Đăng nhập</h2>
            <p class="modal-sub">Dùng tài khoản Google của bạn</p>
            <div class="modal-input-group">
                <label>Email hoặc số điện thoại</label>
                <input type="email" id="mEmail" class="modal-input" placeholder="email@fpt.edu.vn"
                       onkeydown="if(event.key==='Enter')nextStep()">
                <div class="modal-err-text" id="eErr">Vui lòng nhập email hợp lệ</div>
            </div>
            <button class="modal-btn" onclick="nextStep()">Tiếp theo</button>
            <hr class="modal-hr">
            <p class="modal-note">Không phải máy tính của bạn? Dùng chế độ ẩn danh.</p>
        </div>

        <%-- Step 2: password --%>
        <div id="s2" style="display:none">
            <h2 class="modal-title">Chào mừng</h2>
            <p class="modal-sub" id="mEmailShow" style="font-weight:bold;color:#202124;"></p>
            <div class="modal-input-group">
                <label>Nhập mật khẩu</label>
                <input type="password" id="mPwd" class="modal-input" placeholder="Mật khẩu"
                       onkeydown="if(event.key==='Enter')doLogin()">
                <div class="modal-err-text" id="pErr">Vui lòng nhập mật khẩu</div>
            </div>
            <button class="modal-btn" onclick="doLogin()">Đăng nhập</button>
            <button class="modal-back" onclick="backStep()">← Quay lại</button>
            <hr class="modal-hr">
            <p class="modal-note">Tài khoản phải là @fpt.edu.vn</p>
        </div>

        <%-- Loading --%>
        <div id="s3" style="display:none;padding:20px 0;text-align:center;">
            <p style="color:#5f6368;font-size:14px;">Đang xác thực...</p>
            <div class="spinner"></div>
        </div>
    </div>
</div>

<%-- Form POST email/password --%>
<form id="pwForm" action="${pageContext.request.contextPath}/login" method="post" style="display:none">
    <input type="hidden" name="action"         value="google">
    <input type="hidden" name="googleEmail"    id="pEmail">
    <input type="hidden" name="googlePassword" id="pPwd">
</form>

<script>
var CLIENT_ID = document.getElementById('g_id_onload').dataset.client_id || '';
var HAS_REAL_CLIENT = CLIENT_ID && CLIENT_ID.indexOf('YOUR_GOOGLE_CLIENT_ID') === -1;

function startGoogleLogin() {
    if (HAS_REAL_CLIENT && typeof google !== 'undefined') {
        // Mở popup Google OAuth thật
        google.accounts.id.initialize({
            client_id: CLIENT_ID,
            callback : handleGoogleCredential,
            ux_mode  : 'popup'
        });
        google.accounts.id.prompt(function(notification){
            if (notification.isSkippedMoment() || notification.isDismissedMoment()) {
                // nếu prompt bị block, fallback sang modal
                openModal();
            }
        });
    } else {
        // Chưa có client ID → dùng modal giả lập
        openModal();
    }
}

function handleGoogleCredential(resp) {
    document.getElementById('gCredential').value = resp.credential;
    document.getElementById('gForm').submit();
}

// Modal
function openModal() {
    document.getElementById('modalOverlay').classList.add('active');
    document.getElementById('s1').style.display = 'block';
    document.getElementById('s2').style.display = 'none';
    document.getElementById('s3').style.display = 'none';
    var e = document.getElementById('mEmail'); e.value=''; e.classList.remove('err');
    document.getElementById('eErr').classList.remove('show');
    setTimeout(function(){ e.focus(); }, 80);
}
function closeModal() {
    document.getElementById('modalOverlay').classList.remove('active');
}
document.addEventListener('keydown', function(e){ if(e.key==='Escape') closeModal(); });

function nextStep() {
    var email = document.getElementById('mEmail').value.trim();
    if (!email || !email.includes('@')) {
        document.getElementById('mEmail').classList.add('err');
        document.getElementById('eErr').classList.add('show');
        return;
    }
    document.getElementById('mEmail').classList.remove('err');
    document.getElementById('eErr').classList.remove('show');
    document.getElementById('s1').style.display = 'none';
    document.getElementById('s2').style.display = 'block';
    document.getElementById('mEmailShow').textContent = email;
    var p = document.getElementById('mPwd'); p.value=''; p.classList.remove('err');
    document.getElementById('pErr').classList.remove('show');
    setTimeout(function(){ p.focus(); }, 80);
}
function backStep() {
    document.getElementById('s2').style.display = 'none';
    document.getElementById('s1').style.display = 'block';
    setTimeout(function(){ document.getElementById('mEmail').focus(); }, 80);
}
function doLogin() {
    var pwd = document.getElementById('mPwd').value;
    if (!pwd) {
        document.getElementById('mPwd').classList.add('err');
        document.getElementById('pErr').classList.add('show');
        return;
    }
    document.getElementById('s2').style.display = 'none';
    document.getElementById('s3').style.display = 'block';
    document.getElementById('pEmail').value = document.getElementById('mEmail').value.trim();
    document.getElementById('pPwd').value   = pwd;
    document.getElementById('pwForm').submit();
}
</script>
</body>
</html>
