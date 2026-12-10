import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DakshinaBharatHindiPracharSabhaAct1964
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"])]


/-- Dakshina Bharat Hindi Prachar Sabha Act, 1964: every section's subdivision paths. Source: India Code the-dakshina-bharat-hindi-prachar-sabha-act-1964. -/
def index : ActIndex := {
  id := "dakshina-bharat-hindi-prachar-sabha-act-1964", title := "Dakshina Bharat Hindi Prachar Sabha Act, 1964",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DakshinaBharatHindiPracharSabhaAct1964
