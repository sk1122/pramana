import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelimitationAct2002
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.GovernmentOfUnionTerritoriesAct1963
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelimitationAct2002.index, IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"government-of-union-territories-act-1963", "14", "(1)"⟩, ⟨"representation-of-the-people-act-1951", "67A", ""⟩, "section 3"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"government-of-union-territories-act-1963", "4", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "7", ""⟩, "sub-section (4) of section 7"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "4", "(2)"⟩, ⟨"government-of-union-territories-act-1963", "12", ""⟩, "section 12"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "4", "(2)(a)"⟩, ⟨"government-of-union-territories-act-1963", "14A", ""⟩, "section 14 or section 14A"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(4)"⟩, ⟨"government-of-union-territories-act-1963", "11", ""⟩, "section 11, section 16 and section 37"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(4)(a)"⟩, ⟨"government-of-union-territories-act-1963", "11", ""⟩, "section 11"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(3)"⟩, ⟨"government-of-union-territories-act-1963", "3", ""⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(1)(i)"⟩, ⟨"government-of-union-territories-act-1963", "3", ""⟩, "sub-section (5) of section 3"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "3", ""⟩, "clauses (b), (c) and (d) of section 3"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(2)(i)(ii)"⟩, ⟨"government-of-union-territories-act-1963", "5", ""⟩, "section 5 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "14", "(2)(i)(ii)"⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "section 15 of the States Reorganisation Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 10 := by decide +kernel

end IndiaLaw.Corpus.R.GovernmentOfUnionTerritoriesAct1963
