package onegpu_test

import (
	"go/ast"
	"go/parser"
	"go/token"
	"io/fs"
	"sort"
	"strings"
	"testing"
)

// parseNonTest parses the non-test files of a directory (build tags are ignored: every file counts).
func parseNonTest(t *testing.T, dir string) []*ast.File {
	t.Helper()
	pkgs, err := parser.ParseDir(token.NewFileSet(), dir, func(fi fs.FileInfo) bool { return !strings.HasSuffix(fi.Name(), "_test.go") }, 0)
	if err != nil {
		t.Fatal(err)
	}
	var files []*ast.File
	for _, p := range pkgs {
		for _, f := range p.Files {
			files = append(files, f)
		}
	}
	return files
}

// driverRef returns X for an expression driver.X.
func driverRef(e ast.Expr) (string, bool) {
	if se, ok := e.(*ast.SelectorExpr); ok {
		if id, ok := se.X.(*ast.Ident); ok && id.Name == "driver" {
			return se.Sel.Name, true
		}
	}
	return "", false
}

// TestReexportsMatchDriver checks that the constants the root re-exports from the driver package keep the driver's
// spelling and that no constant of a type the root aliases is left out.
func TestReexportsMatchDriver(t *testing.T) {
	// Root: aliased driver types and constants that are driver constants.
	aliased := map[string]string{}   // driver type -> root alias name
	rootConst := map[string]string{} // root const name -> driver const name
	for _, f := range parseNonTest(t, ".") {
		for _, d := range f.Decls {
			g, ok := d.(*ast.GenDecl)
			if !ok {
				continue
			}
			for _, sp := range g.Specs {
				switch sp := sp.(type) {
				case *ast.TypeSpec:
					if sp.Assign.IsValid() {
						if x, ok := driverRef(sp.Type); ok {
							aliased[x] = sp.Name.Name
						}
					}
				case *ast.ValueSpec:
					if g.Tok != token.CONST {
						continue
					}
					for i, n := range sp.Names {
						if i < len(sp.Values) {
							if x, ok := driverRef(sp.Values[i]); ok {
								rootConst[n.Name] = x
							}
						}
					}
				}
			}
		}
	}
	// Driver: exported constants with the type they have in their block.
	driverConst := map[string]string{} // const -> type name ("" when untyped)
	for _, f := range parseNonTest(t, "driver") {
		for _, d := range f.Decls {
			g, ok := d.(*ast.GenDecl)
			if !ok || g.Tok != token.CONST {
				continue
			}
			typ := ""
			for _, sp := range g.Specs {
				vs := sp.(*ast.ValueSpec)
				if vs.Type != nil {
					if id, ok := vs.Type.(*ast.Ident); ok {
						typ = id.Name
					} else {
						typ = ""
					}
				} else if len(vs.Values) > 0 {
					typ = ""
				}
				for _, n := range vs.Names {
					if n.IsExported() {
						driverConst[n.Name] = typ
					}
				}
			}
		}
	}
	var problems []string
	for root, drv := range rootConst {
		if root != drv {
			problems = append(problems, "root "+root+" re-exports driver."+drv+" under another name")
		}
		if _, ok := driverConst[drv]; !ok {
			problems = append(problems, "root "+root+" re-exports driver."+drv+", which does not exist")
		}
	}
	for c, typ := range driverConst {
		if typ == "" {
			continue
		}
		if _, ok := aliased[typ]; !ok {
			continue
		}
		if _, ok := rootConst[c]; !ok {
			problems = append(problems, "driver."+c+" ("+typ+") is not re-exported by the root")
		}
	}
	sort.Strings(problems)
	for _, p := range problems {
		t.Error(p)
	}
	if len(rootConst) < 100 {
		t.Errorf("found only %d re-exported constants; the scan is broken", len(rootConst))
	}
}
