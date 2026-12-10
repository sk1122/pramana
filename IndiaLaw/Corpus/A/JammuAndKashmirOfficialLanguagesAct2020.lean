import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JammuAndKashmirOfficialLanguagesAct2020
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(a)", "(b)"])]


/-- Jammu and Kashmir Official Languages Act, 2020: every section's subdivision paths. Source: India Code the-jammu-and-kashmir-official-languages-act-2020. -/
def index : ActIndex := {
  id := "jammu-and-kashmir-official-languages-act-2020", title := "Jammu and Kashmir Official Languages Act, 2020",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JammuAndKashmirOfficialLanguagesAct2020
