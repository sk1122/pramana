import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BombayRevenueJurisdictionAct1876
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(a)", "(b)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["", "(b)", "(c)", "(d)", "(e)", "(h)"]),
    ("5", ["", "(c)", "(a)", "(b)", "(c)#2"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["", "(a)"]),
    ("17", [""])]


/-- Bombay Revenue Jurisdiction Act, 1876: every section's subdivision paths. Source: India Code the-bombay-revenue-jurisdiction-act-1876. -/
def index : ActIndex := {
  id := "bombay-revenue-jurisdiction-act-1876", title := "Bombay Revenue Jurisdiction Act, 1876",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BombayRevenueJurisdictionAct1876
