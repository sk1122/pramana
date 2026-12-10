import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MuslimPersonalLawShariatApplicationAct1937
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", ["", "(1)", "(2)", "(4)", "(5)", "(6)"])]


/-- Muslim Personal Law Shariat Application Act, 1937: every section's subdivision paths. Source: India Code the-muslim-personal-law-shariat-application-act-1937. -/
def index : ActIndex := {
  id := "muslim-personal-law-shariat-application-act-1937", title := "Muslim Personal Law Shariat Application Act, 1937",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["6"] := by decide +kernel

end IndiaLaw.Corpus.A.MuslimPersonalLawShariatApplicationAct1937
