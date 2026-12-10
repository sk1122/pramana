import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianWirelessTelegraphyAct1933
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(2A)", "(3)"]),
    ("3", [""]),
    ("4", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(1A)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(3)", "(4)"]),
    ("11", [""])]


/-- Indian Wireless Telegraphy Act, 1933: every section's subdivision paths. Source: India Code the-indian-wireless-telegraphy-act-1933. -/
def index : ActIndex := {
  id := "indian-wireless-telegraphy-act-1933", title := "Indian Wireless Telegraphy Act, 1933",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianWirelessTelegraphyAct1933
