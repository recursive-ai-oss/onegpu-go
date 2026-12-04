// Command vkgen turns vk.xml into the Go declarations of the Vulkan backend:
// enums, structs and typed wrappers over the C functions, for the Vulkan
// versions and extensions listed in wantExtensions.
//
// Usage: vkgen -xml vk.xml -out ../../internal/backend/vulkan/internal/vk
package main

import (
	"bytes"
	"encoding/xml"
	"flag"
	"fmt"
	"go/format"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
)

// Extensions whose declarations are generated, besides Vulkan 1.0 to 1.3.
var wantExtensions = []string{
	"VK_KHR_surface", "VK_KHR_swapchain", "VK_KHR_xlib_surface", "VK_KHR_xcb_surface", "VK_KHR_wayland_surface",
	"VK_KHR_win32_surface", "VK_EXT_debug_utils", "VK_KHR_cooperative_matrix", "VK_EXT_memory_budget",
	"VK_KHR_shader_bfloat16", "VK_KHR_portability_enumeration", "VK_KHR_portability_subset",
	"VK_EXT_shader_atomic_float", "VK_EXT_layer_settings", "VK_KHR_present_id", "VK_KHR_present_wait",
	"VK_EXT_device_fault", "VK_EXT_validation_features", "VK_KHR_calibrated_timestamps", "VK_EXT_calibrated_timestamps",
}

type xmlRegistry struct {
	Types struct {
		Types []xType `xml:"type"`
	} `xml:"types"`
	Enums    []xEnums `xml:"enums"`
	Commands struct {
		Commands []xCommand `xml:"command"`
	} `xml:"commands"`
	Features   []xFeature   `xml:"feature"`
	Extensions []xExtension `xml:"extensions>extension"`
}

type xType struct {
	Category string    `xml:"category,attr"`
	Name     string    `xml:"name,attr"`
	Alias    string    `xml:"alias,attr"`
	API      string    `xml:"api,attr"`
	Requires string    `xml:"requires,attr"`
	BitVals  string    `xml:"bitvalues,attr"`
	Members  []xMember `xml:"member"`
	Inner    string    `xml:",innerxml"`
}

type xMember struct {
	API   string `xml:"api,attr"`
	Inner string `xml:",innerxml"`
	Vals  string `xml:"values,attr"`
}

type xEnums struct {
	Name     string  `xml:"name,attr"`
	Type     string  `xml:"type,attr"`
	BitWidth string  `xml:"bitwidth,attr"`
	Enums    []xEnum `xml:"enum"`
}

type xEnum struct {
	Name    string `xml:"name,attr"`
	Value   string `xml:"value,attr"`
	BitPos  string `xml:"bitpos,attr"`
	Offset  string `xml:"offset,attr"`
	ExtNum  string `xml:"extnumber,attr"`
	Dir     string `xml:"dir,attr"`
	Extends string `xml:"extends,attr"`
	Alias   string `xml:"alias,attr"`
	API     string `xml:"api,attr"`
	Deprec  string `xml:"deprecated,attr"`
}

type xCommand struct {
	Name   string   `xml:"name,attr"`
	Alias  string   `xml:"alias,attr"`
	API    string   `xml:"api,attr"`
	Proto  xMember  `xml:"proto"`
	Params []xParam `xml:"param"`
}

type xParam struct {
	API   string `xml:"api,attr"`
	Inner string `xml:",innerxml"`
	Len   string `xml:"len,attr"`
}

type xRequire struct {
	API   string `xml:"api,attr"`
	Types []struct {
		Name string `xml:"name,attr"`
	} `xml:"type"`
	Commands []struct {
		Name string `xml:"name,attr"`
	} `xml:"command"`
	Enums []xEnum `xml:"enum"`
}

type xFeature struct {
	API      string     `xml:"api,attr"`
	Name     string     `xml:"name,attr"`
	Requires []xRequire `xml:"require"`
}

type xExtension struct {
	Name      string     `xml:"name,attr"`
	Number    string     `xml:"number,attr"`
	Supported string     `xml:"supported,attr"`
	Requires  []xRequire `xml:"require"`
}

var (
	reType = regexp.MustCompile(`<type>([^<]+)</type>`)
	reName = regexp.MustCompile(`<name[^>]*>([^<]+)</name>`)
	reEnum = regexp.MustCompile(`<enum>([^<]+)</enum>`)
	reCmt  = regexp.MustCompile(`(?s)<comment>.*?</comment>`)
	reTag  = regexp.MustCompile(`<[^>]+>`)
)

// field is a parsed member or parameter declaration.
type field struct {
	Name   string
	Base   string // C base type name
	Ptrs   int    // pointer depth
	Const  bool
	Arr    []string // array dimensions (numbers or constant names)
	Bits   bool     // bitfield
	Struct bool
}

