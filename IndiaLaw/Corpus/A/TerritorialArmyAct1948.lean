import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TerritorialArmyAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(dd)", "(e)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)"]),
    ("5", ["", "(a)"]),
    ("6", [""]),
    ("6A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)", "(6)(d)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("7A", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("7B", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("10A", ["", "(a)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(aaa)", "(2)(c)", "(2)(d)", "(2)(dd)", "(2)(ddd)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"])]


/-- Territorial Army Act, 1948: every section's subdivision paths. Source: India Code the-territorial-army-act-1948. -/
def index : ActIndex := {
  id := "territorial-army-act-1948", title := "Territorial Army Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TerritorialArmyAct1948
