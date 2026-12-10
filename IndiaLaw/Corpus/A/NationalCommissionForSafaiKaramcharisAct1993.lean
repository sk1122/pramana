import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCommissionForSafaiKaramcharisAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(4)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("4", ["(1)", "(1A)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(1)(c)(iii)", "(1)(c)(iv)", "(1)(d)", "(1)(e)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"])]


/-- National Commission for Safai Karamcharis Act, 1993: every section's subdivision paths. Source: India Code the-national-commission-for-safai-karamcharis-act-1993. -/
def index : ActIndex := {
  id := "national-commission-for-safai-karamcharis-act-1993", title := "National Commission for Safai Karamcharis Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCommissionForSafaiKaramcharisAct1993
