<#macro emailLayout>
<!DOCTYPE html>
<html lang="${locale.language}" dir="${(ltr)?then('ltr','rtl')}">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Hexalyte Auth System</title>
  <style>
    body{margin:0;padding:0;background:#0d0f1a;font-family:'Segoe UI',Arial,sans-serif;}
    .hx-email-wrapper{max-width:560px;margin:0 auto;padding:40px 16px;}
    .hx-email-header{text-align:center;padding:32px 0 20px;}
    .hx-logo-row{display:inline-flex;align-items:center;gap:12px;}
    .hx-logo-box{width:44px;height:44px;background:linear-gradient(135deg,#6c3fe0,#3b82f6);border-radius:10px;display:inline-flex;align-items:center;justify-content:center;}
    .hx-logo-box svg{display:block;}
    .hx-brand-col{display:inline-flex;flex-direction:column;text-align:left;}
    .hx-brand-name{font-size:20px;font-weight:700;background:linear-gradient(135deg,#6c3fe0,#3b82f6);-webkit-background-clip:text;-webkit-text-fill-color:transparent;line-height:1.2;}
    .hx-brand-sub{font-size:10px;letter-spacing:.12em;text-transform:uppercase;color:#5c6485;line-height:1;}
    .hx-card{background:#12162a;border:1px solid rgba(255,255,255,.08);border-radius:16px;padding:36px 40px;color:#e2e6ff;}
    .hx-card h2{font-size:20px;font-weight:700;color:#f0f2ff;margin:0 0 16px;}
    .hx-card p{font-size:15px;line-height:1.7;color:#9ba3c5;margin:0 0 20px;}
    .hx-btn{display:inline-block;padding:13px 32px;background:linear-gradient(135deg,#6c3fe0,#3b82f6);color:#fff;text-decoration:none;border-radius:8px;font-weight:600;font-size:15px;letter-spacing:.01em;margin:8px 0 20px;}
    .hx-divider{height:1px;background:rgba(255,255,255,.07);margin:24px 0;}
    .hx-footer{text-align:center;padding:20px 0 8px;font-size:12px;color:#3d4566;}
    .hx-footer a{color:#5c6485;text-decoration:none;}
    .hx-link-plain{word-break:break-all;color:#818cf8;font-size:13px;}
  </style>
</head>
<body>
  <div class="hx-email-wrapper">
    <div class="hx-email-header">
      <div class="hx-logo-row">
        <div class="hx-logo-box">
          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 48 48" fill="none">
            <polygon points="24,4 42,14 42,34 24,44 6,34 6,14" stroke="white" stroke-width="2.5" fill="none"/>
            <path d="M16 16 L16 32 M16 24 L32 24 M32 16 L32 32" stroke="white" stroke-width="3" stroke-linecap="round"/>
          </svg>
        </div>
        <div class="hx-brand-col">
          <span class="hx-brand-name">Hexalyte</span>
          <span class="hx-brand-sub">Auth System</span>
        </div>
      </div>
    </div>
    <div class="hx-card">
      <#nested>
    </div>
    <div class="hx-footer">
      <p>&copy; ${.now?string('yyyy')} Hexalyte Auth System &mdash; Secure Authentication Platform</p>
      <p>You received this email because an action was taken on your account.</p>
    </div>
  </div>
</body>
</html>
</#macro>
