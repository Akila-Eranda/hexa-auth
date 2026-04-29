<#import "template.ftl" as layout>
<#import "user-profile-commons.ftl" as userProfileCommons>
<#import "register-commons.ftl" as registerCommons>
<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
    <#if section = "header">
        <#if messageHeader??>${kcSanitize(msg("${messageHeader}"))?no_esc}
        <#else>${msg("registerTitle")}</#if>
    <#elseif section = "form">
        <form id="kc-register-form" class="hx-form" action="${url.registrationAction}" method="post">

            <@userProfileCommons.userProfileFormFields; callback, attribute>
                <#if callback = "afterField">
                    <#if passwordRequired?? && (attribute.name == 'username' || (attribute.name == 'email' && realm.registrationEmailAsUsername))>

                    <div class="hx-form-group">
                        <label for="password" class="hx-label">
                            ${msg("password")} <span class="hx-required-star">*</span>
                        </label>
                        <div class="hx-input-wrap" dir="ltr">
                            <span class="hx-input-icon">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                            </span>
                            <input type="password" id="password"
                                   class="hx-input hx-input-icon-left hx-input-icon-right"
                                   name="password" autocomplete="new-password"
                                   placeholder="${msg("password")}"
                                   aria-invalid="<#if messagesPerField.existsError('password','password-confirm')>true</#if>"/>
                            <button class="hx-password-toggle" type="button"
                                    aria-label="${msg('showPassword')}"
                                    aria-controls="password" data-password-toggle
                                    data-icon-show="${properties.kcFormPasswordVisibilityIconShow!}"
                                    data-icon-hide="${properties.kcFormPasswordVisibilityIconHide!}"
                                    data-label-show="${msg('showPassword')}"
                                    data-label-hide="${msg('hidePassword')}">
                                <i class="${properties.kcFormPasswordVisibilityIconShow!}" aria-hidden="true"></i>
                            </button>
                        </div>
                        <#if messagesPerField.existsError('password')>
                        <span id="input-error-password" class="hx-field-error" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('password'))?no_esc}
                        </span>
                        </#if>
                    </div>

                    <div class="hx-form-group">
                        <label for="password-confirm" class="hx-label">
                            ${msg("passwordConfirm")} <span class="hx-required-star">*</span>
                        </label>
                        <div class="hx-input-wrap" dir="ltr">
                            <span class="hx-input-icon">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                            </span>
                            <input type="password" id="password-confirm"
                                   class="hx-input hx-input-icon-left hx-input-icon-right"
                                   name="password-confirm" autocomplete="new-password"
                                   placeholder="${msg("passwordConfirm")}"
                                   aria-invalid="<#if messagesPerField.existsError('password-confirm')>true</#if>"/>
                            <button class="hx-password-toggle" type="button"
                                    aria-label="${msg('showPassword')}"
                                    aria-controls="password-confirm" data-password-toggle
                                    data-icon-show="${properties.kcFormPasswordVisibilityIconShow!}"
                                    data-icon-hide="${properties.kcFormPasswordVisibilityIconHide!}"
                                    data-label-show="${msg('showPassword')}"
                                    data-label-hide="${msg('hidePassword')}">
                                <i class="${properties.kcFormPasswordVisibilityIconShow!}" aria-hidden="true"></i>
                            </button>
                        </div>
                        <#if messagesPerField.existsError('password-confirm')>
                        <span id="input-error-password-confirm" class="hx-field-error" aria-live="polite">
                            ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
                        </span>
                        </#if>
                    </div>
                    </#if>
                </#if>
            </@userProfileCommons.userProfileFormFields>

            <@registerCommons.termsAcceptance/>

            <#if recaptchaRequired?? && (recaptchaVisible!false)>
            <div class="hx-form-group">
                <div class="g-recaptcha" data-size="compact" data-sitekey="${recaptchaSiteKey}" data-action="${recaptchaAction}"></div>
            </div>
            </#if>

            <div class="hx-form-actions">
                <#if recaptchaRequired?? && !(recaptchaVisible!false)>
                <script>
                    function onSubmitRecaptcha(token) {
                        document.getElementById("kc-register-form").requestSubmit();
                    }
                </script>
                <button class="hx-btn-primary hx-btn-full g-recaptcha"
                        data-sitekey="${recaptchaSiteKey}"
                        data-callback='onSubmitRecaptcha'
                        data-action='${recaptchaAction}'
                        type="submit">
                    ${msg("doRegister")}
                </button>
                <#else>
                <button class="hx-btn-primary hx-btn-full" type="submit">
                    ${msg("doRegister")}
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>
                </button>
                </#if>
            </div>

            <div class="hx-register-prompt">
                <span>${msg("alreadyHaveAccount")?no_esc}</span>
                <a href="${url.loginUrl}" class="hx-link hx-link-strong">${msg("backToLogin")}</a>
            </div>
        </form>
        <script type="module" src="${url.resourcesPath}/js/passwordVisibility.js"></script>
    </#if>
</@layout.registrationLayout>
