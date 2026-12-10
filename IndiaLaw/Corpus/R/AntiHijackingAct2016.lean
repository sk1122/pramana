import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AntiHijackingAct2016
import IndiaLaw.Corpus.A.NationalInvestigationAgencyAct2008

namespace IndiaLaw.Corpus.R.AntiHijackingAct2016
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AntiHijackingAct2016.index, IndiaLaw.Corpus.A.NationalInvestigationAgencyAct2008.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"anti-hijacking-act-2016", "3", "(2)(a)"⟩, ⟨"anti-hijacking-act-2016", "3", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"anti-hijacking-act-2016", "3", "(2)(d)"⟩, ⟨"anti-hijacking-act-2016", "3", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"anti-hijacking-act-2016", "3", "(2)(e)"⟩, ⟨"anti-hijacking-act-2016", "3", "(b)"⟩, "clause (a) or clause (b) or clause (c) or clause (d)"⟩,
  ⟨⟨"anti-hijacking-act-2016", "3", "(2)(e)"⟩, ⟨"anti-hijacking-act-2016", "3", "(c)"⟩, "clause (a) or clause (b) or clause (c) or clause (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AntiHijackingAct2016
