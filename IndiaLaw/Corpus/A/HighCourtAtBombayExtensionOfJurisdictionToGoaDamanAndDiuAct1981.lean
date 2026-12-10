import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HighCourtAtBombayExtensionOfJurisdictionToGoaDamanAndDiuAct1981
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""])]


/-- High Court At Bombay Extension of Jurisdiction to Goa Daman and Diu Act, 1981: every section's subdivision paths. Source: India Code the-high-court-at-bombay-extension-of-jurisdiction-to-goa-daman-and-diu-act-1981. -/
def index : ActIndex := {
  id := "high-court-at-bombay-extension-of-jurisdiction-to-goa-daman-and-diu-act-1981", title := "High Court At Bombay Extension of Jurisdiction to Goa Daman and Diu Act, 1981",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HighCourtAtBombayExtensionOfJurisdictionToGoaDamanAndDiuAct1981
