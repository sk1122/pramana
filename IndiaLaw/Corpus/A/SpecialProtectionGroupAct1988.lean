import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SpecialProtectionGroupAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(1A)", "(1A)(a)", "(1A)(b)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("10", ["(1)", "(1)(a)", "(2)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)"])]


/-- Special Protection Group Act, 1988: every section's subdivision paths. Source: India Code the-special-protection-group-act-1988. -/
def index : ActIndex := {
  id := "special-protection-group-act-1988", title := "Special Protection Group Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SpecialProtectionGroupAct1988
