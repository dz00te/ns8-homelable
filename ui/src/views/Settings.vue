<!--
  Copyright (C) 2023 Nethesis S.r.l.
  SPDX-License-Identifier: GPL-3.0-or-later
-->
<template>
  <cv-grid fullWidth>
    <cv-row>
      <cv-column class="page-title">
        <h2>{{ $t("settings.title") }}</h2>
      </cv-column>
    </cv-row>
    <cv-row v-if="error.getConfiguration">
      <cv-column>
        <NsInlineNotification
          kind="error"
          :title="$t('action.get-configuration')"
          :description="error.getConfiguration"
          :showCloseButton="false"
        />
      </cv-column>
    </cv-row>
    <cv-row>
      <cv-column>
        <cv-tile light>
          <cv-form @submit.prevent="configureModule">
            <NsTextInput
              :label="$t('settings.host')"
              placeholder="homelable.example.org"
              v-model.trim="host"
              :invalid-message="error.host"
              :disabled="loadingUi"
              class="mg-bottom"
              ref="host"
            />
            <div v-if="configuredHost" class="mg-bottom">
              <cv-link :href="'https://' + configuredHost" target="_blank">
                {{ $t("settings.open_app") }}
              </cv-link>
            </div>
            <NsToggle
              value="letsEncrypt"
              :label="core.$t('apps_lets_encrypt.request_https_certificate')"
              v-model="isLetsEncryptEnabled"
              :disabled="loadingUi"
              class="mg-bottom"
            >
              <template #tooltip>
                <div class="mg-bottom-sm">
                  {{ core.$t("apps_lets_encrypt.lets_encrypt_tips") }}
                </div>
                <div class="mg-bottom-sm">
                  <cv-link @click="goToCertificates">
                    {{ core.$t("apps_lets_encrypt.go_to_tls_certificates") }}
                  </cv-link>
                </div>
              </template>
              <template slot="text-left">{{
                $t("settings.disabled")
              }}</template>
              <template slot="text-right">{{
                $t("settings.enabled")
              }}</template>
            </NsToggle>
            <NsToggle
              value="httpToHttps"
              :label="$t('settings.http_to_https')"
              v-model="isHttpToHttpsEnabled"
              :disabled="loadingUi"
              class="mg-bottom"
            >
              <template slot="text-left">{{
                $t("settings.disabled")
              }}</template>
              <template slot="text-right">{{
                $t("settings.enabled")
              }}</template>
            </NsToggle>
            <NsTextInput
              :label="$t('settings.admin_username')"
              v-model.trim="adminUsername"
              :invalid-message="error.admin_username"
              :disabled="loadingUi"
              autocomplete="off"
              class="mg-bottom"
              ref="admin_username"
            />
            <NsTextInput
              :label="$t('settings.admin_password')"
              type="password"
              v-model="adminPassword"
              :helper-text="
                adminPasswordSet
                  ? $t('settings.admin_password_helper_keep')
                  : $t('settings.admin_password_helper_first')
              "
              :invalid-message="error.admin_password"
              :disabled="loadingUi"
              autocomplete="new-password"
              class="mg-bottom"
              ref="admin_password"
            />
            <cv-text-area
              :label="$t('settings.scanner_ranges')"
              v-model="scannerRanges"
              placeholder="192.168.1.0/24"
              :helper-text="$t('settings.scanner_ranges_helper')"
              :invalid-message="error.scanner_ranges"
              :disabled="loadingUi"
              :rows="4"
              class="mg-bottom"
              ref="scanner_ranges"
            />
            <NsToggle
              value="mcpEnabled"
              :label="$t('settings.mcp_enabled')"
              v-model="isMcpEnabled"
              :disabled="loadingUi"
              class="mg-bottom"
              ref="mcp_enabled"
            >
              <template #tooltip>
                {{ $t("settings.mcp_enabled_tooltip") }}
              </template>
              <template slot="text-left">{{
                $t("settings.disabled")
              }}</template>
              <template slot="text-right">{{
                $t("settings.enabled")
              }}</template>
            </NsToggle>
            <NsInlineNotification
              v-if="error.mcp_enabled"
              kind="error"
              :title="$t('settings.mcp_enabled')"
              :description="error.mcp_enabled"
              :showCloseButton="false"
            />
            <template v-if="isMcpEnabled">
              <NsTextInput
                :label="$t('settings.mcp_host')"
                placeholder="mcp.homelable.example.org"
                v-model.trim="mcpHost"
                :helper-text="$t('settings.mcp_host_helper')"
                :invalid-message="error.mcp_host"
                :disabled="loadingUi"
                class="mg-bottom"
                ref="mcp_host"
              />
              <NsToggle
                value="mcpLetsEncrypt"
                :label="core.$t('apps_lets_encrypt.request_https_certificate')"
                v-model="isMcpLetsEncryptEnabled"
                :disabled="loadingUi"
                class="mg-bottom"
              >
                <template #tooltip>
                  {{ core.$t("apps_lets_encrypt.lets_encrypt_tips") }}
                </template>
                <template slot="text-left">{{
                  $t("settings.disabled")
                }}</template>
                <template slot="text-right">{{
                  $t("settings.enabled")
                }}</template>
              </NsToggle>
              <NsToggle
                value="mcpHttpToHttps"
                :label="$t('settings.http_to_https')"
                v-model="isMcpHttpToHttpsEnabled"
                :disabled="loadingUi"
                class="mg-bottom"
              >
                <template slot="text-left">{{
                  $t("settings.disabled")
                }}</template>
                <template slot="text-right">{{
                  $t("settings.enabled")
                }}</template>
              </NsToggle>
              <cv-text-area
                :label="$t('settings.mcp_ip_allowlist')"
                v-model="mcpIpAllowlist"
                placeholder="192.168.1.0/24"
                :helper-text="$t('settings.mcp_ip_allowlist_helper')"
                :invalid-message="error.mcp_ip_allowlist"
                :disabled="loadingUi"
                :rows="3"
                class="mg-bottom"
                ref="mcp_ip_allowlist"
              />
              <div
                v-if="configuredMcpEnabled && mcpApiKeySet"
                class="mg-bottom"
              >
                <p class="mg-bottom-sm">
                  {{
                    $t("settings.mcp_endpoint", {
                      url: "https://" + configuredMcpHost + "/mcp/",
                    })
                  }}
                </p>
                <p class="mg-bottom-sm">{{ $t("settings.mcp_key_shell") }}</p>
                <code class="mcp-command mg-bottom-sm">{{
                  mcpKeyCommand
                }}</code>
                <NsInlineNotification
                  v-if="error.regenerateMcpKey"
                  kind="error"
                  :title="$t('action.regenerate-mcp-key')"
                  :description="error.regenerateMcpKey"
                  :showCloseButton="false"
                />
                <NsButton
                  kind="tertiary"
                  size="field"
                  type="button"
                  :loading="loading.regenerateMcpKey"
                  :disabled="loadingUi || loading.regenerateMcpKey"
                  @click="isShownRegenerateModal = true"
                  >{{ $t("settings.mcp_regenerate_key") }}</NsButton
                >
              </div>
            </template>
            <cv-accordion ref="accordion" class="mg-bottom">
              <cv-accordion-item :open="isAdvancedOpen">
                <template slot="title">{{ $t("settings.advanced") }}</template>
                <template slot="content">
                  <NsTextInput
                    :label="$t('settings.pasta_network')"
                    placeholder="10.255.255.0/24"
                    v-model.trim="pastaNetwork"
                    :helper-text="$t('settings.pasta_network_helper')"
                    :invalid-message="error.pasta_network"
                    :disabled="loadingUi"
                    class="mg-bottom"
                    ref="pasta_network"
                  />
                </template>
              </cv-accordion-item>
            </cv-accordion>
            <cv-row v-if="error.configureModule">
              <cv-column>
                <NsInlineNotification
                  kind="error"
                  :title="$t('action.configure-module')"
                  :description="error.configureModule"
                  :showCloseButton="false"
                />
              </cv-column>
            </cv-row>
            <NsButton
              kind="primary"
              :icon="Save20"
              :loading="loading.configureModule"
              :disabled="loadingUi"
              >{{ $t("settings.save") }}</NsButton
            >
          </cv-form>
        </cv-tile>
      </cv-column>
    </cv-row>
    <NsModal
      kind="danger"
      size="default"
      :visible="isShownRegenerateModal"
      @modal-hidden="isShownRegenerateModal = false"
      @primary-click="regenerateMcpKey"
    >
      <template slot="title">{{ $t("settings.mcp_regenerate_key") }}</template>
      <template slot="content">
        <p>{{ $t("settings.mcp_regenerate_key_confirm") }}</p>
      </template>
      <template slot="secondary-button">{{ $t("settings.cancel") }}</template>
      <template slot="primary-button">{{
        $t("settings.mcp_regenerate_key")
      }}</template>
    </NsModal>
  </cv-grid>
