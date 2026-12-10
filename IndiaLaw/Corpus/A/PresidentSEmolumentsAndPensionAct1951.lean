import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PresidentSEmolumentsAndPensionAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("1A", [""]),
    ("2", ["(1)", "(2)", "(2)(b)", "(2)(c)", "(2)(d)", "(2A)", "(3)"]),
    ("2A", ["", "(a)"]),
    ("3", [""]),
    ("3A", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"])]


/-- President S Emoluments and Pension Act, 1951: every section's subdivision paths. Source: India Code the-president-s-emoluments-and-pension-act-1951. -/
def index : ActIndex := {
  id := "president-s-emoluments-and-pension-act-1951", title := "President S Emoluments and Pension Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PresidentSEmolumentsAndPensionAct1951
