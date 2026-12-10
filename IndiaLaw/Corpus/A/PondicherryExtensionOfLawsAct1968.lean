import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PondicherryExtensionOfLawsAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(b)", "(2)"]),
    ("7", ["", "(i)", "(ii)", "(iii)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)", "(2)(b)(iii)", "(2)(b)(iv)"])]


/-- Pondicherry Extension of Laws Act, 1968: every section's subdivision paths. Source: India Code the-pondicherry-extension-of-laws-act-1968. -/
def index : ActIndex := {
  id := "pondicherry-extension-of-laws-act-1968", title := "Pondicherry Extension of Laws Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["7"] := by decide +kernel

end IndiaLaw.Corpus.A.PondicherryExtensionOfLawsAct1968