</template>

<script>
import to from "await-to-js";
import { mapState } from "vuex";
import {
  QueryParamService,
  UtilService,
  TaskService,
  IconService,
  PageTitleService,
} from "@nethserver/ns8-ui-lib";

export default {
  name: "Settings",
  mixins: [
    TaskService,
    IconService,
    UtilService,
    QueryParamService,
    PageTitleService,
  ],
  pageTitle() {
    return this.$t("settings.title") + " - " + this.appName;
  },
  data() {
    return {
      q: {
        page: "settings",
      },
      urlCheckInterval: null,
      host: "",
      configuredHost: "",
      isLetsEncryptEnabled: false,
      isHttpToHttpsEnabled: true,
      adminUsername: "",
      adminPassword: "",
      adminPasswordSet: false,
      scannerRanges: "",
      pastaNetwork: "",
      isAdvancedOpen: false,
      isMcpEnabled: false,
      configuredMcpEnabled: false,
      mcpHost: "",
      configuredMcpHost: "",
      isMcpLetsEncryptEnabled: false,
      isMcpHttpToHttpsEnabled: true,
      mcpIpAllowlist: "",
      mcpApiKeySet: false,
      isShownRegenerateModal: false,
      loading: {
        getConfiguration: false,
        configureModule: false,
        regenerateMcpKey: false,
      },
      error: {
        getConfiguration: "",
        configureModule: "",
        host: "",
        admin_username: "",
        admin_password: "",
        scanner_ranges: "",
        pasta_network: "",
        mcp_enabled: "",
        mcp_host: "",
        mcp_ip_allowlist: "",
        regenerateMcpKey: "",
      },
    };
  },
  computed: {
    ...mapState(["instanceName", "core", "appName"]),
    loadingUi() {
      return this.loading.getConfiguration || this.loading.configureModule;
    },
    scannerRangesList() {
      return this.scannerRanges
        .split("\n")
        .map((r) => r.trim())
        .filter((r) => r);
    },
    mcpIpAllowlistList() {
      return this.mcpIpAllowlist
        .split("\n")
        .map((n) => n.trim())
        .filter((n) => n);
    },
    mcpKeyCommand() {
      return `runagent -m ${this.instanceName} grep ^MCP_API_KEY= secrets.env`;
    },
  },
  beforeRouteEnter(to, from, next) {
    next((vm) => {
      vm.watchQueryData(vm);
      vm.urlCheckInterval = vm.initUrlBindingForApp(vm, vm.q.page);
    });
  },
  beforeRouteLeave(to, from, next) {
    clearInterval(this.urlCheckInterval);
    next();
  },
  created() {
    this.getConfiguration();
  },
  methods: {
    goToCertificates() {
      this.core.$router.push("/settings/tls-certificates");
    },
    async getConfiguration() {
      this.loading.getConfiguration = true;
      this.error.getConfiguration = "";
      const taskAction = "get-configuration";
      const eventId = this.getUuid();

      // register to task error
      this.core.$root.$once(
        `${taskAction}-aborted-${eventId}`,
        this.getConfigurationAborted
      );

      // register to task completion
      this.core.$root.$once(
        `${taskAction}-completed-${eventId}`,
        this.getConfigurationCompleted
      );

      const res = await to(
        this.createModuleTaskForApp(this.instanceName, {
          action: taskAction,
          extra: {
            title: this.$t("action." + taskAction),
            isNotificationHidden: true,
            eventId,
          },
        })
      );
      const err = res[0];

      if (err) {
        console.error(`error creating task ${taskAction}`, err);
        this.error.getConfiguration = this.getErrorMessage(err);
        this.loading.getConfiguration = false;
        return;
      }
    },
    getConfigurationAborted(taskResult, taskContext) {
      console.error(`${taskContext.action} aborted`, taskResult);
      this.error.getConfiguration = this.$t("error.generic_error");
      this.loading.getConfiguration = false;
    },
    getConfigurationCompleted(taskContext, taskResult) {
      this.loading.getConfiguration = false;
      const config = taskResult.output;

      this.host = config.host;
      this.configuredHost = config.host;
      this.isLetsEncryptEnabled = config.lets_encrypt;
      this.isHttpToHttpsEnabled = config.http2https;
      this.adminUsername = config.admin_username;
      this.adminPassword = "";
      this.adminPasswordSet = config.admin_password_set;
      this.scannerRanges = config.scanner_ranges.join("\n");
      this.pastaNetwork = config.pasta_network;
      this.isMcpEnabled = config.mcp_enabled;
      this.configuredMcpEnabled = config.mcp_enabled;
      this.mcpHost = config.mcp_host;
      this.configuredMcpHost = config.mcp_host;
      this.isMcpLetsEncryptEnabled = config.mcp_lets_encrypt;
      this.isMcpHttpToHttpsEnabled = config.mcp_http2https;
      this.mcpIpAllowlist = config.mcp_ip_allowlist.join("\n");
      this.mcpApiKeySet = config.mcp_api_key_set;

      this.focusElement("host");
    },
    validateConfigureModule() {
      this.clearErrors(this);
      let isValidationOk = true;

      const required = [
        ["host", this.host],
        ["admin_username", this.adminUsername],
        ["scanner_ranges", this.scannerRangesList.length],
        ["pasta_network", this.pastaNetwork],
      ];
      if (!this.adminPasswordSet) {
        required.push(["admin_password", this.adminPassword]);
      }
      if (this.isMcpEnabled) {
        required.push(["mcp_host", this.mcpHost]);
        required.push(["mcp_ip_allowlist", this.mcpIpAllowlistList.length]);
      }

      for (const [field, value] of required) {
        if (!value) {
          this.error[field] = this.$t("common.required");

          if (field === "pasta_network") {
            this.isAdvancedOpen = true;
          }
          if (isValidationOk) {
            this.focusElement(field);
            isValidationOk = false;
          }
        }
      }
      return isValidationOk;
    },
    configureModuleValidationFailed(validationErrors) {
      this.loading.configureModule = false;
      let focusAlreadySet = false;

      for (const validationError of validationErrors) {
        // array item errors may come as "scanner_ranges.0"
        const field = validationError.field.split(".")[0];

        if (field !== "(root)") {
          // set i18n error message
          this.error[field] = this.$t("settings." + validationError.error);

          if (field === "pasta_network") {
            this.isAdvancedOpen = true;
          }
          // the MCP toggle shows its error in a notification, no focus
          if (!focusAlreadySet && field !== "mcp_enabled") {
            this.focusElement(field);
            focusAlreadySet = true;
          }
        }
      }
    },
    async configureModule() {
      const isValidationOk = this.validateConfigureModule();
      if (!isValidationOk) {
        return;
      }

      this.loading.configureModule = true;
      const taskAction = "configure-module";
      const eventId = this.getUuid();

      // register to task error
      this.core.$root.$once(
        `${taskAction}-aborted-${eventId}`,
        this.configureModuleAborted
      );

      // register to task validation
      this.core.$root.$once(
        `${taskAction}-validation-failed-${eventId}`,
        this.configureModuleValidationFailed
      );

      // register to task completion
      this.core.$root.$once(
        `${taskAction}-completed-${eventId}`,
        this.configureModuleCompleted
      );

      const data = {
        host: this.host,
        lets_encrypt: this.isLetsEncryptEnabled,
        http2https: this.isHttpToHttpsEnabled,
        admin_username: this.adminUsername,
        scanner_ranges: this.scannerRangesList,
        pasta_network: this.pastaNetwork,
        mcp_enabled: this.isMcpEnabled,
        mcp_host: this.mcpHost,
        mcp_lets_encrypt: this.isMcpLetsEncryptEnabled,
        mcp_http2https: this.isMcpHttpToHttpsEnabled,
        mcp_ip_allowlist: this.mcpIpAllowlistList,
      };
      // An empty password keeps the current one: do not send it
      if (this.adminPassword) {
        data.admin_password = this.adminPassword;
      }

      const res = await to(
        this.createModuleTaskForApp(this.instanceName, {
          action: taskAction,
          data,
          extra: {
            title: this.$t("settings.configure_instance", {
              instance: this.instanceName,
            }),
            description: this.$t("common.processing"),
            eventId,
          },
        })
      );
      const err = res[0];

      if (err) {
        console.error(`error creating task ${taskAction}`, err);
        this.error.configureModule = this.getErrorMessage(err);
        this.loading.configureModule = false;
        return;
      }
    },
    configureModuleAborted(taskResult, taskContext) {
      console.error(`${taskContext.action} aborted`, taskResult);
      this.error.configureModule = this.$t("error.generic_error");
      this.loading.configureModule = false;
    },
    configureModuleCompleted() {
      this.loading.configureModule = false;
      this.adminPassword = "";

      // reload configuration
      this.getConfiguration();
    },
    async regenerateMcpKey() {
      this.isShownRegenerateModal = false;
      this.loading.regenerateMcpKey = true;
      this.error.regenerateMcpKey = "";
      const taskAction = "regenerate-mcp-key";
      const eventId = this.getUuid();

      this.core.$root.$once(
        `${taskAction}-aborted-${eventId}`,
        this.regenerateMcpKeyAborted
      );
      this.core.$root.$once(
        `${taskAction}-validation-failed-${eventId}`,
        this.regenerateMcpKeyValidationFailed
      );
      this.core.$root.$once(
        `${taskAction}-completed-${eventId}`,
        this.regenerateMcpKeyCompleted
      );

      const res = await to(
        this.createModuleTaskForApp(this.instanceName, {
          action: taskAction,
          data: {},
          extra: {
            title: this.$t("action." + taskAction),
            description: this.$t("common.processing"),
            eventId,
          },
        })
      );
      const err = res[0];

      if (err) {
        console.error(`error creating task ${taskAction}`, err);
        this.error.regenerateMcpKey = this.getErrorMessage(err);
        this.loading.regenerateMcpKey = false;
      }
    },
    regenerateMcpKeyAborted(taskResult, taskContext) {
      console.error(`${taskContext.action} aborted`, taskResult);
      this.error.regenerateMcpKey = this.$t("error.generic_error");
      this.loading.regenerateMcpKey = false;
    },
    regenerateMcpKeyValidationFailed(validationErrors) {
      this.loading.regenerateMcpKey = false;
      this.error.regenerateMcpKey = validationErrors
        .map((e) => this.$t("settings." + e.error))
        .join(" ");
    },
    regenerateMcpKeyCompleted() {
      this.loading.regenerateMcpKey = false;
    },
  },
};
</script>

<style scoped lang="scss">
@import "../styles/carbon-utils";

.mcp-command {
  display: block;
  word-break: break-all;
  font-family: "IBM Plex Mono", monospace;
}
</style>
