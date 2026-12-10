import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(ii)", "(i)(iii)", "(i)(iv)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)", "(1)#2", "(2)#2", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(3)#2", "(1)#3", "(2)#3", "(2)(a)#2", "(3)#3", "(1)#4", "(2)#4", "(2)(i)", "(2)(i)(a)", "(2)(i)(b)", "(1)#5", "(2)#5", "(1)#6", "(1)#7", "(2)#6", "(2)(a)#3", "(1)#8", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(2)#7", "(2)(i)#2", "(1)#9", "(1)(a)#2", "(2)#8", "(3)#4", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(1)#10", "(2)#9", "(2)(a)#4", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)#5", "(3)(a)", "(3)(a)#2"])]


/-- Supreme Court Judges Salaries and Conditions of Service Act, 1958: every section's subdivision paths. Source: India Code the-supreme-court-judges-salaries-and-conditions-of-service-act-1958. -/
def index : ActIndex := {
  id := "supreme-court-judges-salaries-and-conditions-of-service-act-1958", title := "Supreme Court Judges Salaries and Conditions of Service Act, 1958",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958
