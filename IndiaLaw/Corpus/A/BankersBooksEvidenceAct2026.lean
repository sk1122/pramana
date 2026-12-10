import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BankersBooksEvidenceAct2026
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(a)(iii)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(f)(i)", "(1)(f)(ii)", "(1)(g)", "(2)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)", "(2)(a)"]),
    ("8", ["(1)", "(2)", "(2)(a)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(a)#2", "(3)(b)#2", "(3)(c)#2", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(a)#3", "(3)(b)#3", "(3)(c)#3", "(3)(d)#2"])]


/-- Bankers Books Evidence Act, 2026: every section's subdivision paths. Source: India Code the-bankers-books-evidence-act-2026. -/
def index : ActIndex := {
  id := "bankers-books-evidence-act-2026", title := "Bankers Books Evidence Act, 2026",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BankersBooksEvidenceAct2026
