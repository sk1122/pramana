import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RequisitioningAndAcquisitionOfImmovablePropertyAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(a)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(1A)", "(1A)(a)", "(1A)(b)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("7", ["(1)", "(1A)", "(2)", "(3)", "(3)(a)", "(4)", "(5)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2A)", "(2A)(a)", "(2A)(a)(i)", "(2A)(b)", "(2A)(b)(i)", "(2A)(c)", "(2A)(c)(i)", "(2B)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(iii)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", [""]),
    ("20A", [""]),
    ("20B", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ea)", "(2)(eb)", "(3)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("25", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("26", ["(1)", "(1)(i)", "(2)"])]


/-- Requisitioning and Acquisition of Immovable Property Act, 1952: every section's subdivision paths. Source: India Code the-requisitioning-and-acquisition-of-immovable-property-act-1952. -/
def index : ActIndex := {
  id := "requisitioning-and-acquisition-of-immovable-property-act-1952", title := "Requisitioning and Acquisition of Immovable Property Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RequisitioningAndAcquisitionOfImmovablePropertyAct1952
