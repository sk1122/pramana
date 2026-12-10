import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OudhLawsAct1876
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(a)", "(l)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", [""]),
    ("9A", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["", "(a)", "(b)", "(c)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""])]


/-- Oudh Laws Act, 1876: every section's subdivision paths. Source: India Code the-oudh-laws-act-1876. -/
def index : ActIndex := {
  id := "oudh-laws-act-1876", title := "Oudh Laws Act, 1876",
  sections := s1}

theorem section_count : index.sections.length = 46 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OudhLawsAct1876
