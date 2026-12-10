import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralProvincesLandRevenueAct1881

namespace IndiaLaw.Corpus.R.CentralProvincesLandRevenueAct1881
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralProvincesLandRevenueAct1881.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-provinces-land-revenue-act-1881", "61", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "61", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "78", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "78", "(b)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "78", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "78", "(c)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "78", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "78", "(d)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "83", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "83", "(b)"⟩, "clause (b), (c) or (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "83", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "83", "(c)"⟩, "clause (b), (c) or (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "83", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "83", "(d)"⟩, "clause (b), (c) or (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "95", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "95", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "98", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "98", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "102", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "102", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "107", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "107", "(c)"⟩, "clauses (c), (d) and (e)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "107", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "107", "(d)"⟩, "clauses (c), (d) and (e)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "107", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "107", "(e)"⟩, "clauses (c), (d) and (e)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "109", "(a)"⟩, ⟨"central-provinces-land-revenue-act-1881", "109", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "110", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "110", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "153", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "153", "(h)"⟩, "clause (h)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralProvincesLandRevenueAct1881
