import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SpecifiedBankNotesCessationOfLiabilitiesAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(i)", "(2)", "(3)"]),
    ("5", ["", "(a)", "(a)(i)", "(b)", "(c)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(a)#2", "(2)(b)#2", "(2)(c)", "(2)(d)"])]


/-- Specified Bank Notes Cessation of Liabilities Act, 2017: every section's subdivision paths. Source: India Code the-specified-bank-notes-cessation-of-liabilities-act-2017. -/
def index : ActIndex := {
  id := "specified-bank-notes-cessation-of-liabilities-act-2017", title := "Specified Bank Notes Cessation of Liabilities Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SpecifiedBankNotesCessationOfLiabilitiesAct2017
