import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalSecurityAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)"]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("5A", ["", "(a)", "(a)(i)", "(b)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("14A", ["(1)", "(1)(i)", "(1)(i)(a)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(d)(i)", "(2)(d)(ii)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("16", [""]),
    ("17", ["(1)", "(1)(i)", "(2)"]),
    ("18", ["(1)", "(2)"])]


/-- National Security Act, 1980: every section's subdivision paths. Source: India Code the-national-security-act-1980. -/
def index : ActIndex := {
  id := "national-security-act-1980", title := "National Security Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalSecurityAct1980
