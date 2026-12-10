import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CommissionsOfInquiryAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(b)", "(c)"]),
    ("2A", [""]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5A", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)"]),
    ("5B", [""]),
    ("6", ["", "(a)"]),
    ("6A", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("8", [""]),
    ("8A", ["(1)", "(2)"]),
    ("8B", ["", "(a)"]),
    ("8C", ["", "(a)", "(b)"]),
    ("9", [""]),
    ("10", [""]),
    ("10A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(cc)", "(2)(d)", "(3)", "(4)"])]


/-- Commissions of Inquiry Act, 1952: every section's subdivision paths. Source: India Code the-commissions-of-inquiry-act-1952. -/
def index : ActIndex := {
  id := "commissions-of-inquiry-act-1952", title := "Commissions of Inquiry Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CommissionsOfInquiryAct1952
