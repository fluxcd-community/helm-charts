{{- define "flux2.image" -}}
{{- $image := .component.image -}}
{{- with (.global | default dict).imageRegistry -}}
{{- /* An explicit registry contains a dot or port, or is localhost. */ -}}
{{- $repository := regexReplaceAll "^([^/]*[.:][^/]*|localhost)/" $image "" -}}
{{- $image = printf "%s/%s" (trimSuffix "/" .) $repository -}}
{{- end -}}
{{- if hasPrefix "sha256:" .component.tag -}}
{{- printf "%s@%s" $image .component.tag -}}
{{- else -}}
{{- printf "%s:%s" $image .component.tag -}}
{{- end -}}
{{- end -}}
