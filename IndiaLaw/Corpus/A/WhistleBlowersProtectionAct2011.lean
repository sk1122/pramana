import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WhistleBlowersProtectionAct2011
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(a)(v)", "(a)(vi)", "(a)(vii)", "(a)(viii)", "(c)", "(d)", "(d)(i)", "(d)(iii)", "(e)", "(f)", "(h)", "(j)", "(k)", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(1)#2", "(2)#2", "(3)#2", "(4)#2", "(5)#2", "(6)#2", "(6)(a)", "(7)", "(7)(i)", "(7)(ii)", "(7)(iii)", "(7)(iv)", "(7)(v)", "(8)", "(9)", "(1)#3", "(2)#3", "(2)(a)", "(3)#3", "(4)#3", "(1)#4", "(2)#4", "(2)(a)#2", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)#4", "(4)#4", "(1)#5", "(1)(a)", "(1)(b)", "(2)#5", "(1)#6", "(1)#7", "(2)#6", "(3)#5", "(4)#5", "(5)#3", "(5)(b)", "(1)#8", "(2)#7", "(1)#9", "(2)#8", "(2)(a)#3", "(1)#10", "(1)#11", "(2)#9", "(1)#12", "(1)(a)#2", "(1)(b)#2", "(1)(c)", "(1)(d)", "(1)(e)", "(1)#13", "(2)#10", "(1)#14", "(2)#11"])]


/-- Whistle Blowers Protection Act, 2011: every section's subdivision paths. Source: India Code the-whistle-blowers-protection-act-2011. -/
def index : ActIndex := {
  id := "whistle-blowers-protection-act-2011", title := "Whistle Blowers Protection Act, 2011",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.WhistleBlowersProtectionAct2011
