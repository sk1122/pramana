import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BroachAndKairaIncumberedEstatesAct1877
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", ["", "(a)", "(b)", "(c)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["", "(a)"]),
    ("19", ["", "(a)", "(b)", "(c)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["", "(a)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", [""]),
    ("40", ["", "(a)", "(b)"]),
    ("41", [""])]


/-- Broach and Kaira Incumbered Estates Act, 1877: every section's subdivision paths. Source: India Code the-broach-and-kaira-incumbered-estates-act-1877. -/
def index : ActIndex := {
  id := "broach-and-kaira-incumbered-estates-act-1877", title := "Broach and Kaira Incumbered Estates Act, 1877",
  sections := s1}

theorem section_count : index.sections.length = 41 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BroachAndKairaIncumberedEstatesAct1877
