<#import "footer.ftl" as loginFooter>
<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false>
<!DOCTYPE html>
<html class="${properties.kcHtmlClass!}" lang="${lang}"<#if realm.internationalizationEnabled> dir="${(locale.rtl)?then('rtl','ltr')}"</#if>>

<head>
    <meta charset="utf-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <#if properties.meta?has_content>
        <#list properties.meta?split(' ') as meta>
            <meta name="${meta?split('==')[0]}" content="${meta?split('==')[1]}"/>
        </#list>
    </#if>
    <title>${title!} - Hexalyte Auth System</title>
    <link rel="icon" href="${url.resourcesPath}/img/favicon.svg" type="image/svg+xml" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <#if properties.stylesCommon?has_content>
        <#list properties.stylesCommon?split(' ') as style>
            <link href="${url.resourcesCommonPath}/${style}" rel="stylesheet" />
        </#list>
    </#if>
    <#if properties.styles?has_content>
        <#list properties.styles?split(' ') as style>
            <link href="${url.resourcesPath}/${style}" rel="stylesheet" />
        </#list>
    </#if>
    <#if properties.scripts?has_content>
        <#list properties.scripts?split(' ') as script>
            <script src="${url.resourcesPath}/${script}" type="text/javascript"></script>
        </#list>
    </#if>
    <script type="importmap">
        {
            "imports": {
                "rfc4648": "${url.resourcesCommonPath}/vendor/rfc4648/rfc4648.js"
            }
        }
    </script>
    <script src="${url.resourcesPath}/js/menu-button-links.js" type="module"></script>
    <#if scripts??>
        <#list scripts as script>
            <script src="${script}" type="text/javascript"></script>
        </#list>
    </#if>
    <script type="module">
        <#outputformat "JavaScript">
        import { startSessionPolling } from ${(url.resourcesPath + "/js/authChecker.js")?c};
        startSessionPolling(${url.ssoLoginInOtherTabsUrl?c});
        </#outputformat>
    </script>
    <script type="module">
        document.addEventListener("click", (event) => {
            const link = event.target.closest("a[data-once-link]");
            if (!link) return;
            if (link.getAttribute("aria-disabled") === "true") {
                event.preventDefault();
                return;
            }
            const { disabledClass } = link.dataset;
            if (disabledClass) {
                link.classList.add(...disabledClass.trim().split(/\s+/));
            }
            link.setAttribute("role", "link");
            link.setAttribute("aria-disabled", "true");
        });
    </script>
    <#if authenticationSession??>
        <script type="module">
            <#outputformat "JavaScript">
            import { checkAuthSession } from ${(url.resourcesPath + "/js/authChecker.js")?c};
            checkAuthSession(${authenticationSession.authSessionIdHash?c});
            </#outputformat>
        </script>
    </#if>
</head>

