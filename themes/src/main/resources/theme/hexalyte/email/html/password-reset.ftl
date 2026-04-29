<#import "template.ftl" as layout>
<@layout.emailLayout>
  <h2>Reset your password</h2>
  <p>Hi there,</p>
  <p>Someone requested a password reset for your <strong>Hexalyte Auth System</strong> account. If this was you, click the button below to set a new password. This link expires in <strong>${linkExpirationFormatter(linkExpiration)}</strong>.</p>
  <div style="text-align:center;">
    <a href="${link}" class="hx-btn">Reset Password</a>
  </div>
  <div class="hx-divider"></div>
  <p style="font-size:13px;color:#5c6485;">If the button doesn&rsquo;t work, copy and paste this link into your browser:</p>
  <p class="hx-link-plain">${link}</p>
  <p style="font-size:13px;color:#5c6485;margin-top:16px;">If you did not request a password reset, you can safely ignore this email &mdash; your password will not be changed.</p>
</@layout.emailLayout>