func parseDecl(inner string) (field, error) {
	inner = reCmt.ReplaceAllString(inner, "")
	var f field
	tm := reType.FindStringSubmatch(inner)
	nm := reName.FindStringSubmatch(inner)
	if tm == nil || nm == nil {
		return f, fmt.Errorf("cannot parse %q", inner)
	}
	f.Base, f.Name = tm[1], nm[1]
	ti := strings.Index(inner, "</type>")
	pre := inner[:strings.Index(inner, "<type>")]
	mid := inner[ti+7 : strings.Index(inner, "<name")]
	post := inner[strings.Index(inner, "</name>")+7:]
	f.Const = strings.Contains(pre, "const")
	f.Struct = strings.Contains(pre, "struct")
	f.Ptrs = strings.Count(mid, "*")
	if strings.Contains(post, ":") {
		f.Bits = true
	}
	// Array dimensions: [4] or [<enum>NAME</enum>].
	for {
		i := strings.Index(post, "[")
		if i < 0 {
			break
		}
		j := strings.Index(post, "]")
		dim := reTag.ReplaceAllString(post[i+1:j], "")
		f.Arr = append(f.Arr, strings.TrimSpace(dim))
		post = post[j+1:]
	}
	return f, nil
}

type gen struct {
	reg       *xmlRegistry
	structs   map[string]*xType
	handles   map[string]bool   // true: dispatchable
	bitmasks  map[string]string // Flags type -> bits type ("" if none)
	bitsFlags map[string]string // bits type -> flags type
	wide      map[string]bool   // 64-bit flag types (both names)
	enums     map[string]*xEnums
	consts    map[string]*enumVal
	aliasType map[string]string
	basetypes map[string]string
	apiConsts map[string]string
	needTypes map[string]bool
	needCmds  map[string]bool
	cmds      map[string]*xCommand
	enumVals  map[string][]enumVal // enum type -> values
	sizes     map[string][2]int
}

type enumVal struct {
	Name, Value string
	Alias       string
}

func main() {
	xmlPath := flag.String("xml", "vk.xml", "path to vk.xml")
	out := flag.String("out", "", "output directory")
	flag.Parse()
	data, err := os.ReadFile(*xmlPath)
	if err != nil {
		fatal(err)
	}
	var reg xmlRegistry
	if err := xml.Unmarshal(data, &reg); err != nil {
		fatal(err)
	}
	g := &gen{reg: &reg}
	g.index()
	g.require()
	files := g.emit()
	for name, src := range files {
		b, err := format.Source(src)
		if err != nil {
			os.WriteFile(filepath.Join(*out, name+".broken"), src, 0o644)
			fatal(fmt.Errorf("%s: %v", name, err))
		}
		if err := os.WriteFile(filepath.Join(*out, name), b, 0o644); err != nil {
			fatal(err)
		}
	}
}

func fatal(err error) {
	fmt.Fprintln(os.Stderr, "vkgen:", err)
	os.Exit(1)
}

func vulkanAPI(api string) bool {
	if api == "" {
		return true
	}
	for _, a := range strings.Split(api, ",") {
		if a == "vulkan" {
			return true
		}
	}
	return false
}

