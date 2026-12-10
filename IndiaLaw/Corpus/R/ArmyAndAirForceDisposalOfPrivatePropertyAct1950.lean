import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmyAndAirForceDisposalOfPrivatePropertyAct1950

namespace IndiaLaw.Corpus.R.ArmyAndAirForceDisposalOfPrivatePropertyAct1950
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmyAndAirForceDisposalOfPrivatePropertyAct1950.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"army-and-air-force-disposal-of-private-property-act-1950", "3", "(7)(a)"⟩, ⟨"army-and-air-force-disposal-of-private-property-act-1950", "3", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", ""⟩, ⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", "(2)"⟩, "sub-sections (2) to (6)"⟩,
  ⟨⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", ""⟩, ⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", "(3)"⟩, "sub-sections (2) to (6)"⟩,
  ⟨⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", ""⟩, ⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", "(4)"⟩, "sub-sections (2) to (6)"⟩,
  ⟨⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", ""⟩, ⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", "(5)"⟩, "sub-sections (2) to (6)"⟩,
  ⟨⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", ""⟩, ⟨"army-and-air-force-disposal-of-private-property-act-1950", "14", "(6)"⟩, "sub-sections (2) to (6)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ArmyAndAirForceDisposalOfPrivatePropertyAct1950
