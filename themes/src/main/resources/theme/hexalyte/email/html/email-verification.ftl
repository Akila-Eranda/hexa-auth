<#import "template.ftl" as layout>
<@layout.emailLayout>
  <h2>Verify your email address</h2>
  <p>Hi there,</p>
  <p>Thank you for signing up for <strong>Hexalyte Auth System</strong>. Please verify your email address to activate your account. This link expires in <strong>${linkExpirationFormatter(linkExpiration)}</strong>.</p>
  <div style="text-align:center;">
    <a href="${link}" class="hx-btn">Verify Email Address</a>
  </div>
  <div class="hx-divider"></div>
  <p style="font-size:13px;color:#5c6485;">If the button doesn&rsquo;t work, copy and paste this link into your browser:</p>
  <p class="hx-link-plain">${link}</p>
  <p style="font-size:13px;color:#5c6485;margin-top:16px;">If you did not create an account, please ignore this email.</p>
</@layout.emailLayout>