<body class="${properties.kcBodyClass!}" data-page-id="login-${pageId}">
<div class="hx-page-wrapper">

    <!-- Background decoration -->
    <div class="hx-bg-decoration">
        <div class="hx-bg-orb hx-bg-orb-1"></div>
        <div class="hx-bg-orb hx-bg-orb-2"></div>
        <div class="hx-bg-orb hx-bg-orb-3"></div>
    </div>

    <div class="hx-container">
        <!-- Brand header -->
        <div class="hx-brand">
            <img src="${url.resourcesPath}/img/logo.svg" alt="Hexalyte Innovation" class="hx-logo-full" />
        </div>

        <!-- Auth card -->
        <div class="hx-card">

            <!-- Language selector -->
            <#if realm.internationalizationEnabled && locale.supported?size gt 1>
            <div class="hx-locale-wrap" id="kc-locale">
                <div id="kc-locale-dropdown" class="menu-button-links ${properties.kcLocaleDropDownClass!}">
                    <button tabindex="1" id="kc-current-locale-link"
                            aria-label="${msg("languages")}"
                            aria-haspopup="true" aria-expanded="false"
                            aria-controls="language-switch1"
                            class="hx-locale-btn">
                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
                        ${locale.current}
                        <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="6 9 12 15 18 9"/></svg>
                    </button>
                    <ul role="menu" tabindex="-1"
                        aria-labelledby="kc-current-locale-link"
                        id="language-switch1"
                        class="${properties.kcLocaleListClass!} hx-locale-list">
                        <#assign i = 1>
                        <#list locale.supported as l>
                        <li class="${properties.kcLocaleListItemClass!}" role="none">
                            <a role="menuitem" id="language-${i}" class="${properties.kcLocaleItemClass!} hx-locale-item" href="${l.url}">${l.label}</a>
                        </li>
                        <#assign i++>
                        </#list>
                    </ul>
                </div>
            </div>
            </#if>

            <!-- Card header -->
            <div class="hx-card-header">
                <#if !(auth?has_content && auth.showUsername() && !auth.showResetCredentials())>
                    <#if displayRequiredFields>
                        <div class="hx-required-note">
                            <span class="hx-required-star">*</span> ${msg("requiredFields")}
                        </div>
                    </#if>
                    <h1 class="hx-page-title"><#nested "header"></h1>
                <#else>
                    <#if displayRequiredFields>
                        <div class="hx-required-note">
                            <span class="hx-required-star">*</span> ${msg("requiredFields")}
                        </div>
                    </#if>
                    <#nested "show-username">
                    <div id="kc-username" class="hx-username-row">
                        <label id="kc-attempted-username" class="hx-attempted-user">${auth.attemptedUsername}</label>
                        <a id="reset-login" href="${url.loginRestartFlowUrl}" aria-label="${msg("restartLoginTooltip")}" class="hx-reset-link">
                            <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="1 4 1 10 7 10"/><path d="M3.51 15a9 9 0 1 0 .49-3.63"/></svg>
                            ${msg("restartLoginTooltip")}
                        </a>
                    </div>
                </#if>
            </div>

            <!-- Card body -->
            <div class="hx-card-body">

                <#if displayMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
                <div class="hx-alert hx-alert-${message.type}">
                    <span class="hx-alert-icon">
                        <#if message.type = 'success'>
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"/></svg>
                        </#if>
                        <#if message.type = 'warning'>
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                        </#if>
                        <#if message.type = 'error'>
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
                        </#if>
                        <#if message.type = 'info'>
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                        </#if>
                    </span>
                    <span class="hx-alert-text">${kcSanitize(message.summary)?no_esc}</span>
                </div>
                </#if>

                <#nested "form">

                <#if auth?has_content && auth.showTryAnotherWayLink()>
                <form id="kc-select-try-another-way-form" action="${url.loginAction}" method="post" class="hx-try-another-way">
                    <input type="hidden" name="tryAnotherWay" value="on"/>
                    <a href="#" id="try-another-way" class="hx-link"
                       onclick="document.forms['kc-select-try-another-way-form'].requestSubmit();return false;">
                       ${msg("doTryAnotherWay")}
                    </a>
                </form>
                </#if>

                <#if switchOrganizationEnabled?? && switchOrganizationEnabled>
                <form id="kc-switch-organization-form" action="${url.loginAction}" method="post">
                    <input type="hidden" name="switchOrganization" value="true"/>
                    <a href="#" id="switch-organization" class="hx-link"
                       onclick="document.forms['kc-switch-organization-form'].requestSubmit();return false;">
                       ${msg("doSwitchOrganization")}
                    </a>
                </form>
                </#if>

                <#nested "socialProviders">

                <#if displayInfo>
                <div class="hx-info-section">
                    <#nested "info">
                </div>
                </#if>
            </div>

            <@loginFooter.content/>
        </div>

        <!-- Footer -->
        <div class="hx-page-footer">
            <span>&copy; ${.now?string('yyyy')} Hexalyte Auth System &mdash; Secure Authentication</span>
        </div>
    </div>
</div>
</body>
</html>
</#macro>
