import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CompaniesProfitsSurtaxAct1964
open IndiaLaw.Corpus


/-- Companies Profits Surtax Act, 1964: every section's subdivision paths. Source: India Code the-companies-profits-surtax-act-1964. -/
def index : ActIndex := {
  id := "companies-profits-surtax-act-1964", title := "Companies Profits Surtax Act, 1964",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CompaniesProfitsSurtaxAct1964
