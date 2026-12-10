import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955

namespace IndiaLaw.Corpus.R.KhadiAndVillageIndustriesCommissionAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"khadi-and-village-industries-commission-act-1956", "5A", ""⟩, ⟨"khadi-and-village-industries-commission-act-1956", "4", "(2)(d)"⟩, "clause (d) of sub-section (2) of section 4"⟩,
  ⟨⟨"khadi-and-village-industries-commission-act-1956", "26", "(2)(dd)"⟩, ⟨"khadi-and-village-industries-commission-act-1956", "19", "(1)"⟩, "sub-section (1) of section 19"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.KhadiAndVillageIndustriesCommissionAct1956
