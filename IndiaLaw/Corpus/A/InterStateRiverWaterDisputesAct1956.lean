import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InterStateRiverWaterDisputesAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(c)(i)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("5A", [""]),
    ("6", ["(1)", "(2)"]),
    ("6A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(ba)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)"]),
    ("9A", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"]),
    ("14", ["(1)", "(2)", "(3)"])]


/-- Inter State River Water Disputes Act, 1956: every section's subdivision paths. Source: India Code the-inter-state-river-water-disputes-act-1956. -/
def index : ActIndex := {
  id := "inter-state-river-water-disputes-act-1956", title := "Inter State River Water Disputes Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InterStateRiverWaterDisputesAct1956
