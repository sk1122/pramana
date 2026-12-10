import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.PunjabReorganisationAct1966
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
import IndiaLaw.Corpus.A.StateOfHimachalPradeshAct1970
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.StateOfHimachalPradeshAct1970
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.PunjabReorganisationAct1966.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index, IndiaLaw.Corpus.A.StateOfHimachalPradeshAct1970.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"state-of-himachal-pradesh-act-1970", "24", "(3)(a)"⟩, ⟨"state-of-himachal-pradesh-act-1970", "24", "(5)(d)"⟩, "clause (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"state-of-himachal-pradesh-act-1970", "11", ""⟩, ⟨"government-of-union-territories-act-1963", "5", ""⟩, "section 5 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"state-of-himachal-pradesh-act-1970", "34", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "49", ""⟩, "section 49 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"state-of-himachal-pradesh-act-1970", "47", ""⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "clause (a) of section 15 of the States Reorganisation Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.StateOfHimachalPradeshAct1970
