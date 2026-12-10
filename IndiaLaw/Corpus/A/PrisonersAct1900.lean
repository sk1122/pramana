import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PrisonersAct1900
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)", "(1)#2", "(2)#2", "(3)#2", "(4)#2", "(5)#2"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(1)(a)", "(2)"]),
    ("28", [""]),
    ("29", ["(1)", "(1)(a)", "(2)"]),
    ("30", ["(1)", "(2)", "(3)"]),
    ("32", ["(1)", "(2)"]),
    ("33", [""])]


/-- Prisoners Act, 1900: every section's subdivision paths. Source: India Code the-prisoners-act-1900. -/
def index : ActIndex := {
  id := "prisoners-act-1900", title := "Prisoners Act, 1900",
  sections := s1}

theorem section_count : index.sections.length = 23 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PrisonersAct1900
