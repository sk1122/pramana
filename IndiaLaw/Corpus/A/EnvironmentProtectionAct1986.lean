import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EnvironmentProtectionAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(ca)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", ["(1)", "(2)", "(2)(i)", "(2)(i)(a)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)", "(2)(x)", "(2)(xi)", "(2)(xii)", "(2)(xiii)", "(2)(xiv)", "(3)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(a)"]),
    ("5A", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(4)", "(4)(a)"]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("13", [""]),
    ("14", [""]),
    ("14A", ["(1)", "(2)"]),
    ("14B", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)"]),
    ("15A", ["(1)", "(2)"]),
    ("15B", ["(1)", "(2)"]),
    ("15C", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(5)"]),
    ("15D", ["(1)", "(2)", "(3)", "(4)"]),
    ("15E", [""]),
    ("15F", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(5)"]),
    ("16A", ["(1)", "(2)"]),
    ("16B", [""]),
    ("18", [""]),
    ("19", ["", "(a)", "(b)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(ga)", "(2)(gb)", "(2)(gc)", "(2)(gd)", "(2)(ge)", "(2)(gf)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("26", [""])]


/-- Environment Protection Act, 1986: every section's subdivision paths. Source: India Code the-environment-protection-act-1986. -/
def index : ActIndex := {
  id := "environment-protection-act-1986", title := "Environment Protection Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EnvironmentProtectionAct1986
