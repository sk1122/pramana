import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LalitKalaAkadamiTakingOverOfManagementAct1997
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)"])]


/-- Lalit Kala Akadami Taking Over of Management Act, 1997: every section's subdivision paths. Source: India Code the-lalit-kala-akadami-taking-over-of-management-act-1997. -/
def index : ActIndex := {
  id := "lalit-kala-akadami-taking-over-of-management-act-1997", title := "Lalit Kala Akadami Taking Over of Management Act, 1997",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LalitKalaAkadamiTakingOverOfManagementAct1997
