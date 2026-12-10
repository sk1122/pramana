import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoalMinesLabourWelfareFundRepealAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["", "(i)"])]


/-- Coal Mines Labour Welfare Fund Repeal Act, 1986: every section's subdivision paths. Source: India Code the-coal-mines-labour-welfare-fund-repeal-act-1986. -/
def index : ActIndex := {
  id := "coal-mines-labour-welfare-fund-repeal-act-1986", title := "Coal Mines Labour Welfare Fund Repeal Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CoalMinesLabourWelfareFundRepealAct1986
