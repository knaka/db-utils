{{- range $enum := $.Enums}}
  // Enum exposes the valid values to swaggest/jsonschema-go.
  func (e {{$enum.Type}}) Enum() []any {
    values := All{{$enum.Type}}()
    ret := make([]any, len(values))
    for i, v := range values {
      ret[i] = v
    }
    return ret
  }
{{end -}}