func (g *gen) index() {
	g.structs = map[string]*xType{}
	g.handles = map[string]bool{}
	g.bitmasks = map[string]string{}
	g.bitsFlags = map[string]string{}
	g.wide = map[string]bool{}
	g.enums = map[string]*xEnums{}
	g.aliasType = map[string]string{}
	g.basetypes = map[string]string{}
	g.apiConsts = map[string]string{}
	g.cmds = map[string]*xCommand{}
	g.enumVals = map[string][]enumVal{}
	g.sizes = map[string][2]int{}
	for i := range g.reg.Types.Types {
		t := &g.reg.Types.Types[i]
		if !vulkanAPI(t.API) {
			continue
		}
		switch t.Category {
		case "struct", "union":
			if t.Alias != "" {
				g.aliasType[t.Name] = t.Alias
				continue
			}
			g.structs[t.Name] = t
		case "handle":
			if t.Alias != "" {
				g.aliasType[t.Name] = t.Alias
				continue
			}
			nm := reName.FindStringSubmatch(t.Inner)
			g.handles[nm[1]] = strings.Contains(t.Inner, "VK_DEFINE_HANDLE")
		case "bitmask":
			if t.Alias != "" {
				g.aliasType[t.Name] = t.Alias
				continue
			}
			nm := reName.FindStringSubmatch(t.Inner)
			bits := t.Requires
			if bits == "" {
				bits = t.BitVals
			}
			g.bitmasks[nm[1]] = bits
			if bits != "" {
				g.bitsFlags[bits] = nm[1]
			}
			if strings.Contains(t.Inner, "VkFlags64") {
				g.wide[nm[1]] = true
				if bits != "" {
					g.wide[bits] = true
				}
			}
		case "basetype":
			nm := reName.FindStringSubmatch(t.Inner)
			tm := reType.FindStringSubmatch(t.Inner)
			if nm != nil && tm != nil {
				g.basetypes[nm[1]] = tm[1]
			}
		case "enum":
			if t.Alias != "" {
				g.aliasType[t.Name] = t.Alias
			}
		}
	}
	for i := range g.reg.Enums {
		e := &g.reg.Enums[i]
		if e.Name == "API Constants" {
			for _, c := range e.Enums {
				if c.Alias != "" {
					g.apiConsts[c.Name] = "alias:" + c.Alias
				} else {
					g.apiConsts[c.Name] = c.Value
				}
			}
			continue
		}
		g.enums[e.Name] = e
		if e.BitWidth == "64" {
			g.wide[e.Name] = true
			if f, ok := g.bitsFlags[e.Name]; ok {
				g.wide[f] = true
			}
		}
		for _, c := range e.Enums {
			if !vulkanAPI(c.API) {
				continue
			}
			g.enumVals[e.Name] = append(g.enumVals[e.Name], g.valueOf(c, "", e.Type == "bitmask"))
		}
	}
	for i := range g.reg.Commands.Commands {
		c := &g.reg.Commands.Commands[i]
		if !vulkanAPI(c.API) {
			continue
		}
		name := c.Name
		if name == "" {
			nm := reName.FindStringSubmatch(c.Proto.Inner)
			name = nm[1]
			c.Name = name
		}
		g.cmds[name] = c
	}
}

func (g *gen) valueOf(c xEnum, extNum string, bit bool) enumVal {
	v := enumVal{Name: c.Name}
	switch {
	case c.Alias != "":
		v.Alias = c.Alias
	case c.BitPos != "":
		v.Value = "1<<" + c.BitPos
	case c.Offset != "":
		n := c.ExtNum
		if n == "" {
			n = extNum
		}
		en, _ := strconv.Atoi(n)
		off, _ := strconv.Atoi(c.Offset)
		val := 1000000000 + (en-1)*1000 + off
		if c.Dir == "-" {
			val = -val
		}
		v.Value = strconv.Itoa(val)
	default:
		v.Value = c.Value
	}
	return v
}

func (g *gen) require() {
	g.needTypes = map[string]bool{}
	g.needCmds = map[string]bool{}
	handle := func(reqs []xRequire, extNum string) {
		for _, r := range reqs {
			if !vulkanAPI(r.API) {
				continue
			}
			for _, t := range r.Types {
				g.needTypes[t.Name] = true
			}
			for _, c := range r.Commands {
				g.needCmds[c.Name] = true
			}
			for _, e := range r.Enums {
				if e.Extends == "" || !vulkanAPI(e.API) {
					continue
				}
				g.enumVals[e.Extends] = append(g.enumVals[e.Extends], g.valueOf(e, extNum, false))
			}
		}
	}
	for _, f := range g.reg.Features {
		if !vulkanAPI(f.API) {
			continue
		}
		for _, v := range []string{"1_0", "1_1", "1_2", "1_3"} {
			switch f.Name {
			case "VK_VERSION_" + v, "VK_BASE_VERSION_" + v, "VK_COMPUTE_VERSION_" + v, "VK_GRAPHICS_VERSION_" + v:
				handle(f.Requires, "")
			}
		}
	}
	want := map[string]bool{}
	for _, w := range wantExtensions {
		want[w] = true
	}
	for _, e := range g.reg.Extensions {
		if want[e.Name] && vulkanAPI(e.Supported) {
			delete(want, e.Name)
			handle(e.Requires, e.Number)
		}
	}
	// Closure: types used by required commands and structs.
	var visit func(name string)
	seen := map[string]bool{}
	visit = func(name string) {
		if a, ok := g.aliasType[name]; ok {
			visit(a)
			return
		}
		if seen[name] {
			return
		}
		seen[name] = true
		g.needTypes[name] = true
		if s, ok := g.structs[name]; ok {
			for _, m := range s.Members {
				if !vulkanAPI(m.API) {
					continue
				}
				f, err := parseDecl(m.Inner)
				if err == nil {
					visit(f.Base)
				}
			}
		}
		if fl, ok := g.bitsFlags[name]; ok {
			visit(fl)
		}
		if b := g.bitmasks[name]; b != "" {
			visit(b)
		}
	}
	for n := range g.needTypes {
		visit(n)
	}
	for n := range g.needCmds {
		c := g.cmds[n]
		if c == nil || c.Alias != "" {
			continue
		}
		pr, _ := parseDecl(c.Proto.Inner)
		visit(pr.Base)
		for _, p := range c.Params {
			if !vulkanAPI(p.API) {
				continue
			}
			f, err := parseDecl(p.Inner)
			if err == nil {
				visit(f.Base)
			}
		}
	}
}

