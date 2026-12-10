import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PondicherryAdministrationAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)"])]


/-- Pondicherry Administration Act, 1962: every section's subdivision paths. Source: India Code the-pondicherry-administration-act-1962. -/
def index : ActIndex := {
  id := "pondicherry-administration-act-1962", title := "Pondicherry Administration Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PondicherryAdministrationAct1962
