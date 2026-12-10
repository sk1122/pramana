import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ExportQualityControlAndInspectionAct1963
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(ab)", "(ac)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(3)", "(4)", "(5)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("7", ["(1)", "(2)", "(3)", "(3A)", "(4)", "(5)", "(6)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["", "(i)"]),
    ("10", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)", "(6)", "(7)"]),
    ("10A", ["", "(a)"]),
    ("10B", ["", "(a)"]),
    ("10C", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(7)(a)", "(7)(a)(i)", "(7)(a)(ii)"]),
    ("10D", [""]),
    ("10E", [""]),
    ("10F", ["", "(a)"]),
    ("10G", [""]),
    ("10H", ["", "(a)"]),
    ("10J", [""]),
    ("10K", [""]),
    ("10L", ["", "(a)", "(b)"]),
    ("10M", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("10N", ["", "(a)", "(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)"]),
    ("10P", ["(1)", "(1)(a)", "(2)"]),
    ("11", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)"]),
    ("11A", [""]),
    ("11B", ["(1)", "(2)", "(3)"]),
    ("11C", [""]),
    ("12", ["(1)", "(2)", "(2)(a)"]),
    ("13", ["", "(a)", "(b)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("16A", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(ff)", "(2)(g)", "(2)(gg)", "(2)(h)", "(2)(i)", "(3)"]),
    ("18", [""])]


/-- Export Quality Control and Inspection Act, 1963: every section's subdivision paths. Source: India Code the-export-quality-control-and-inspection-act-1963. -/
def index : ActIndex := {
  id := "export-quality-control-and-inspection-act-1963", title := "Export Quality Control and Inspection Act, 1963",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ExportQualityControlAndInspectionAct1963
