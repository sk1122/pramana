import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AntiApartheidUnitedNationsConventionAct1981
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(b)", "(e)", "(f)", "(a)#2", "(b)#2"])]


/-- Anti Apartheid United Nations Convention Act, 1981: every section's subdivision paths. Source: India Code the-anti-apartheid-united-nations-convention-act-1981. -/
def index : ActIndex := {
  id := "anti-apartheid-united-nations-convention-act-1981", title := "Anti Apartheid United Nations Convention Act, 1981",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AntiApartheidUnitedNationsConventionAct1981