// ---- naming ----

var vendorTags = map[string]bool{"KHR": true, "EXT": true, "NV": true, "AMD": true, "INTEL": true, "ARM": true, "QCOM": true, "IMG": true, "MESA": true, "GOOGLE": true, "NVX": true, "HUAWEI": true, "VALVE": true, "FUCHSIA": true, "MVK": true, "ANDROID": true, "LUNARG": true, "SEC": true, "NN": true, "QNX": true, "MSFT": true, "OHOS": true, "EXT64": true}

func camel(s string) string {
	var b strings.Builder
	for _, tok := range strings.Split(s, "_") {
		if tok == "" {
			continue
		}
		hasDigit := strings.ContainsAny(tok, "0123456789")
		switch {
		case vendorTags[tok]:
			b.WriteString(tok)
		case hasDigit:
			b.WriteString(tok)
		default:
			b.WriteString(tok[:1] + strings.ToLower(tok[1:]))
		}
	}
	return b.String()
}

func goType(name string) string {
	return strings.TrimPrefix(name, "Vk")
}

func constName(c string) string {
	return camel(strings.TrimPrefix(c, "VK_"))
}

var goKeywords = map[string]bool{"type": true, "func": true, "range": true, "map": true, "chan": true, "go": true, "var": true, "select": true, "interface": true, "package": true, "import": true, "len": true, "cap": true, "new": true, "make": true, "string": true}

func goParam(n string) string {
	if goKeywords[n] {
		return n + "_"
	}
	return n
}

// ---- type mapping ----

var primitive = map[string]string{
	"uint8_t": "uint8", "int8_t": "int8", "uint16_t": "uint16", "int16_t": "int16", "uint32_t": "uint32",
	"int32_t": "int32", "uint64_t": "uint64", "int64_t": "int64", "size_t": "uintptr", "int": "int32",
	"float": "float32", "double": "float64", "char": "byte",
	"Display": "", "VisualID": "uintptr", "Window": "uintptr", "xcb_connection_t": "", "xcb_window_t": "uint32",
	"xcb_visualid_t": "uint32", "wl_display": "", "wl_surface": "", "HINSTANCE": "uintptr", "HWND": "uintptr",
	"HANDLE": "uintptr", "DWORD": "uint32", "LPCWSTR": "uintptr", "HMONITOR": "uintptr",
	"SECURITY_ATTRIBUTES": "", "RROutput": "uintptr", "zx_handle_t": "uint32",
}

var primSize = map[string]int{"uint8": 1, "int8": 1, "byte": 1, "uint16": 2, "int16": 2, "uint32": 4, "int32": 4, "uint64": 8, "int64": 8, "uintptr": 8, "float32": 4, "float64": 8}

// baseGo returns the Go type of a C base type and whether it is a platform
// opaque (only usable behind a pointer).
func (g *gen) baseGo(base string) (string, bool, error) {
	if a, ok := g.aliasType[base]; ok {
		base = a
	}
	if t, ok := primitive[base]; ok {
		if t == "" {
			return "", true, nil
		}
		return t, false, nil
	}
	if bt, ok := g.basetypes[base]; ok {
		if p, ok := primitive[bt]; ok && p != "" {
			return goType(base), false, nil
		}
		return "", true, nil
	}
	if _, ok := g.handles[base]; ok {
		return goType(base), false, nil
	}
	if _, ok := g.structs[base]; ok {
		return goType(base), false, nil
	}
	if _, ok := g.bitmasks[base]; ok {
		return goType(base), false, nil
	}
	if _, ok := g.bitsFlags[base]; ok {
		return goType(base), false, nil
	}
	if _, ok := g.enums[base]; ok {
		return goType(base), false, nil
	}
	if base == "void" {
		return "", true, nil
	}
	if strings.HasPrefix(base, "PFN_") {
		return "uintptr", false, nil
	}
	return "", false, fmt.Errorf("unknown type %q", base)
}

func (g *gen) arrayLen(s string) (int, error) {
	if n, err := strconv.Atoi(s); err == nil {
		return n, nil
	}
	v, ok := g.apiConsts[s]
	if !ok {
		return 0, fmt.Errorf("unknown array constant %q", s)
	}
	return strconv.Atoi(v)
}

