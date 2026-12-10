import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DirectTaxVivadSeVishwasAct2020
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)#2", "(1)(i)(ii)", "(1)(i)(i)", "(1)(i)(i)#2", "(1)(i)(ii)#2", "(1)(j)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(o)(i)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)", "(7)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(b)", "(b)(i)", "(c)", "(d)", "(e)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)"])]


/-- Direct Tax Vivad Se Vishwas Act, 2020: every section's subdivision paths. Source: India Code the-direct-tax-vivad-se-vishwas-act-2020. -/
def index : ActIndex := {
  id := "direct-tax-vivad-se-vishwas-act-2020", title := "Direct Tax Vivad Se Vishwas Act, 2020",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DirectTaxVivadSeVishwasAct2020
