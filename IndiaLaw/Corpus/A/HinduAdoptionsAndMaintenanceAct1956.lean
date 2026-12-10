import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HinduAdoptionsAndMaintenanceAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("6", ["(i)", "(ii)", "(iii)", "(1)", "(2)", "(4)", "(5)", "(5)(i)", "(5)(ia)", "(5)(a)", "(5)(a)(i)", "(5)(a)(ii)", "(5)(a)(iii)", "(5)(a)(iv)", "(5)(a)(i)#2", "(5)(a)(ii)#2", "(5)(a)(iii)#2", "(5)(a)(iv)#2", "(5)(a)(v)", "(5)(a)(vi)", "(5)(a)#2", "(5)(b)", "(5)(c)", "(1)#2", "(2)#2", "(3)", "(4)#2", "(1)#3", "(2)#3", "(3)#2", "(1)#4", "(2)#4", "(2)(a)", "(2)(b)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)#3", "(1)#5", "(1)(a)", "(2)#5", "(1)#6", "(2)#6", "(3)#4", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(3)(v)", "(3)(vi)", "(3)(vi)(a)", "(3)(vii)", "(3)(viii)", "(3)(ix)", "(1)#7", "(2)#7", "(3)#5", "(4)#3", "(1)#8", "(2)#8", "(2)(a)#2", "(2)(b)#2", "(2)(c)", "(2)(d)#2", "(2)(e)#2", "(3)#6", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)"])]


/-- Hindu Adoptions and Maintenance Act, 1956: every section's subdivision paths. Source: India Code the-hindu-adoptions-and-maintenance-act-1956. -/
def index : ActIndex := {
  id := "hindu-adoptions-and-maintenance-act-1956", title := "Hindu Adoptions and Maintenance Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["6"] := by decide +kernel

end IndiaLaw.Corpus.A.HinduAdoptionsAndMaintenanceAct1956