// fieldType gives the Go type text of a struct member.
func (g *gen) fieldType(f field) (string, error) {
	bt, opaque, err := g.baseGo(f.Base)
	if err != nil {
		return "", err
	}
	var t string
	switch {
	case f.Ptrs == 0:
		if opaque {
			return "", fmt.Errorf("opaque by value %q", f.Base)
		}
		t = bt
	case opaque || f.Base == "void":
		t = "unsafe.Pointer"
		if f.Ptrs > 1 {
			t = strings.Repeat("*", f.Ptrs-1) + "unsafe.Pointer"
		}
	default:
		if _, isHandle := g.handles[f.Base]; isHandle {
			t = strings.Repeat("*", f.Ptrs) + bt
		} else {
			t = strings.Repeat("*", f.Ptrs) + bt
		}
	}
	for i := len(f.Arr) - 1; i >= 0; i-- {
		n, err := g.arrayLen(f.Arr[i])
		if err != nil {
			return "", err
		}
		t = fmt.Sprintf("[%d]%s", n, t)
	}
	return t, nil
}

// sizeAlign computes C size and alignment (LP64) of a type by Go type name.
func (g *gen) sizeAlign(base string, ptrs int, arr []string) ([2]int, error) {
	var sa [2]int
	if ptrs > 0 {
		sa = [2]int{8, 8}
	} else {
		if a, ok := g.aliasType[base]; ok {
			base = a
		}
		bt, opaque, err := g.baseGo(base)
		if err != nil {
			return sa, err
		}
		if opaque {
			return sa, fmt.Errorf("opaque %s by value", base)
		}
		if n, ok := primSize[bt]; ok {
			sa = [2]int{n, n}
		} else if _, ok := g.handles[base]; ok {
			sa = [2]int{8, 8}
		} else if s, ok := g.structs[base]; ok {
			var err error
			sa, err = g.structSize(s)
			if err != nil {
				return sa, err
			}
		} else if _, ok := g.enums[base]; ok {
			sa = [2]int{4, 4}
			if g.wide[base] {
				sa = [2]int{8, 8}
			}
		} else if _, ok := g.bitmasks[base]; ok {
			sa = [2]int{4, 4}
			if g.wide[base] {
				sa = [2]int{8, 8}
			}
		} else if _, ok := g.bitsFlags[base]; ok {
			sa = [2]int{4, 4}
			if g.wide[base] {
				sa = [2]int{8, 8}
			}
		} else if bt2, ok := g.basetypes[base]; ok {
			n := primSize[primitive[bt2]]
			sa = [2]int{n, n}
		} else {
			return sa, fmt.Errorf("no size for %s", base)
		}
	}
	for _, d := range arr {
		n, err := g.arrayLen(d)
		if err != nil {
			return sa, err
		}
		sa[0] *= n
	}
	return sa, nil
}

func (g *gen) structSize(s *xType) ([2]int, error) {
	if sa, ok := g.sizes[s.Name]; ok {
		return sa, nil
	}
	size, align := 0, 1
	for _, m := range s.Members {
		if !vulkanAPI(m.API) {
			continue
		}
		f, err := parseDecl(m.Inner)
		if err != nil {
			return [2]int{}, err
		}
		if f.Bits {
			return [2]int{}, fmt.Errorf("bitfield in %s", s.Name)
		}
		sa, err := g.sizeAlign(f.Base, f.Ptrs, f.Arr)
		if err != nil {
			return sa, fmt.Errorf("%s.%s: %v", s.Name, f.Name, err)
		}
		if s.Category == "union" {
			if sa[0] > size {
				size = sa[0]
			}
		} else {
			size = (size + sa[1] - 1) / sa[1] * sa[1]
			size += sa[0]
		}
		if sa[1] > align {
			align = sa[1]
		}
	}
	size = (size + align - 1) / align * align
	g.sizes[s.Name] = [2]int{size, align}
	return [2]int{size, align}, nil
}

// ---- emission ----

func (g *gen) emit() map[string][]byte {
	files := map[string][]byte{}
	files["types_gen.go"] = g.emitTypes()
	files["structs_gen.go"] = g.emitStructs()
	files["commands_gen.go"] = g.emitCommands()
	return files
}

const header = "// Code generated by tools/vkgen from vk.xml; DO NOT EDIT.\n\n//go:build (linux && (amd64 || arm64)) || windows\n\n"

func (g *gen) sortedNeeded(pred func(string) bool) []string {
	var out []string
	for n := range g.needTypes {
		if pred(n) {
			out = append(out, n)
		}
	}
	sort.Strings(out)
	return out
}

