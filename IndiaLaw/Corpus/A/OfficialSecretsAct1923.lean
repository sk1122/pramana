import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OfficialSecretsAct1923
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(8)(b)", "(8)(c)", "(8)(d)", "(9)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(c)"]),
    ("5", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)"])]


/-- Official Secrets Act, 1923: every section's subdivision paths. Source: India Code the-official-secrets-act-1923. -/
def index : ActIndex := {
  id := "official-secrets-act-1923", title := "Official Secrets Act, 1923",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["2"] := by decide +kernel

end IndiaLaw.Corpus.A.OfficialSecretsAct1923
