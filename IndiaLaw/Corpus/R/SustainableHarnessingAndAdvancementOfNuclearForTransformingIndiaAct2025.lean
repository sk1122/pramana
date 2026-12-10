import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AtomicEnergyAct1962
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.ElectricityAct2003
import IndiaLaw.Corpus.A.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025

namespace IndiaLaw.Corpus.R.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AtomicEnergyAct1962.index, IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.ElectricityAct2003.index, IndiaLaw.Corpus.A.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"sustainable-harnessing-and-advancement-of-nuclear-for-transforming-india-act-2025", "2", "(4)(a)"⟩, ⟨"bns", "2", "(28)(f)"⟩, "clause (f)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"sustainable-harnessing-and-advancement-of-nuclear-for-transforming-india-act-2025", "2", "(6)"⟩, ⟨"atomic-energy-act-1962", "65", ""⟩, "section 65"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025