func (g *gen) emitTypes() []byte {
	var b bytes.Buffer
	b.WriteString(header)
	b.WriteString("package vk\n\n")
	// API constants.
	var names []string
	for n := range g.apiConsts {
		names = append(names, n)
	}
	sort.Strings(names)
	b.WriteString("// API constants.\nconst (\n")
	for _, n := range names {
		v := g.apiConsts[n]
		if strings.HasPrefix(v, "alias:") {
			fmt.Fprintf(&b, "\t%s = %s\n", constName(n), constName(strings.TrimPrefix(v, "alias:")))
			continue
		}
		fmt.Fprintf(&b, "\t%s = %s\n", constName(n), cValue(v))
	}
	b.WriteString(")\n\n")
	// Base types.
	for _, n := range g.sortedNeeded(func(n string) bool { _, ok := g.basetypes[n]; return ok }) {
		if p := primitive[g.basetypes[n]]; p != "" {
			fmt.Fprintf(&b, "type %s %s\n", goType(n), p)
		}
	}
	b.WriteString("\n")
	// Handles.
	for _, n := range g.sortedNeeded(func(n string) bool { _, ok := g.handles[n]; return ok }) {
		if g.handles[n] {
			fmt.Fprintf(&b, "// %s is a dispatchable handle.\ntype %s uintptr\n", goType(n), goType(n))
		} else {
			fmt.Fprintf(&b, "// %s is a non-dispatchable handle.\ntype %s uint64\n", goType(n), goType(n))
		}
	}
	b.WriteString("\n")
	// Flags and enums.
	emitted := map[string]bool{}
	var typeNames []string
	for n := range g.needTypes {
		typeNames = append(typeNames, n)
	}
	sort.Strings(typeNames)
	for _, n := range typeNames {
		if _, ok := g.bitmasks[n]; ok {
			w := "uint32"
			if g.wide[n] {
				w = "uint64"
			}
			fmt.Fprintf(&b, "type %s %s\n", goType(n), w)
			emitted[n] = true
			if bits := g.bitmasks[n]; bits != "" {
				fmt.Fprintf(&b, "type %s = %s\n", goType(bits), goType(n))
				emitted[bits] = true
			}
		}
	}
	for _, n := range typeNames {
		if emitted[n] {
			continue
		}
		if e, ok := g.enums[n]; ok {
			if fl, ok := g.bitsFlags[n]; ok {
				_ = fl
				continue
			}
			w := "int32"
			if e.Type == "bitmask" || g.wide[n] {
				w = "uint32"
				if g.wide[n] {
					w = "uint64"
				}
			}
			fmt.Fprintf(&b, "type %s %s\n", goType(n), w)
			emitted[n] = true
		}
	}
	// Bits without a flags typedef (enum bitmask with no Flags type): treat as flags.
	for _, n := range typeNames {
		if e, ok := g.enums[n]; ok && !emitted[n] && e.Type == "bitmask" {
			w := "uint32"
			if g.wide[n] {
				w = "uint64"
			}
			fmt.Fprintf(&b, "type %s %s\n", goType(n), w)
			emitted[n] = true
		}
	}
	b.WriteString("\n")
	// Enum constants.
	used := map[string]string{}
	final := map[string]string{}
	for n := range g.apiConsts {
		used[constName(n)] = "API Constants"
	}
	for _, n := range typeNames {
		e, ok := g.enums[n]
		if !ok {
			continue
		}
		target := n
		if fl, ok := g.bitsFlags[n]; ok {
			target = fl
		}
		if !g.needTypes[target] && !g.needTypes[n] {
			continue
		}
		vals := g.enumVals[n]
		seen := map[string]bool{}
		fmt.Fprintf(&b, "const (\n")
		for _, v := range vals {
			if strings.HasSuffix(v.Name, "_MAX_ENUM") || strings.HasSuffix(v.Name, "_MAX_ENUM_KHR") || seen[v.Name] {
				continue
			}
			seen[v.Name] = true
			cn := constName(v.Name)
			if g.needTypes[g.vkName(cn)] || g.needTypes["Vk"+cn] {
				cn += "Value"
			}
			if prev, dup := used[cn]; dup {
				fmt.Fprintf(os.Stderr, "vkgen: constant %s of %s clashes with %s; skipped\n", cn, n, prev)
				continue
			}
			used[cn] = n
			final[v.Name] = cn
			val := v.Value
			if v.Alias != "" {
				val = "@" + v.Alias
			} else {
				val = cValue(val)
			}
			fmt.Fprintf(&b, "\t%s %s = %s\n", cn, goType(target), val)
		}
		fmt.Fprintf(&b, ")\n\n")
		_ = e
	}
	out := b.Bytes()
	for k, v := range final {
		out = bytes.ReplaceAll(out, []byte("= @"+k+"\n"), []byte("= "+v+"\n"))
	}
	return out
}

var reUL = regexp.MustCompile(`^\(?(~?)(\d+)(U|ULL|UL)?\)?$`)

