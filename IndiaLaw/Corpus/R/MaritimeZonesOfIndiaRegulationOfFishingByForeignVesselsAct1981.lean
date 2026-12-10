import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MaritimeZonesOfIndiaRegulationOfFishingByForeignVesselsAct1981

namespace IndiaLaw.Corpus.R.MaritimeZonesOfIndiaRegulationOfFishingByForeignVesselsAct1981
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MaritimeZonesOfIndiaRegulationOfFishingByForeignVesselsAct1981.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"maritime-zones-of-india-regulation-of-fishing-by-foreign-vessels-act-1981", "4", "(1)"⟩, ⟨"maritime-zones-of-india-regulation-of-fishing-by-foreign-vessels-act-1981", "2", "(e)(II)"⟩, "sub-clause (II) of clause (e) of section 2"⟩,
  ⟨⟨"maritime-zones-of-india-regulation-of-fishing-by-foreign-vessels-act-1981", "5", "(1)"⟩, ⟨"maritime-zones-of-india-regulation-of-fishing-by-foreign-vessels-act-1981", "2", "(e)(II)"⟩, "sub-clause (II) of clause (e) of section 2"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MaritimeZonesOfIndiaRegulationOfFishingByForeignVesselsAct1981
