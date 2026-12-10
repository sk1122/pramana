import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.VanSanrakshanEvamSamvardhanAdhiniyam1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1A", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(3)"]),
    ("2", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(iv)(a)", "(1)(iv)(b)", "(1)(i)#2", "(1)(ii)#2", "(1)(iii)#2", "(1)(iv)#2", "(1)(v)", "(1)(vi)", "(1)(vii)", "(2)"]),
    ("2A", ["", "(i)"]),
    ("3A", [""]),
    ("3B", ["(1)", "(1)(a)", "(2)"]),
    ("3C", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"])]


/-- Van Sanrakshan Evam Samvardhan Adhiniyam, 1980: every section's subdivision paths. Source: India Code the-van-sanrakshan-evam-samvardhan-adhiniyam-1980. -/
def index : ActIndex := {
  id := "van-sanrakshan-evam-samvardhan-adhiniyam-1980", title := "Van Sanrakshan Evam Samvardhan Adhiniyam, 1980",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.VanSanrakshanEvamSamvardhanAdhiniyam1980