func cValue(v string) string {
	v = strings.TrimSpace(v)
	if m := reUL.FindStringSubmatch(v); m != nil {
		n, _ := strconv.ParseUint(m[2], 10, 64)
		if m[1] == "~" {
			if m[3] == "ULL" {
				return fmt.Sprintf("0x%X", ^n)
			}
			return fmt.Sprintf("0x%X", uint32(^n))
		}
		return m[2]
	}
	if strings.Contains(v, ".") {
		return strings.TrimRight(v, "Ff")
	}
	if strings.HasPrefix(v, "(") && strings.HasSuffix(v, ")") {
		return v
	}
	return v
}

func (g *gen) emitStructs() []byte {
	var b bytes.Buffer
	b.WriteString(header)
	b.WriteString("package vk\n\nimport \"unsafe\"\n\n")
	for _, n := range g.sortedNeeded(func(n string) bool { _, ok := g.structs[n]; return ok }) {
		s := g.structs[n]
		if _, err := g.structSize(s); err != nil {
			fmt.Fprintf(os.Stderr, "vkgen: skipping struct %s: %v\n", n, err)
			continue
		}
		if s.Category == "union" {
			sa, _ := g.structSize(s)
			fmt.Fprintf(&b, "// %s is a union of %d bytes.\ntype %s [%d]uint%d\n\n", goType(n), sa[0], goType(n), sa[0]/sa[1], sa[1]*8)
			continue
		}
		fmt.Fprintf(&b, "// %s mirrors the C struct of the same name.\ntype %s struct {\n", goType(n), goType(n))
		stype := ""
		for _, m := range s.Members {
			if !vulkanAPI(m.API) {
				continue
			}
			f, _ := parseDecl(m.Inner)
			t, err := g.fieldType(f)
			if err != nil {
				fatal(fmt.Errorf("%s.%s: %v", n, f.Name, err))
			}
			fn := strings.ToUpper(f.Name[:1]) + f.Name[1:]
			if f.Name == "sType" && m.Vals != "" {
				stype = m.Vals
			}
			fmt.Fprintf(&b, "\t%s %s\n", fn, t)
		}
		b.WriteString("}\n\n")
		if stype != "" {
			fmt.Fprintf(&b, "// New%s returns the struct with its SType set.\nfunc New%s() %s { return %s{SType: %s} }\n\n", goType(n), goType(n), goType(n), goType(n), constName(stype))
		}
	}
	return b.Bytes()
}

type cmdInfo struct {
	c      *xCommand
	name   string
	ret    field
	params []field
	level  string // global, instance, device
}

func (g *gen) emitCommands() []byte {
	var cmds []cmdInfo
	var names []string
	for n := range g.needCmds {
		names = append(names, n)
	}
	sort.Strings(names)
	for _, n := range names {
		c := g.cmds[n]
		if c == nil || c.Alias != "" {
			continue
		}
		ci := cmdInfo{c: c, name: strings.TrimPrefix(n, "vk")}
		ci.ret, _ = parseDecl(c.Proto.Inner)
		for _, p := range c.Params {
			if !vulkanAPI(p.API) {
				continue
			}
			f, err := parseDecl(p.Inner)
			if err != nil {
				fatal(err)
			}
			ci.params = append(ci.params, f)
		}
		first := ""
		if len(ci.params) > 0 && ci.params[0].Ptrs == 0 {
			first = ci.params[0].Base
		}
		switch first {
		case "VkInstance", "VkPhysicalDevice":
			ci.level = "instance"
		case "VkDevice", "VkQueue", "VkCommandBuffer":
			ci.level = "device"
		default:
			ci.level = "global"
		}
		if n == "vkGetDeviceProcAddr" {
			ci.level = "instance"
		}
		if n == "vkGetInstanceProcAddr" {
			continue // resolved from the library by name
		}
		cmds = append(cmds, ci)
	}
	var b bytes.Buffer
	b.WriteString(header)
	b.WriteString("package vk\n\nimport (\n\t\"runtime\"\n\t\"unsafe\"\n\n\t\"recursiveai.org/go/onegpu/internal/backend/ffi\"\n)\n\n")
	for _, level := range []string{"global", "instance", "device"} {
		tn := map[string]string{"global": "GlobalFns", "instance": "InstanceFns", "device": "DeviceFns"}[level]
		fmt.Fprintf(&b, "// %s holds the entry points of %s-level commands; a command the implementation lacks stays zero.\ntype %s struct {\n", tn, level, tn)
		for _, ci := range cmds {
			if ci.level == level {
				fmt.Fprintf(&b, "\tfn%s uintptr\n", ci.name)
			}
		}
		b.WriteString("}\n\n")
		fmt.Fprintf(&b, "// Load fills the table through get, which resolves a command name to an address (0 if absent).\nfunc (f *%s) Load(get func(name string) uintptr) {\n", tn)
		for _, ci := range cmds {
			if ci.level == level {
				fmt.Fprintf(&b, "\tf.fn%s = get(\"vk%s\")\n", ci.name, ci.name)
			}
		}
		b.WriteString("}\n\n")
		fmt.Fprintf(&b, "// Has reports whether the named command (without the vk prefix) was loaded.\nfunc (f *%s) Has(name string) bool {\n\tswitch name {\n", tn)
		for _, ci := range cmds {
			if ci.level == level {
				fmt.Fprintf(&b, "\tcase \"%s\":\n\t\treturn f.fn%s != 0\n", ci.name, ci.name)
			}
		}
		b.WriteString("\t}\n\treturn false\n}\n\n")
		for _, ci := range cmds {
			if ci.level != level {
				continue
			}
			g.emitCall(&b, tn, ci)
		}
	}
	return b.Bytes()
}

