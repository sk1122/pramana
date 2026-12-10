import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AtomicEnergyAct1962
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.OffshoreAreasMineralDevelopmentAndRegulationAct2002

namespace IndiaLaw.Corpus.R.OffshoreAreasMineralDevelopmentAndRegulationAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AtomicEnergyAct1962.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.OffshoreAreasMineralDevelopmentAndRegulationAct2002.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"offshore-areas-mineral-development-and-regulation-act-2002", "35", "(2)(je)"⟩, ⟨"offshore-areas-mineral-development-and-regulation-act-2002", "12", "(6)"⟩, "sub-section (6)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"offshore-areas-mineral-development-and-regulation-act-2002", "35", "(2)(ab)"⟩, ⟨"offshore-areas-mineral-development-and-regulation-act-2002", "5", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 5"⟩,
  ⟨⟨"offshore-areas-mineral-development-and-regulation-act-2002", "35", "(2)(b)"⟩, ⟨"offshore-areas-mineral-development-and-regulation-act-2002", "6", "(b)"⟩, "clause (b) of section 6"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.OffshoreAreasMineralDevelopmentAndRegulationAct2002
