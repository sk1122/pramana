import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AcquisitionOfCertainAreaAtAyodhyaAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"])]


/-- Acquisition of Certain Area At Ayodhya Act, 1993: every section's subdivision paths. Source: India Code the-acquisition-of-certain-area-at-ayodhya-act-1993. -/
def index : ActIndex := {
  id := "acquisition-of-certain-area-at-ayodhya-act-1993", title := "Acquisition of Certain Area At Ayodhya Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AcquisitionOfCertainAreaAtAyodhyaAct1993
