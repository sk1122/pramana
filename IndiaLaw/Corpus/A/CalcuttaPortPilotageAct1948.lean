import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CalcuttaPortPilotageAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)"])]


/-- Calcutta Port Pilotage Act, 1948: every section's subdivision paths. Source: India Code the-calcutta-port-pilotage-act-1948. -/
def index : ActIndex := {
  id := "calcutta-port-pilotage-act-1948", title := "Calcutta Port Pilotage Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CalcuttaPortPilotageAct1948
