import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SickIndustrialCompaniesSpecialProvisionsRepealAct2003
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(a)(i)", "(b)", "(d)", "(e)", "(f)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(2)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"]),
    ("7", ["(i)", "(ii)"])]


/-- Sick Industrial Companies Special Provisions Repeal Act, 2003: every section's subdivision paths. Source: India Code the-sick-industrial-companies-special-provisions-repeal-act-2003. -/
def index : ActIndex := {
  id := "sick-industrial-companies-special-provisions-repeal-act-2003", title := "Sick Industrial Companies Special Provisions Repeal Act, 2003",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SickIndustrialCompaniesSpecialProvisionsRepealAct2003
