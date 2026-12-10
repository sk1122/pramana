import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.StreetVendorsProtectionOfLivelihoodAndRegulationOfStreetVendingAct2014

namespace IndiaLaw.Corpus.R.StreetVendorsProtectionOfLivelihoodAndRegulationOfStreetVendingAct2014
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.StreetVendorsProtectionOfLivelihoodAndRegulationOfStreetVendingAct2014.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"street-vendors-protection-of-livelihood-and-regulation-of-street-vending-act-2014", "2", "(2)"⟩, ⟨"street-vendors-protection-of-livelihood-and-regulation-of-street-vending-act-2014", "2", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"street-vendors-protection-of-livelihood-and-regulation-of-street-vending-act-2014", "36", "(2)(i)"⟩, ⟨"street-vendors-protection-of-livelihood-and-regulation-of-street-vending-act-2014", "22", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 22"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.StreetVendorsProtectionOfLivelihoodAndRegulationOfStreetVendingAct2014
