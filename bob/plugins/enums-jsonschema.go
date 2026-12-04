package plugins

import (
	"io/fs"

	"github.com/stephenafamo/bob/gen"
)

type EnumsJSONSchemaPlugin[C any] struct{}

func (EnumsJSONSchemaPlugin[C]) Name() string {
	return "enums-jsonschema"
}

func (m EnumsJSONSchemaPlugin[C]) PlugState(state *gen.State[C]) error {
	for _, output := range state.Outputs {
		if output.Key == "enums" {
			template, _ := fs.Sub(templates, "templates/enums-jsonschema")
			output.Templates = append(output.Templates, template)
			break
		}
	}
	return nil
}
