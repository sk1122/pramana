import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SirJamsetjeeJejeebhoyBaronetcyAct1915
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("6", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("7", [""]),
    ("8", ["", "(a)", "(b)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["/proviso"]),
    ("17", [""]),
    ("18", ["/proviso"]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""])]


/-- Sir Jamsetjee Jejeebhoy Baronetcy Act, 1915: every section's subdivision paths. Source: India Code the-sir-jamsetjee-jejeebhoy-baronetcy-act-1915. -/
def index : ActIndex := {
  id := "sir-jamsetjee-jejeebhoy-baronetcy-act-1915", title := "Sir Jamsetjee Jejeebhoy Baronetcy Act, 1915",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SirJamsetjeeJejeebhoyBaronetcyAct1915
