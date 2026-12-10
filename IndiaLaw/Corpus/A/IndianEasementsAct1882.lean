import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianEasementsAct1882
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["", "(a)", "(c)", "(e)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["/proviso"]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["", "(a)", "(b)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", ["", "(a)", "(b)"]),
    ("39", [""]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", ["", "(a)"]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", ["", "(a)", "(b)"]),
    ("48", [""]),
    ("49", [""]),
    ("50", [""]),
    ("51", ["", "(b)"]),
    ("52", [""]),
    ("53", [""]),
    ("54", [""]),
    ("55", [""]),
    ("56", [""]),
    ("57", [""]),
    ("58", [""]),
    ("59", [""]),
    ("60", ["", "(a)", "(b)"]),
    ("61", [""]),
    ("62", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("63", [""]),
    ("64", [""])]


/-- Indian Easements Act, 1882: every section's subdivision paths. Source: India Code the-indian-easements-act-1882. -/
def index : ActIndex := {
  id := "indian-easements-act-1882", title := "Indian Easements Act, 1882",
  sections := s1}

theorem section_count : index.sections.length = 64 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianEasementsAct1882
