import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndecentRepresentationOfWomenProhibitionAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(a)(i)", "(b)", "(b)(i)", "(c)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(2)(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"])]


/-- Indecent Representation of Women Prohibition Act, 1986: every section's subdivision paths. Source: India Code the-indecent-representation-of-women-prohibition-act-1986. -/
def index : ActIndex := {
  id := "indecent-representation-of-women-prohibition-act-1986", title := "Indecent Representation of Women Prohibition Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndecentRepresentationOfWomenProhibitionAct1986
