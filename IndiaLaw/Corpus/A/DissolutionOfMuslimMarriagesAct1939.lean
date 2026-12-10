import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DissolutionOfMuslimMarriagesAct1939
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(vii)(a)", "(ix)", "(a)", "(b)"]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", [""])]


/-- Dissolution of Muslim Marriages Act, 1939: every section's subdivision paths. Source: India Code the-dissolution-of-muslim-marriages-act-1939. -/
def index : ActIndex := {
  id := "dissolution-of-muslim-marriages-act-1939", title := "Dissolution of Muslim Marriages Act, 1939",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DissolutionOfMuslimMarriagesAct1939
