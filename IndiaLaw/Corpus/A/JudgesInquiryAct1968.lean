import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JudgesInquiryAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(5)"])]


/-- Judges Inquiry Act, 1968: every section's subdivision paths. Source: India Code the-judges-inquiry-act-1968. -/
def index : ActIndex := {
  id := "judges-inquiry-act-1968", title := "Judges Inquiry Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JudgesInquiryAct1968
