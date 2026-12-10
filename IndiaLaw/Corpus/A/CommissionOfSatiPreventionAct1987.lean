import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CommissionOfSatiPreventionAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(1)(c)(i)", "(1)(d)", "(1)(e)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)"])]


/-- Commission of Sati Prevention Act, 1987: every section's subdivision paths. Source: India Code the-commission-of-sati-prevention-act-1987. -/
def index : ActIndex := {
  id := "commission-of-sati-prevention-act-1987", title := "Commission of Sati Prevention Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CommissionOfSatiPreventionAct1987
