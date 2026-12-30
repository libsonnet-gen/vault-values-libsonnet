{
  csi: {
    agent: {
      image: {
        withPullPolicy(pullPolicy): { csi+: { agent+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { csi+: { agent+: { image+: { repository: repository } } } },
        withTag(tag): { csi+: { agent+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapExtraArgs(f): { csi+: { agent+: { extraArgs: std.map(f, super.extraArgs) } } },
      securityContext: {
        withContainer(container): { csi+: { agent+: { securityContext+: { container: container } } } },
        // **Note:** This function merges passed data with existing values
        withContainerMixin(container): { csi+: { agent+: { securityContext+: { container+: container } } } },
      },
      withBinary(binary): { csi+: { agent+: { binary: binary } } },
      withEnabled(enabled): { csi+: { agent+: { enabled: enabled } } },
      withExtraArgs(extraArgs): { csi+: { agent+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } },
      // **Note:** This function appends passed data to existing values
      withExtraArgsMixin(extraArgs): { csi+: { agent+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } },
      withImage(image): { csi+: { agent+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { csi+: { agent+: { image+: image } } },
      withLogFormat(logFormat): { csi+: { agent+: { logFormat: logFormat } } },
      withLogLevel(logLevel): { csi+: { agent+: { logLevel: logLevel } } },
      withResources(resources): { csi+: { agent+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { csi+: { agent+: { resources+: resources } } },
      withSecurityContext(securityContext): { csi+: { agent+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { csi+: { agent+: { securityContext+: securityContext } } },
    },
    daemonSet: {
      securityContext: {
        withContainer(container): { csi+: { daemonSet+: { securityContext+: { container: container } } } },
        // **Note:** This function merges passed data with existing values
        withContainerMixin(container): { csi+: { daemonSet+: { securityContext+: { container+: container } } } },
        withPod(pod): { csi+: { daemonSet+: { securityContext+: { pod: pod } } } },
        // **Note:** This function merges passed data with existing values
        withPodMixin(pod): { csi+: { daemonSet+: { securityContext+: { pod+: pod } } } },
      },
      updateStrategy: {
        withMaxUnavailable(maxUnavailable): { csi+: { daemonSet+: { updateStrategy+: { maxUnavailable: maxUnavailable } } } },
        withType(type): { csi+: { daemonSet+: { updateStrategy+: { type: type } } } },
      },
      withAnnotations(annotations): { csi+: { daemonSet+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { csi+: { daemonSet+: { annotations+: annotations } } },
      withExtraLabels(extraLabels): { csi+: { daemonSet+: { extraLabels: extraLabels } } },
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { csi+: { daemonSet+: { extraLabels+: extraLabels } } },
      withKubeletRootDir(kubeletRootDir): { csi+: { daemonSet+: { kubeletRootDir: kubeletRootDir } } },
      withProvidersDir(providersDir): { csi+: { daemonSet+: { providersDir: providersDir } } },
      withSecurityContext(securityContext): { csi+: { daemonSet+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { csi+: { daemonSet+: { securityContext+: securityContext } } },
      withUpdateStrategy(updateStrategy): { csi+: { daemonSet+: { updateStrategy: updateStrategy } } },
      // **Note:** This function merges passed data with existing values
      withUpdateStrategyMixin(updateStrategy): { csi+: { daemonSet+: { updateStrategy+: updateStrategy } } },
    },
    image: {
      withPullPolicy(pullPolicy): { csi+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { csi+: { image+: { repository: repository } } },
      withTag(tag): { csi+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      withFailureThreshold(failureThreshold): { csi+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { csi+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { csi+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { csi+: { livenessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { csi+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { csi+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { csi+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { csi+: { volumes: std.map(f, super.volumes) } },
    pod: {
      // Transforms each element using the function f.
      mapTolerations(f): { csi+: { pod+: { tolerations: std.map(f, super.tolerations) } } },
      withAffinity(affinity): { csi+: { pod+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { csi+: { pod+: { affinity+: affinity } } },
      withAnnotations(annotations): { csi+: { pod+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { csi+: { pod+: { annotations+: annotations } } },
      withExtraLabels(extraLabels): { csi+: { pod+: { extraLabels: extraLabels } } },
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { csi+: { pod+: { extraLabels+: extraLabels } } },
      withNodeSelector(nodeSelector): { csi+: { pod+: { nodeSelector: nodeSelector } } },
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { csi+: { pod+: { nodeSelector+: nodeSelector } } },
      withTolerations(tolerations): { csi+: { pod+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { csi+: { pod+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
    },
    readinessProbe: {
      withFailureThreshold(failureThreshold): { csi+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { csi+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { csi+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { csi+: { readinessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { csi+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { csi+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { csi+: { serviceAccount+: { annotations+: annotations } } },
      withExtraLabels(extraLabels): { csi+: { serviceAccount+: { extraLabels: extraLabels } } },
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { csi+: { serviceAccount+: { extraLabels+: extraLabels } } },
    },
    withAgent(agent): { csi+: { agent: agent } },
    // **Note:** This function merges passed data with existing values
    withAgentMixin(agent): { csi+: { agent+: agent } },
    withDaemonSet(daemonSet): { csi+: { daemonSet: daemonSet } },
    // **Note:** This function merges passed data with existing values
    withDaemonSetMixin(daemonSet): { csi+: { daemonSet+: daemonSet } },
    withDebug(debug): { csi+: { debug: debug } },
    withEnabled(enabled): { csi+: { enabled: enabled } },
    withExtraArgs(extraArgs): { csi+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { csi+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    withHmacSecretName(hmacSecretName): { csi+: { hmacSecretName: hmacSecretName } },
    withHostNetwork(hostNetwork): { csi+: { hostNetwork: hostNetwork } },
    withImage(image): { csi+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { csi+: { image+: image } },
    withLivenessProbe(livenessProbe): { csi+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { csi+: { livenessProbe+: livenessProbe } },
    withLogLevel(logLevel): { csi+: { logLevel: logLevel } },
    withPod(pod): { csi+: { pod: pod } },
    // **Note:** This function merges passed data with existing values
    withPodMixin(pod): { csi+: { pod+: pod } },
    withPriorityClassName(priorityClassName): { csi+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { csi+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { csi+: { readinessProbe+: readinessProbe } },
    withResources(resources): { csi+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { csi+: { resources+: resources } },
    withServiceAccount(serviceAccount): { csi+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { csi+: { serviceAccount+: serviceAccount } },
    withVolumeMounts(volumeMounts): { csi+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { csi+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    withVolumes(volumes): { csi+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { csi+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    psp: {
      withAnnotations(annotations): { global+: { psp+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { global+: { psp+: { annotations+: annotations } } },
      withEnable(enable): { global+: { psp+: { enable: enable } } },
    },
    serverTelemetry: {
      withPrometheusOperator(prometheusOperator): { global+: { serverTelemetry+: { prometheusOperator: prometheusOperator } } },
    },
    withEnabled(enabled): { global+: { enabled: enabled } },
    withExternalVaultAddr(externalVaultAddr): { global+: { externalVaultAddr: externalVaultAddr } },
    withExtraLabels(extraLabels): { global+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { global+: { extraLabels+: extraLabels } },
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withNamespace(namespace): { global+: { namespace: namespace } },
    withOpenshift(openshift): { global+: { openshift: openshift } },
    withPsp(psp): { global+: { psp: psp } },
    // **Note:** This function merges passed data with existing values
    withPspMixin(psp): { global+: { psp+: psp } },
    withServerTelemetry(serverTelemetry): { global+: { serverTelemetry: serverTelemetry } },
    // **Note:** This function merges passed data with existing values
    withServerTelemetryMixin(serverTelemetry): { global+: { serverTelemetry+: serverTelemetry } },
    withTlsDisable(tlsDisable): { global+: { tlsDisable: tlsDisable } },
  },
  injector: {
    agentDefaults: {
      templateConfig: {
        withExitOnRetryFailure(exitOnRetryFailure): { injector+: { agentDefaults+: { templateConfig+: { exitOnRetryFailure: exitOnRetryFailure } } } },
        withStaticSecretRenderInterval(staticSecretRenderInterval): { injector+: { agentDefaults+: { templateConfig+: { staticSecretRenderInterval: staticSecretRenderInterval } } } },
      },
      withCpuLimit(cpuLimit): { injector+: { agentDefaults+: { cpuLimit: cpuLimit } } },
      withCpuRequest(cpuRequest): { injector+: { agentDefaults+: { cpuRequest: cpuRequest } } },
      withEphemeralLimit(ephemeralLimit): { injector+: { agentDefaults+: { ephemeralLimit: ephemeralLimit } } },
      withEphemeralRequest(ephemeralRequest): { injector+: { agentDefaults+: { ephemeralRequest: ephemeralRequest } } },
      withMemLimit(memLimit): { injector+: { agentDefaults+: { memLimit: memLimit } } },
      withMemRequest(memRequest): { injector+: { agentDefaults+: { memRequest: memRequest } } },
      withTemplate(template): { injector+: { agentDefaults+: { template: template } } },
      withTemplateConfig(templateConfig): { injector+: { agentDefaults+: { templateConfig: templateConfig } } },
      // **Note:** This function merges passed data with existing values
      withTemplateConfigMixin(templateConfig): { injector+: { agentDefaults+: { templateConfig+: templateConfig } } },
    },
    agentImage: {
      withRepository(repository): { injector+: { agentImage+: { repository: repository } } },
      withTag(tag): { injector+: { agentImage+: { tag: tag } } },
    },
    certs: {
      withCaBundle(caBundle): { injector+: { certs+: { caBundle: caBundle } } },
      withCertName(certName): { injector+: { certs+: { certName: certName } } },
      withKeyName(keyName): { injector+: { certs+: { keyName: keyName } } },
      withSecretName(secretName): { injector+: { certs+: { secretName: secretName } } },
    },
    image: {
      withPullPolicy(pullPolicy): { injector+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { injector+: { image+: { repository: repository } } },
      withTag(tag): { injector+: { image+: { tag: tag } } },
    },
    leaderElector: {
      withEnabled(enabled): { injector+: { leaderElector+: { enabled: enabled } } },
    },
    livenessProbe: {
      withFailureThreshold(failureThreshold): { injector+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { injector+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { injector+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { injector+: { livenessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { injector+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { injector+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { injector+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metrics: {
      withEnabled(enabled): { injector+: { metrics+: { enabled: enabled } } },
    },
    readinessProbe: {
      withFailureThreshold(failureThreshold): { injector+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { injector+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { injector+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { injector+: { readinessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { injector+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    securityContext: {
      withContainer(container): { injector+: { securityContext+: { container: container } } },
      // **Note:** This function merges passed data with existing values
      withContainerMixin(container): { injector+: { securityContext+: { container+: container } } },
      withPod(pod): { injector+: { securityContext+: { pod: pod } } },
      // **Note:** This function merges passed data with existing values
      withPodMixin(pod): { injector+: { securityContext+: { pod+: pod } } },
    },
    service: {
      withAnnotations(annotations): { injector+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { injector+: { service+: { annotations+: annotations } } },
    },
    serviceAccount: {
      withAnnotations(annotations): { injector+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { injector+: { serviceAccount+: { annotations+: annotations } } },
    },
    startupProbe: {
      withFailureThreshold(failureThreshold): { injector+: { startupProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { injector+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { injector+: { startupProbe+: { periodSeconds: periodSeconds } } },
      withSuccessThreshold(successThreshold): { injector+: { startupProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { injector+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    webhook: {
      withAnnotations(annotations): { injector+: { webhook+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { injector+: { webhook+: { annotations+: annotations } } },
      withFailurePolicy(failurePolicy): { injector+: { webhook+: { failurePolicy: failurePolicy } } },
      withMatchPolicy(matchPolicy): { injector+: { webhook+: { matchPolicy: matchPolicy } } },
      withNamespaceSelector(namespaceSelector): { injector+: { webhook+: { namespaceSelector: namespaceSelector } } },
      // **Note:** This function merges passed data with existing values
      withNamespaceSelectorMixin(namespaceSelector): { injector+: { webhook+: { namespaceSelector+: namespaceSelector } } },
      withObjectSelector(objectSelector): { injector+: { webhook+: { objectSelector: objectSelector } } },
      // **Note:** This function merges passed data with existing values
      withObjectSelectorMixin(objectSelector): { injector+: { webhook+: { objectSelector+: objectSelector } } },
      withTimeoutSeconds(timeoutSeconds): { injector+: { webhook+: { timeoutSeconds: timeoutSeconds } } },
    },
    withAffinity(affinity): { injector+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { injector+: { affinity+: affinity } },
    withAgentDefaults(agentDefaults): { injector+: { agentDefaults: agentDefaults } },
    // **Note:** This function merges passed data with existing values
    withAgentDefaultsMixin(agentDefaults): { injector+: { agentDefaults+: agentDefaults } },
    withAgentImage(agentImage): { injector+: { agentImage: agentImage } },
    // **Note:** This function merges passed data with existing values
    withAgentImageMixin(agentImage): { injector+: { agentImage+: agentImage } },
    withAnnotations(annotations): { injector+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { injector+: { annotations+: annotations } },
    withAuthPath(authPath): { injector+: { authPath: authPath } },
    withCerts(certs): { injector+: { certs: certs } },
    // **Note:** This function merges passed data with existing values
    withCertsMixin(certs): { injector+: { certs+: certs } },
    withEnabled(enabled): { injector+: { enabled: enabled } },
    withExternalVaultAddr(externalVaultAddr): { injector+: { externalVaultAddr: externalVaultAddr } },
    withExtraEnvironmentVars(extraEnvironmentVars): { injector+: { extraEnvironmentVars: extraEnvironmentVars } },
    // **Note:** This function merges passed data with existing values
    withExtraEnvironmentVarsMixin(extraEnvironmentVars): { injector+: { extraEnvironmentVars+: extraEnvironmentVars } },
    withExtraLabels(extraLabels): { injector+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { injector+: { extraLabels+: extraLabels } },
    withFailurePolicy(failurePolicy): { injector+: { failurePolicy: failurePolicy } },
    withHostNetwork(hostNetwork): { injector+: { hostNetwork: hostNetwork } },
    withImage(image): { injector+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { injector+: { image+: image } },
    withLeaderElector(leaderElector): { injector+: { leaderElector: leaderElector } },
    // **Note:** This function merges passed data with existing values
    withLeaderElectorMixin(leaderElector): { injector+: { leaderElector+: leaderElector } },
    withLivenessProbe(livenessProbe): { injector+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { injector+: { livenessProbe+: livenessProbe } },
    withLogFormat(logFormat): { injector+: { logFormat: logFormat } },
    withLogLevel(logLevel): { injector+: { logLevel: logLevel } },
    withMetrics(metrics): { injector+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { injector+: { metrics+: metrics } },
    withNamespaceSelector(namespaceSelector): { injector+: { namespaceSelector: namespaceSelector } },
    // **Note:** This function merges passed data with existing values
    withNamespaceSelectorMixin(namespaceSelector): { injector+: { namespaceSelector+: namespaceSelector } },
    withNodeSelector(nodeSelector): { injector+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { injector+: { nodeSelector+: nodeSelector } },
    withObjectSelector(objectSelector): { injector+: { objectSelector: objectSelector } },
    // **Note:** This function merges passed data with existing values
    withObjectSelectorMixin(objectSelector): { injector+: { objectSelector+: objectSelector } },
    withPodDisruptionBudget(podDisruptionBudget): { injector+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { injector+: { podDisruptionBudget+: podDisruptionBudget } },
    withPort(port): { injector+: { port: port } },
    withPriorityClassName(priorityClassName): { injector+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { injector+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { injector+: { readinessProbe+: readinessProbe } },
    withReplicas(replicas): { injector+: { replicas: replicas } },
    withResources(resources): { injector+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { injector+: { resources+: resources } },
    withRevokeOnShutdown(revokeOnShutdown): { injector+: { revokeOnShutdown: revokeOnShutdown } },
    withSecurityContext(securityContext): { injector+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { injector+: { securityContext+: securityContext } },
    withService(service): { injector+: { service: service } },
    withServiceAccount(serviceAccount): { injector+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { injector+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { injector+: { service+: service } },
    withStartupProbe(startupProbe): { injector+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { injector+: { startupProbe+: startupProbe } },
    withStrategy(strategy): { injector+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { injector+: { strategy+: strategy } },
    withTolerations(tolerations): { injector+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { injector+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withTopologySpreadConstraints(topologySpreadConstraints): { injector+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { injector+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withWebhook(webhook): { injector+: { webhook: webhook } },
    withWebhookAnnotations(webhookAnnotations): { injector+: { webhookAnnotations: webhookAnnotations } },
    // **Note:** This function merges passed data with existing values
    withWebhookAnnotationsMixin(webhookAnnotations): { injector+: { webhookAnnotations+: webhookAnnotations } },
    // **Note:** This function merges passed data with existing values
    withWebhookMixin(webhook): { injector+: { webhook+: webhook } },
  },
  server: {
    auditStorage: {
      withAccessMode(accessMode): { server+: { auditStorage+: { accessMode: accessMode } } },
      withAnnotations(annotations): { server+: { auditStorage+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { auditStorage+: { annotations+: annotations } } },
      withEnabled(enabled): { server+: { auditStorage+: { enabled: enabled } } },
      withLabels(labels): { server+: { auditStorage+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { auditStorage+: { labels+: labels } } },
      withMountPath(mountPath): { server+: { auditStorage+: { mountPath: mountPath } } },
      withSize(size): { server+: { auditStorage+: { size: size } } },
      withStorageClass(storageClass): { server+: { auditStorage+: { storageClass: storageClass } } },
    },
    authDelegator: {
      withEnabled(enabled): { server+: { authDelegator+: { enabled: enabled } } },
    },
    dataStorage: {
      withAccessMode(accessMode): { server+: { dataStorage+: { accessMode: accessMode } } },
      withAnnotations(annotations): { server+: { dataStorage+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { dataStorage+: { annotations+: annotations } } },
      withEnabled(enabled): { server+: { dataStorage+: { enabled: enabled } } },
      withLabels(labels): { server+: { dataStorage+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { dataStorage+: { labels+: labels } } },
      withMountPath(mountPath): { server+: { dataStorage+: { mountPath: mountPath } } },
      withSize(size): { server+: { dataStorage+: { size: size } } },
      withStorageClass(storageClass): { server+: { dataStorage+: { storageClass: storageClass } } },
    },
    dev: {
      withDevRootToken(devRootToken): { server+: { dev+: { devRootToken: devRootToken } } },
      withEnabled(enabled): { server+: { dev+: { enabled: enabled } } },
    },
    enterpriseLicense: {
      withSecretKey(secretKey): { server+: { enterpriseLicense+: { secretKey: secretKey } } },
      withSecretName(secretName): { server+: { enterpriseLicense+: { secretName: secretName } } },
    },
    ha: {
      disruptionBudget: {
        withEnabled(enabled): { server+: { ha+: { disruptionBudget+: { enabled: enabled } } } },
        withMaxUnavailable(maxUnavailable): { server+: { ha+: { disruptionBudget+: { maxUnavailable: maxUnavailable } } } },
      },
      raft: {
        // Vault Enterprise redundancy zones configuration for autopilot. Requires Kubernetes 1.35+ with PodTopologyLabelsAdmission and nodes labeled with topology.kubernetes.io/zone.
        redundancyZones: {
          // Enable automatic zone detection for Vault Enterprise autopilot redundancy zones.
          //
          // Default: `false`
          withEnabled(enabled): { server+: { ha+: { raft+: { redundancyZones+: { enabled: enabled } } } } },
        },
        withConfig(config): { server+: { ha+: { raft+: { config: config } } } },
        // **Note:** This function merges passed data with existing values
        withConfigMixin(config): { server+: { ha+: { raft+: { config+: config } } } },
        withEnabled(enabled): { server+: { ha+: { raft+: { enabled: enabled } } } },
        // Vault Enterprise redundancy zones configuration for autopilot. Requires Kubernetes 1.35+ with PodTopologyLabelsAdmission and nodes labeled with topology.kubernetes.io/zone.
        withRedundancyZones(redundancyZones): { server+: { ha+: { raft+: { redundancyZones: redundancyZones } } } },
        // Vault Enterprise redundancy zones configuration for autopilot. Requires Kubernetes 1.35+ with PodTopologyLabelsAdmission and nodes labeled with topology.kubernetes.io/zone.
        //
        // **Note:** This function merges passed data with existing values
        withRedundancyZonesMixin(redundancyZones): { server+: { ha+: { raft+: { redundancyZones+: redundancyZones } } } },
        withSetNodeId(setNodeId): { server+: { ha+: { raft+: { setNodeId: setNodeId } } } },
      },
      withApiAddr(apiAddr): { server+: { ha+: { apiAddr: apiAddr } } },
      withClusterAddr(clusterAddr): { server+: { ha+: { clusterAddr: clusterAddr } } },
      withConfig(config): { server+: { ha+: { config: config } } },
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { server+: { ha+: { config+: config } } },
      withDisruptionBudget(disruptionBudget): { server+: { ha+: { disruptionBudget: disruptionBudget } } },
      // **Note:** This function merges passed data with existing values
      withDisruptionBudgetMixin(disruptionBudget): { server+: { ha+: { disruptionBudget+: disruptionBudget } } },
      withEnabled(enabled): { server+: { ha+: { enabled: enabled } } },
      withRaft(raft): { server+: { ha+: { raft: raft } } },
      // **Note:** This function merges passed data with existing values
      withRaftMixin(raft): { server+: { ha+: { raft+: raft } } },
      withReplicas(replicas): { server+: { ha+: { replicas: replicas } } },
    },
    httproute: {
      // Transforms each element using the function f.
      mapAdditionalRules(f): { server+: { httproute+: { additionalRules: std.map(f, super.additionalRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { server+: { httproute+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { server+: { httproute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { server+: { httproute+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { server+: { httproute+: { parentRefs: std.map(f, super.parentRefs) } } },
      withActiveService(activeService): { server+: { httproute+: { activeService: activeService } } },
      withAdditionalRules(additionalRules): { server+: { httproute+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      // **Note:** This function appends passed data to existing values
      withAdditionalRulesMixin(additionalRules): { server+: { httproute+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      withAnnotations(annotations): { server+: { httproute+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { httproute+: { annotations+: annotations } } },
      withEnabled(enabled): { server+: { httproute+: { enabled: enabled } } },
      withFilters(filters): { server+: { httproute+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { server+: { httproute+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      withHostnames(hostnames): { server+: { httproute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { server+: { httproute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      withLabels(labels): { server+: { httproute+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { httproute+: { labels+: labels } } },
      withMatches(matches): { server+: { httproute+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { server+: { httproute+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      withParentRefs(parentRefs): { server+: { httproute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { server+: { httproute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
    },
    image: {
      withPullPolicy(pullPolicy): { server+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { server+: { image+: { repository: repository } } },
      withTag(tag): { server+: { image+: { tag: tag } } },
    },
    ingress: {
      // Helpers to construct a single item of `hosts`.
      hosts: {
        // Transforms each element using the function f.
        mapPaths(f): { paths: std.map(f, super.paths) },
        withHost(host): { host: host },
        withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
        // **Note:** This function appends passed data to existing values
        withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
      },
      // Transforms each element using the function f.
      mapExtraPaths(f): { server+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { server+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { server+: { ingress+: { tls: std.map(f, super.tls) } } },
      withActiveService(activeService): { server+: { ingress+: { activeService: activeService } } },
      withAnnotations(annotations): { server+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { ingress+: { annotations+: annotations } } },
      withEnabled(enabled): { server+: { ingress+: { enabled: enabled } } },
      withExtraPaths(extraPaths): { server+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { server+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { server+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { server+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withIngressClassName(ingressClassName): { server+: { ingress+: { ingressClassName: ingressClassName } } },
      withLabels(labels): { server+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { ingress+: { labels+: labels } } },
      withPathType(pathType): { server+: { ingress+: { pathType: pathType } } },
      withTls(tls): { server+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { server+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    livenessProbe: {
      // Transforms each element using the function f.
      mapExecCommand(f): { server+: { livenessProbe+: { execCommand: std.map(f, super.execCommand) } } },
      withEnabled(enabled): { server+: { livenessProbe+: { enabled: enabled } } },
      withExecCommand(execCommand): { server+: { livenessProbe+: { execCommand: if std.isArray(v=execCommand) then execCommand else [execCommand] } } },
      // **Note:** This function appends passed data to existing values
      withExecCommandMixin(execCommand): { server+: { livenessProbe+: { execCommand+: if std.isArray(v=execCommand) then execCommand else [execCommand] } } },
      withFailureThreshold(failureThreshold): { server+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { server+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPath(path): { server+: { livenessProbe+: { path: path } } },
      withPeriodSeconds(periodSeconds): { server+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      withPort(port): { server+: { livenessProbe+: { port: port } } },
      withSuccessThreshold(successThreshold): { server+: { livenessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { server+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraContainers(f): { server+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraInitContainers(f): { server+: { extraInitContainers: std.map(f, super.extraInitContainers) } },
    // Transforms each element using the function f.
    mapExtraPorts(f): { server+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapExtraSecretEnvironmentVars(f): { server+: { extraSecretEnvironmentVars: std.map(f, super.extraSecretEnvironmentVars) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { server+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { server+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapPostStart(f): { server+: { postStart: std.map(f, super.postStart) } },
    // Transforms each element using the function f.
    mapTolerations(f): { server+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { server+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { server+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { server+: { volumes: std.map(f, super.volumes) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapEgress(f): { server+: { networkPolicy+: { egress: std.map(f, super.egress) } } },
      // Transforms each element using the function f.
      mapIngress(f): { server+: { networkPolicy+: { ingress: std.map(f, super.ingress) } } },
      withEgress(egress): { server+: { networkPolicy+: { egress: if std.isArray(v=egress) then egress else [egress] } } },
      // **Note:** This function appends passed data to existing values
      withEgressMixin(egress): { server+: { networkPolicy+: { egress+: if std.isArray(v=egress) then egress else [egress] } } },
      withEnabled(enabled): { server+: { networkPolicy+: { enabled: enabled } } },
      withIngress(ingress): { server+: { networkPolicy+: { ingress: if std.isArray(v=ingress) then ingress else [ingress] } } },
      // **Note:** This function appends passed data to existing values
      withIngressMixin(ingress): { server+: { networkPolicy+: { ingress+: if std.isArray(v=ingress) then ingress else [ingress] } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      withWhenDeleted(whenDeleted): { server+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      withWhenScaled(whenScaled): { server+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    readinessProbe: {
      withEnabled(enabled): { server+: { readinessProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { server+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { server+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { server+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      withPort(port): { server+: { readinessProbe+: { port: port } } },
      withSuccessThreshold(successThreshold): { server+: { readinessProbe+: { successThreshold: successThreshold } } },
      withTimeoutSeconds(timeoutSeconds): { server+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    route: {
      withActiveService(activeService): { server+: { route+: { activeService: activeService } } },
      withAnnotations(annotations): { server+: { route+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { route+: { annotations+: annotations } } },
      withEnabled(enabled): { server+: { route+: { enabled: enabled } } },
      withHost(host): { server+: { route+: { host: host } } },
      withLabels(labels): { server+: { route+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { route+: { labels+: labels } } },
      withTls(tls): { server+: { route+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { server+: { route+: { tls+: tls } } },
    },
    service: {
      active: {
        withAnnotations(annotations): { server+: { service+: { active+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { service+: { active+: { annotations+: annotations } } } },
        withEnabled(enabled): { server+: { service+: { active+: { enabled: enabled } } } },
      },
      instanceSelector: {
        withEnabled(enabled): { server+: { service+: { instanceSelector+: { enabled: enabled } } } },
      },
      // Transforms each element using the function f.
      mapIpFamilies(f): { server+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      standby: {
        withAnnotations(annotations): { server+: { service+: { standby+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { service+: { standby+: { annotations+: annotations } } } },
        withEnabled(enabled): { server+: { service+: { standby+: { enabled: enabled } } } },
      },
      withActive(active): { server+: { service+: { active: active } } },
      // **Note:** This function merges passed data with existing values
      withActiveMixin(active): { server+: { service+: { active+: active } } },
      withActiveNodePort(activeNodePort): { server+: { service+: { activeNodePort: activeNodePort } } },
      withAnnotations(annotations): { server+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { service+: { annotations+: annotations } } },
      withEnabled(enabled): { server+: { service+: { enabled: enabled } } },
      withExternalTrafficPolicy(externalTrafficPolicy): { server+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      withInstanceSelector(instanceSelector): { server+: { service+: { instanceSelector: instanceSelector } } },
      // **Note:** This function merges passed data with existing values
      withInstanceSelectorMixin(instanceSelector): { server+: { service+: { instanceSelector+: instanceSelector } } },
      withIpFamilies(ipFamilies): { server+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { server+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      withIpFamilyPolicy(ipFamilyPolicy): { server+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      withNodePort(nodePort): { server+: { service+: { nodePort: nodePort } } },
      withPort(port): { server+: { service+: { port: port } } },
      withPublishNotReadyAddresses(publishNotReadyAddresses): { server+: { service+: { publishNotReadyAddresses: publishNotReadyAddresses } } },
      withStandby(standby): { server+: { service+: { standby: standby } } },
      // **Note:** This function merges passed data with existing values
      withStandbyMixin(standby): { server+: { service+: { standby+: standby } } },
      withStandbyNodePort(standbyNodePort): { server+: { service+: { standbyNodePort: standbyNodePort } } },
      withTargetPort(targetPort): { server+: { service+: { targetPort: targetPort } } },
    },
    serviceAccount: {
      serviceDiscovery: {
        withEnabled(enabled): { server+: { serviceAccount+: { serviceDiscovery+: { enabled: enabled } } } },
      },
      withAnnotations(annotations): { server+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { serviceAccount+: { annotations+: annotations } } },
      withCreate(create): { server+: { serviceAccount+: { create: create } } },
      withCreateSecret(createSecret): { server+: { serviceAccount+: { createSecret: createSecret } } },
      withExtraLabels(extraLabels): { server+: { serviceAccount+: { extraLabels: extraLabels } } },
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { server+: { serviceAccount+: { extraLabels+: extraLabels } } },
      withName(name): { server+: { serviceAccount+: { name: name } } },
      withServiceDiscovery(serviceDiscovery): { server+: { serviceAccount+: { serviceDiscovery: serviceDiscovery } } },
      // **Note:** This function merges passed data with existing values
      withServiceDiscoveryMixin(serviceDiscovery): { server+: { serviceAccount+: { serviceDiscovery+: serviceDiscovery } } },
    },
    serviceCA: {
      withConfigMapName(configMapName): { server+: { serviceCA+: { configMapName: configMapName } } },
      withEnabled(enabled): { server+: { serviceCA+: { enabled: enabled } } },
      withSecretName(secretName): { server+: { serviceCA+: { secretName: secretName } } },
    },
    standalone: {
      withConfig(config): { server+: { standalone+: { config: config } } },
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { server+: { standalone+: { config+: config } } },
      withEnabled(enabled): { server+: { standalone+: { enabled: enabled } } },
    },
    statefulSet: {
      securityContext: {
        withContainer(container): { server+: { statefulSet+: { securityContext+: { container: container } } } },
        // **Note:** This function merges passed data with existing values
        withContainerMixin(container): { server+: { statefulSet+: { securityContext+: { container+: container } } } },
        withPod(pod): { server+: { statefulSet+: { securityContext+: { pod: pod } } } },
        // **Note:** This function merges passed data with existing values
        withPodMixin(pod): { server+: { statefulSet+: { securityContext+: { pod+: pod } } } },
      },
      withAnnotations(annotations): { server+: { statefulSet+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { statefulSet+: { annotations+: annotations } } },
      withSecurityContext(securityContext): { server+: { statefulSet+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { server+: { statefulSet+: { securityContext+: securityContext } } },
    },
    withAffinity(affinity): { server+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { server+: { affinity+: affinity } },
    withAnnotations(annotations): { server+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { server+: { annotations+: annotations } },
    withAuditStorage(auditStorage): { server+: { auditStorage: auditStorage } },
    // **Note:** This function merges passed data with existing values
    withAuditStorageMixin(auditStorage): { server+: { auditStorage+: auditStorage } },
    withAuthDelegator(authDelegator): { server+: { authDelegator: authDelegator } },
    // **Note:** This function merges passed data with existing values
    withAuthDelegatorMixin(authDelegator): { server+: { authDelegator+: authDelegator } },
    withDataStorage(dataStorage): { server+: { dataStorage: dataStorage } },
    // **Note:** This function merges passed data with existing values
    withDataStorageMixin(dataStorage): { server+: { dataStorage+: dataStorage } },
    withDev(dev): { server+: { dev: dev } },
    // **Note:** This function merges passed data with existing values
    withDevMixin(dev): { server+: { dev+: dev } },
    withEnabled(enabled): { server+: { enabled: enabled } },
    withEnterpriseLicense(enterpriseLicense): { server+: { enterpriseLicense: enterpriseLicense } },
    // **Note:** This function merges passed data with existing values
    withEnterpriseLicenseMixin(enterpriseLicense): { server+: { enterpriseLicense+: enterpriseLicense } },
    withExtraArgs(extraArgs): { server+: { extraArgs: extraArgs } },
    withExtraContainers(extraContainers): { server+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { server+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvironmentVars(extraEnvironmentVars): { server+: { extraEnvironmentVars: extraEnvironmentVars } },
    // **Note:** This function merges passed data with existing values
    withExtraEnvironmentVarsMixin(extraEnvironmentVars): { server+: { extraEnvironmentVars+: extraEnvironmentVars } },
    withExtraInitContainers(extraInitContainers): { server+: { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraInitContainersMixin(extraInitContainers): { server+: { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    withExtraLabels(extraLabels): { server+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { server+: { extraLabels+: extraLabels } },
    withExtraPorts(extraPorts): { server+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { server+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withExtraSecretEnvironmentVars(extraSecretEnvironmentVars): { server+: { extraSecretEnvironmentVars: if std.isArray(v=extraSecretEnvironmentVars) then extraSecretEnvironmentVars else [extraSecretEnvironmentVars] } },
    // **Note:** This function appends passed data to existing values
    withExtraSecretEnvironmentVarsMixin(extraSecretEnvironmentVars): { server+: { extraSecretEnvironmentVars+: if std.isArray(v=extraSecretEnvironmentVars) then extraSecretEnvironmentVars else [extraSecretEnvironmentVars] } },
    withExtraVolumes(extraVolumes): { server+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { server+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withHa(ha): { server+: { ha: ha } },
    // **Note:** This function merges passed data with existing values
    withHaMixin(ha): { server+: { ha+: ha } },
    withHostAliases(hostAliases): { server+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { server+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withHostNetwork(hostNetwork): { server+: { hostNetwork: hostNetwork } },
    withHttproute(httproute): { server+: { httproute: httproute } },
    // **Note:** This function merges passed data with existing values
    withHttprouteMixin(httproute): { server+: { httproute+: httproute } },
    withImage(image): { server+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { server+: { image+: image } },
    withIncludeConfigAnnotation(includeConfigAnnotation): { server+: { includeConfigAnnotation: includeConfigAnnotation } },
    withIngress(ingress): { server+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { server+: { ingress+: ingress } },
    withLivenessProbe(livenessProbe): { server+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { server+: { livenessProbe+: livenessProbe } },
    withLogFormat(logFormat): { server+: { logFormat: logFormat } },
    withLogLevel(logLevel): { server+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { server+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { server+: { networkPolicy+: networkPolicy } },
    withNodeSelector(nodeSelector): { server+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { server+: { nodeSelector+: nodeSelector } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { server+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { server+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    withPostStart(postStart): { server+: { postStart: if std.isArray(v=postStart) then postStart else [postStart] } },
    // **Note:** This function appends passed data to existing values
    withPostStartMixin(postStart): { server+: { postStart+: if std.isArray(v=postStart) then postStart else [postStart] } },
    withPreStopSleepSeconds(preStopSleepSeconds): { server+: { preStopSleepSeconds: preStopSleepSeconds } },
    withPriorityClassName(priorityClassName): { server+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { server+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { server+: { readinessProbe+: readinessProbe } },
    withResources(resources): { server+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { server+: { resources+: resources } },
    withRoute(route): { server+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { server+: { route+: route } },
    withService(service): { server+: { service: service } },
    withServiceAccount(serviceAccount): { server+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { server+: { serviceAccount+: serviceAccount } },
    withServiceCA(serviceCA): { server+: { serviceCA: serviceCA } },
    // **Note:** This function merges passed data with existing values
    withServiceCAMixin(serviceCA): { server+: { serviceCA+: serviceCA } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { server+: { service+: service } },
    withShareProcessNamespace(shareProcessNamespace): { server+: { shareProcessNamespace: shareProcessNamespace } },
    withStandalone(standalone): { server+: { standalone: standalone } },
    // **Note:** This function merges passed data with existing values
    withStandaloneMixin(standalone): { server+: { standalone+: standalone } },
    withStatefulSet(statefulSet): { server+: { statefulSet: statefulSet } },
    // **Note:** This function merges passed data with existing values
    withStatefulSetMixin(statefulSet): { server+: { statefulSet+: statefulSet } },
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { server+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { server+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { server+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withTopologySpreadConstraints(topologySpreadConstraints): { server+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { server+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategyType(updateStrategyType): { server+: { updateStrategyType: updateStrategyType } },
    withVolumeMounts(volumeMounts): { server+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { server+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    withVolumes(volumes): { server+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { server+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  serverTelemetry: {
    prometheusRules: {
      // Transforms each element using the function f.
      mapRules(f): { serverTelemetry+: { prometheusRules+: { rules: std.map(f, super.rules) } } },
      withEnabled(enabled): { serverTelemetry+: { prometheusRules+: { enabled: enabled } } },
      withRules(rules): { serverTelemetry+: { prometheusRules+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { serverTelemetry+: { prometheusRules+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
      withSelectors(selectors): { serverTelemetry+: { prometheusRules+: { selectors: selectors } } },
      // **Note:** This function merges passed data with existing values
      withSelectorsMixin(selectors): { serverTelemetry+: { prometheusRules+: { selectors+: selectors } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { serverTelemetry+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      withAuthorization(authorization): { serverTelemetry+: { serviceMonitor+: { authorization: authorization } } },
      // **Note:** This function merges passed data with existing values
      withAuthorizationMixin(authorization): { serverTelemetry+: { serviceMonitor+: { authorization+: authorization } } },
      withEnabled(enabled): { serverTelemetry+: { serviceMonitor+: { enabled: enabled } } },
      withInterval(interval): { serverTelemetry+: { serviceMonitor+: { interval: interval } } },
      withMetricRelabelings(metricRelabelings): { serverTelemetry+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { serverTelemetry+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      withScrapeTimeout(scrapeTimeout): { serverTelemetry+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      withSelectors(selectors): { serverTelemetry+: { serviceMonitor+: { selectors: selectors } } },
      // **Note:** This function merges passed data with existing values
      withSelectorsMixin(selectors): { serverTelemetry+: { serviceMonitor+: { selectors+: selectors } } },
      withTlsConfig(tlsConfig): { serverTelemetry+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { serverTelemetry+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    withPrometheusRules(prometheusRules): { serverTelemetry+: { prometheusRules: prometheusRules } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRulesMixin(prometheusRules): { serverTelemetry+: { prometheusRules+: prometheusRules } },
    withServiceMonitor(serviceMonitor): { serverTelemetry+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { serverTelemetry+: { serviceMonitor+: serviceMonitor } },
  },
  ui: {
    // Transforms each element using the function f.
    mapServiceIPFamilies(f): { ui+: { serviceIPFamilies: std.map(f, super.serviceIPFamilies) } },
    withActiveVaultPodOnly(activeVaultPodOnly): { ui+: { activeVaultPodOnly: activeVaultPodOnly } },
    withAnnotations(annotations): { ui+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ui+: { annotations+: annotations } },
    withEnabled(enabled): { ui+: { enabled: enabled } },
    withExternalPort(externalPort): { ui+: { externalPort: externalPort } },
    withExternalTrafficPolicy(externalTrafficPolicy): { ui+: { externalTrafficPolicy: externalTrafficPolicy } },
    withPublishNotReadyAddresses(publishNotReadyAddresses): { ui+: { publishNotReadyAddresses: publishNotReadyAddresses } },
    withServiceIPFamilies(serviceIPFamilies): { ui+: { serviceIPFamilies: if std.isArray(v=serviceIPFamilies) then serviceIPFamilies else [serviceIPFamilies] } },
    // **Note:** This function appends passed data to existing values
    withServiceIPFamiliesMixin(serviceIPFamilies): { ui+: { serviceIPFamilies+: if std.isArray(v=serviceIPFamilies) then serviceIPFamilies else [serviceIPFamilies] } },
    withServiceIPFamilyPolicy(serviceIPFamilyPolicy): { ui+: { serviceIPFamilyPolicy: serviceIPFamilyPolicy } },
    withServiceNodePort(serviceNodePort): { ui+: { serviceNodePort: serviceNodePort } },
    withServiceType(serviceType): { ui+: { serviceType: serviceType } },
    withTargetPort(targetPort): { ui+: { targetPort: targetPort } },
  },
  withCsi(csi): { csi: csi },
  // **Note:** This function merges passed data with existing values
  withCsiMixin(csi): { csi+: csi },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withInjector(injector): { injector: injector },
  // **Note:** This function merges passed data with existing values
  withInjectorMixin(injector): { injector+: injector },
  withServer(server): { server: server },
  // **Note:** This function merges passed data with existing values
  withServerMixin(server): { server+: server },
  withServerTelemetry(serverTelemetry): { serverTelemetry: serverTelemetry },
  // **Note:** This function merges passed data with existing values
  withServerTelemetryMixin(serverTelemetry): { serverTelemetry+: serverTelemetry },
  withUi(ui): { ui: ui },
  // **Note:** This function merges passed data with existing values
  withUiMixin(ui): { ui+: ui },
}