func (g *gen) emitCall(b *bytes.Buffer, tn string, ci cmdInfo) {
	var sig, ints, floats, keep []string
	for _, p := range ci.params {
		t, err := g.fieldType(field{Name: p.Name, Base: p.Base, Ptrs: p.Ptrs})
		if err != nil {
			fatal(fmt.Errorf("%s(%s): %v", ci.name, p.Name, err))
		}
		if len(p.Arr) > 0 { // arrays decay to pointers
			t2, _ := g.fieldType(field{Name: p.Name, Base: p.Base, Ptrs: p.Ptrs + 1})
			t = t2
		}
		n := goParam(p.Name)
		sig = append(sig, n+" "+t)
		switch {
		case p.Ptrs > 0 || len(p.Arr) > 0:
			ints = append(ints, fmt.Sprintf("uintptr(unsafe.Pointer(%s))", n))
			keep = append(keep, n)
		case p.Base == "float":
			floats = append(floats, n)
		case p.Base == "double":
			fatal(fmt.Errorf("%s: double argument unsupported", ci.name))
		default:
			ints = append(ints, fmt.Sprintf("uintptr(%s)", n))
		}
	}
	ret := ""
	conv := func(x string) string { return x }
	if !(ci.ret.Base == "void" && ci.ret.Ptrs == 0) {
		t, err := g.fieldType(field{Base: ci.ret.Base, Ptrs: ci.ret.Ptrs})
		if err != nil {
			fatal(err)
		}
		if ci.ret.Ptrs > 0 || strings.HasPrefix(ci.ret.Base, "PFN_") {
			t = "uintptr"
			conv = func(x string) string { return x }
		} else {
			ret = t
			switch t {
			case "uint64", "uintptr":
			default:
				bt, _, _ := g.baseGo(ci.ret.Base)
				_ = bt
			}
			conv = func(x string) string {
				if g.wide[ci.ret.Base] || t == "uint64" || t == "Bool32" && false {
					return t + "(" + x + ")"
				}
				// 32-bit results leave the upper register half undefined.
				if _, isEnum := g.enums[ci.ret.Base]; isEnum || ci.ret.Base == "VkBool32" || t == "uint32" || t == "int32" {
					return t + "(int32(" + x + "))"
				}
				return t + "(" + x + ")"
			}
		}
		if ret == "" {
			ret = t
		}
	}
	fmt.Fprintf(b, "// %s calls vk%s.\nfunc (f *%s) %s(%s)", ci.name, ci.name, tn, ci.name, strings.Join(sig, ", "))
	if ret != "" {
		fmt.Fprintf(b, " %s", ret)
	}
	b.WriteString(" {\n")
	var call string
	if len(floats) > 0 {
		fl := make([]string, len(floats))
		for i, x := range floats {
			fl[i] = x
		}
		call = fmt.Sprintf("ffi.CallF(f.fn%s, []uintptr{%s}, []float32{%s})", ci.name, strings.Join(ints, ", "), strings.Join(fl, ", "))
	} else {
		args := ""
		if len(ints) > 0 {
			args = ", " + strings.Join(ints, ", ")
		}
		call = fmt.Sprintf("ffi.Call(f.fn%s%s)", ci.name, args)
	}
	if ret != "" {
		unsigned32 := false
		_ = unsigned32
		fmt.Fprintf(b, "\tr := %s\n", call)
	} else {
		fmt.Fprintf(b, "\t%s\n", call)
	}
	for _, k := range keep {
		fmt.Fprintf(b, "\truntime.KeepAlive(%s)\n", k)
	}
	if ret != "" {
		fmt.Fprintf(b, "\treturn %s\n", conv("r"))
	}
	b.WriteString("}\n\n")
}

func (g *gen) vkName(s string) string { return "Vk" + s }
