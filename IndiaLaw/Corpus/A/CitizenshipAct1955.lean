import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CitizenshipAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("6B", ["(1)", "(2)", "(3)", "(4)", "(1)#2", "(1)(a)", "(1)(a)(i)", "(2)#2", "(3)#2", "(1)#3", "(2)#3", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)#3", "(1)#4", "(2)#4", "(2)(a)#2", "(2)(a)(i)", "(1)#5", "(2)#5", "(1)#6", "(2)#6", "(1)#7", "(2)#7", "(2)(a)#3", "(3)#4", "(4)#2", "(5)", "(6)", "(1)#8", "(2)#8", "(1)#9", "(2)#9", "(3)#5", "(4)#3", "(5)#2", "(1)#10", "(2)#10", "(1)#11", "(2)#11", "(1)#12", "(2)#12", "(2)(a)#4", "(2)(aa)", "(2)(b)#2", "(2)(c)#2", "(2)(d)#2", "(2)(e)#2", "(2)(ee)", "(2)(eei)", "(2)(eea)", "(2)(eeb)", "(2)(f)#2", "(2)(g)#2", "(2)(h)#2", "(2)(i)#2", "(2)(ia)", "(2)(j)", "(3)#6", "(4)#4", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(f)", "(4)(f)(i)", "(4)(f)(ii)"])]


/-- Citizenship Act, 1955: every section's subdivision paths. Source: India Code the-citizenship-act-1955. -/
def index : ActIndex := {
  id := "citizenship-act-1955", title := "Citizenship Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CitizenshipAct1955
