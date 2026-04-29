<#import "template.ftl" as layout>
<#import "passkeys.ftl" as passkeys>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??; section>
    <#if section = "header">
        ${msg("loginAccountTitle")}
    <#elseif section = "form">
        <div id="kc-form">
            <div id="kc-form-wrapper">
                <#if realm.password>
                <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post" class="hx-form">

                    <#if !usernameHidden??>
                    <div class="hx-form-group">
                        <label for="username" class="hx-label">
                            <#if !realm.loginWithEmailAllowed>${msg("username")}
                            <#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}
                            <#else>${msg("email")}</#if>
                        </label>
                        <div class="hx-input-wrap">
                            <span class="hx-input-icon">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                            </span>
                            <input tabindex="2" id="username" class="hx-input hx-input-icon-left" name="username"
                                   value="${(login.username!'')}" type="text"
                                   autofocus autocomplete="${(enableWebAuthnConditionalUI?has_content)?then('username webauthn', 'username')}"
                                   aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>"
                                   placeholder="<#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if>"
                                   dir="ltr"/>
                        </div>
                        <#if messagesPerField.existsError('username','password')>
                        <span id="input-error" class="hx-field-error" aria-live="polite">
                            ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                        </span>
                        </#if>
                    </div>
                    </#if>

                    <div class="hx-form-group">
                        <label for="password" class="hx-label">${msg("password")}</label>
                        <div class="hx-input-wrap" dir="ltr">
                            <span class="hx-input-icon">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                            </span>
                            <input tabindex="3" id="password" class="hx-input hx-input-icon-left hx-input-icon-right"
                                   name="password" type="password"
                                   autocomplete="current-password"
                                   placeholder="${msg("password")}"
                                   aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>"/>
                            <button class="hx-password-toggle" type="button"
                                    aria-label="${msg("showPassword")}"
                                    aria-controls="password"
                                    data-password-toggle tabindex="4"
                                    data-icon-show="${properties.kcFormPasswordVisibilityIconShow!}"
                                    data-icon-hide="${properties.kcFormPasswordVisibilityIconHide!}"
                                    data-label-show="${msg('showPassword')}"
                                    data-label-hide="${msg('hidePassword')}">
                                <i class="${properties.kcFormPasswordVisibilityIconShow!}" aria-hidden="true"></i>
                            </button>
                        </div>
                        <#if usernameHidden?? && messagesPerField.existsError('username','password')>
                        <span id="input-error" class="hx-field-error" aria-live="polite">
                            ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                        </span>
                        </#if>
                    </div>

                    <div class="hx-form-row hx-form-settings">
                        <#if realm.rememberMe && !usernameHidden??>
                        <label class="hx-checkbox-label">
                            <input tabindex="5" id="rememberMe" name="rememberMe" type="checkbox"
                                   class="hx-checkbox" <#if login.rememberMe??>checked</#if>>
                            <span class="hx-checkbox-custom"></span>
                            ${msg("rememberMe")}
                        </label>
                        </#if>
                        <#if realm.resetPasswordAllowed>
                        <a tabindex="6" href="${url.loginResetCredentialsUrl}" class="hx-forgot-link">
                            ${msg("doForgotPassword")}
                        </a>
                        </#if>
                    </div>

                    <div class="hx-form-actions">
                        <input type="hidden" id="id-hidden-input" name="credentialId"
                               <#if auth.selectedCredential?has_content>value="${auth.selectedCredential}"</#if>/>
                        <button tabindex="7" class="hx-btn-primary hx-btn-full" name="login" id="kc-login" type="submit">
                            ${msg("doLogIn")}
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>
                        </button>
                    </div>
                </form>
                </#if>
            </div>
        </div>
        <@passkeys.conditionalUIData />
        <script type="module" src="${url.resourcesPath}/js/passwordVisibility.js"></script>
    <#elseif section = "info">
        <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
        <div class="hx-register-prompt">
            <span>${msg("noAccount")}</span>
            <a tabindex="8" href="${url.registrationUrl}" class="hx-link hx-link-strong">
                ${msg("doRegister")}
            </a>
        </div>
        </#if>
    <#elseif section = "socialProviders">
        <#if realm.password && social?? && social.providers?has_content>
        <div class="hx-social-section">
            <div class="hx-divider"><span>${msg("identity-provider-login-label")}</span></div>
            <ul class="hx-social-list <#if social.providers?size gt 3>hx-social-list-grid</#if>">
                <#list social.providers as p>
                <li>
                    <a data-once-link
                       data-disabled-class="${properties.kcFormSocialAccountListButtonDisabledClass!}"
                       id="social-${p.alias}"
                       class="hx-social-btn <#if social.providers?size gt 3>hx-social-grid-item</#if>"
                       type="button" href="${p.loginUrl}">
                        <#if p.iconClasses?has_content>
                        <i class="${properties.kcCommonLogoIdP!} ${p.iconClasses!}" aria-hidden="true"></i>
                        <span>${p.displayName!}</span>
                        <#else>
                        <span>${p.displayName!}</span>
                        </#if>
                    </a>
                </li>
                </#list>
            </ul>
        </div>
        </#if>
    </#if>
</@layout.registrationLayout>
