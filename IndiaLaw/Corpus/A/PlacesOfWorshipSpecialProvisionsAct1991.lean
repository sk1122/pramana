import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PlacesOfWorshipSpecialProvisionsAct1991
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", [""])]


/-- Places of Worship Special Provisions Act, 1991: every section's subdivision paths. Source: India Code the-places-of-worship-special-provisions-act-1991. -/
def index : ActIndex := {
  id := "places-of-worship-special-provisions-act-1991", title := "Places of Worship Special Provisions Act, 1991",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PlacesOfWorshipSpecialProvisionsAct1991
